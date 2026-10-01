import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Central funnel for every analytics call in the app.
/// Never throws: analytics must not break a user flow.
class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._internal();
  factory AnalyticsService() => _instance;
  AnalyticsService._internal();

  FirebaseAnalytics get _analytics => FirebaseAnalytics.instance;

  Future<void> logScreen(String screenName) async {
    try {
      await _analytics.logScreenView(screenName: screenName);
    } catch (e) {
      debugPrint('AnalyticsService.logScreen($screenName) failed: $e');
    }
  }

  Future<void> logEvent(String name, [Map<String, Object>? params]) async {
    try {
      await _analytics.logEvent(name: name, parameters: params);
    } catch (e) {
      debugPrint('AnalyticsService.logEvent($name) failed: $e');
    }
  }

  Future<void> setUserProperty(String name, String? value) async {
    try {
      await _analytics.setUserProperty(name: name, value: value);
    } catch (e) {
      debugPrint('AnalyticsService.setUserProperty($name) failed: $e');
    }
  }

  // MARK: - Activation
  static const _coreActionKey = 'analytics.didCoreAction';

  /// The moment the app delivered its value. `first` marks the very first time on this
  /// install, which is what predicts retention.
  Future<void> coreAction(String kind, [Map<String, Object>? extra]) async {
    var first = false;
    try {
      final prefs = await SharedPreferences.getInstance();
      first = !(prefs.getBool(_coreActionKey) ?? false);
      if (first) await prefs.setBool(_coreActionKey, true);
    } catch (_) {}
    await logEvent('core_action', {
      'kind': kind,
      'first': _flag(first),
      ...?extra,
    });
  }

  /// Feature adoption, comparable across every app in the lab.
  /// Logged once per feature per session: the first real use, not every tap.
  static final Set<String> _featuresUsedThisSession = <String>{};

  Future<void> featureUsed(String name, {required String source}) async {
    if (!_featuresUsedThisSession.add(name)) return;
    await logEvent('feature_used', {'name': name, 'source': source});
  }

  // MARK: - Transactions
  /// Origins where the USER logged the expense — the only ones that count as activation.
  /// `auto_recurring` (inserted by the app when the list builds) and `system` never do.
  static const Set<String> userOrigins = {'manual', 'widget', 'suggestion_confirmed'};

  Future<void> transactionAdded(
      {required String category, required bool isRecurrent, required String origin}) async {
    await logEvent('transaction_add', {
      'category': category,
      'is_recurrent': _flag(isRecurrent),
      'origin': origin,
    });
    if (userOrigins.contains(origin)) {
      await coreAction('transaction_logged',
          {'is_recurrent': _flag(isRecurrent), 'origin': origin});
    }
  }

  Future<void> transactionEdited() => logEvent('transaction_edit');

  Future<void> transactionDeleted() => logEvent('transaction_delete');

  // MARK: - Categories
  Future<void> categoryCreated(String name) =>
      logEvent('category_create', {'category': name});

  Future<void> categoryDeleted() => logEvent('category_delete');

  Future<void> categoryEdited() => logEvent('category_edit');

  // MARK: - Goals
  Future<void> goalSet({required String category}) =>
      logEvent('goal_set', {'category': category});

  // MARK: - Share
  Future<void> shareTapped({required String kind, required String format}) =>
      logEvent('share_tapped', {'kind': kind, 'format': format});

  // MARK: - Auth
  Future<void> loginSuccess(String method) async {
    await _analytics.logLogin(loginMethod: method).catchError((_) {});
  }

  Future<void> logoutDone() => logEvent('logout');

  // MARK: - Purchase
  /// `placement` is which paywall UI rendered (`pro_modal`); `source` is where
  /// the user opened it from (`onboarding`, `settings`, `gate_<feature>`).
  Future<void> paywallShown({required String source, required String placement}) =>
      logEvent('paywall_shown', _withInstallAge({'source': source, 'placement': placement}));

  Future<void> paywallDismissed({required String source, required int seconds}) =>
      logEvent('paywall_dismissed', _withInstallAge({'source': source, 'seconds': seconds}));

  /// A plan card tapped before the CTA. Only real changes of selection are logged.
  Future<void> planSelected(String productId,
          {required String period, required String source}) =>
      logEvent('plan_selected',
          _withInstallAge({'product_id': productId, 'period': period, 'source': source}));

  /// Fired only when the App Store purchase sheet is actually requested —
  /// a tap that dies before the sheet is a `purchase_abandoned(failed)`, not a start.
  Future<void> purchaseStarted(String productId,
          {required String period, required String source}) =>
      logEvent('purchase_started',
          _purchaseParams(productId, period: period, source: source));

  /// [value]/[currency] are the product's list price, as PaywallKit logs them;
  /// [trial] comes from the transaction itself and is omitted when unknown.
  Future<void> purchaseCompleted(String productId,
          {required String period,
          required String source,
          bool? trial,
          double? value,
          String? currency}) =>
      logEvent('purchase_success', {
        ..._purchaseParams(productId, period: period, trial: trial, source: source),
        if (value != null && currency != null && currency.isNotEmpty) ...{
          'value': value,
          'currency': currency,
        },
      });

  Future<void> purchaseRestored(String productId) =>
      logEvent('purchase_restored', {'product_id': productId});

  /// The purchase did not end in a transaction.
  /// [reason]: `cancelled` (user closed the sheet), `failed` (store/product/StoreKit
  /// error) or `pending` (Ask to Buy / payment still to be approved).
  Future<void> purchaseAbandoned(String productId, String reason,
          {String? errorCode, required String source}) =>
      logEvent('purchase_abandoned', _withInstallAge({
        'product_id': productId,
        'reason': reason,
        'source': source,
        if (errorCode != null && errorCode.isNotEmpty)
          'error_code': errorCode.length > 100 ? errorCode.substring(0, 100) : errorCode,
      }));

  /// A free user tried a paid feature. [feature] matches the `gate_<feature>` source.
  Future<void> premiumGateHit(String feature) =>
      logEvent('premium_gate_hit', {'feature': feature});

  Map<String, Object> _purchaseParams(String productId,
      {required String period, bool? trial, required String source}) {
    return _withInstallAge({
      'product_id': productId,
      'source': source,
      'period': period,
      if (trial != null) 'trial': _flag(trial),
    });
  }

  // MARK: - Install age
  static const _installDateKey = 'analytics.installDateMs';
  static int? _installDateMs;

  /// Call once at launch with the app's SharedPreferences, before anything writes
  /// to them. An empty store means a fresh install, so today is the install date.
  /// A store that already has data belongs to a user who installed before this
  /// tracking existed: the real date is unknown and `days_since_install` is omitted
  /// rather than reported as day 0.
  void resolveInstallDate(SharedPreferences prefs) {
    try {
      final stored = prefs.getInt(_installDateKey);
      if (stored != null) {
        _installDateMs = stored > 0 ? stored : null;
        return;
      }
      final fresh = prefs.getKeys().isEmpty;
      final value = fresh ? DateTime.now().millisecondsSinceEpoch : -1;
      prefs.setInt(_installDateKey, value);
      _installDateMs = fresh ? value : null;
    } catch (_) {}
  }

  int? get daysSinceInstall {
    final ms = _installDateMs;
    if (ms == null) return null;
    final days = DateTime.now()
        .difference(DateTime.fromMillisecondsSinceEpoch(ms))
        .inDays;
    return days < 0 ? 0 : days;
  }

  Map<String, Object> _withInstallAge(Map<String, Object> params) {
    final days = daysSinceInstall;
    return days == null ? params : {...params, 'days_since_install': days};
  }

  // MARK: - Onboarding
  /// [step] is 1-based; [stepName] stays stable across versions so funnels
  /// can be compared between releases and apps.
  Future<void> onboardingStepViewed(int step, String stepName) =>
      logEvent('onboarding_step_viewed', {'step': step, 'step_name': stepName});

  Future<void> onboardingCompleted({required int steps, required int seconds}) =>
      logEvent('onboarding_completed', {'steps': steps, 'seconds': seconds});

  Future<void> onboardingSkipped(int step) =>
      logEvent('onboarding_skipped', {'step': step});

  // MARK: - Navigation and UI state
  Future<void> tabViewed(String tab) => logEvent('tab_viewed', {'tab': tab});

  /// A visible error. [code] is a short id, never the message shown to the user.
  Future<void> errorShown(String code, {required String screen}) =>
      logEvent('error_shown', {
        'code': code.length > 100 ? code.substring(0, 100) : code,
        'screen': screen,
      });

  // MARK: - User properties
  Future<void> setPremium(bool isPremium) =>
      setUserProperty('is_premium', isPremium ? 'true' : 'false');

  /// firebase_analytics only takes String/num values; Bool goes as 1/0, the
  /// same shape the iOS SDK gives a Swift Bool in the other apps of the lab.
  static int _flag(bool value) => value ? 1 : 0;
}
