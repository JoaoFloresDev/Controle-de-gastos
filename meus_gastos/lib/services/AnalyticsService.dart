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
      'first': first.toString(),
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
      'is_recurrent': isRecurrent.toString(),
      'origin': origin,
    });
    if (userOrigins.contains(origin)) {
      await coreAction('transaction_logged',
          {'is_recurrent': isRecurrent.toString(), 'origin': origin});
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

  // MARK: - Export
  Future<void> exportShared(String format) =>
      logEvent('export_share', {'format': format});

  // MARK: - Auth
  Future<void> loginSuccess(String method) async {
    await _analytics.logLogin(loginMethod: method).catchError((_) {});
  }

  Future<void> logoutDone() => logEvent('logout');

  // MARK: - Purchase
  Future<void> paywallViewed(String source) async {
    await logEvent('paywall_shown', {'source': source});
    await logEvent('paywall_view', {'source': source});   // legacy, one release
  }

  /// Fired only when the App Store purchase sheet is actually requested —
  /// a tap that dies before the sheet is a `purchase_abandoned(failed)`, not a start.
  Future<void> purchaseStarted(String productId,
      {String? period, bool? trial, String source = 'pro_modal'}) async {
    await logEvent('purchase_started',
        _purchaseParams(productId, period: period, trial: trial, source: source));
    await logEvent('purchase_start', {'product_id': productId});   // legacy, one release
  }

  Future<void> purchaseCompleted(String productId,
          {String? period, bool? trial, String source = 'pro_modal'}) =>
      logEvent('purchase_success',
          _purchaseParams(productId, period: period, trial: trial, source: source));

  Future<void> purchaseRestored() => logEvent('purchase_restored');

  /// The purchase did not end in a transaction.
  /// [reason]: `cancelled` (user closed the sheet), `failed` (store/product/StoreKit
  /// error) or `pending` (Ask to Buy / payment still to be approved).
  Future<void> purchaseAbandoned(String productId, String reason,
          {String? errorCode, String source = 'pro_modal'}) =>
      logEvent('purchase_abandoned', {
        'product_id': productId,
        'reason': reason,
        'source': source,
        if (errorCode != null && errorCode.isNotEmpty)
          'error_code': errorCode.length > 100 ? errorCode.substring(0, 100) : errorCode,
      });

  Map<String, Object> _purchaseParams(String productId,
      {String? period, bool? trial, required String source}) {
    return {
      'product_id': productId,
      'source': source,
      if (period != null) 'period': period,
      // firebase_analytics only takes String/num values
      if (trial != null) 'trial': trial ? 1 : 0,
    };
  }

  // MARK: - Onboarding
  Future<void> onboardingStarted() => logEvent('onboarding_start');

  Future<void> onboardingStepViewed(int step) async {
    await logEvent('onboarding_step_viewed', {'step': step});
    await logEvent('onboarding_step', {'step': step});   // legacy, one release
  }

  Future<void> onboardingCompleted() async {
    await logEvent('onboarding_completed');
    await logEvent('onboarding_complete');   // legacy, one release
  }

  Future<void> onboardingSkipped(int atStep) =>
      logEvent('onboarding_skip', {'step': atStep});
}
