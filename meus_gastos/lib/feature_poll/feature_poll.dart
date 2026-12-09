// One-tap feature poll (card #375, João 08/12/2026: "Pode os dois") — Dart port of
// GambitCoreKit's FeaturePoll (FeaturePollRule / FeaturePollService). A returning user taps
// one of 3 options (the premium candidates of the app) or "Outra coisa…", which opens the
// suggestion sheet. Answers: GA4 `feature_poll_answered(poll_id, option, position)` +
// one line in https://gambitstudiotech.com/api/suggest.php (kind = "poll") → lab hub.
// Design: _GambitStudio/reports/2026-12-08_feature-poll/UX-DECISIONS.md.
// Same rule, keys and payload as the Swift kit; keep both in step.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

// MARK: - Display rule

/// When the card may appear. João 08/12/2026: "Talvez pode ser mais pra frente, pra nao
/// chatear o usuário" — the thresholds live here, in one place, to be tuned later.
class FeaturePollRule {
  FeaturePollRule._();

  /// Different calendar days with the app opened.
  static const int minDistinctDays = 5;

  /// Days since install (first recorded use).
  static const int minDaysSinceInstall = 7;

  /// How long "Recebido, obrigado!" stays before the card leaves.
  static const Duration thanksDuration = Duration(milliseconds: 2500);

  /// Shown once only; never blocked (onboarding / paywall), in the review session or in the
  /// first session after an update.
  static bool isEligible({
    required int distinctUseDays,
    required int? daysSinceInstall,
    required bool isRetired,
    required bool isBlocked,
    required bool reviewRequestedThisSession,
    required bool isFirstSessionAfterUpdate,
  }) {
    if (isRetired || isBlocked || reviewRequestedThisSession || isFirstSessionAfterUpdate) {
      return false;
    }
    if (daysSinceInstall == null || daysSinceInstall < minDaysSinceInstall) return false;
    return distinctUseDays >= minDistinctDays;
  }
}

// MARK: - Config

class FeaturePollOption {
  const FeaturePollOption(this.id, this.title);

  /// `^[a-z0-9_]{1,30}$` ("weekly_menu"); reaches GA4 and the server.
  final String id;
  final String title;

  static const String otherId = 'other';
}

class FeaturePollStrings {
  const FeaturePollStrings({
    required this.title,
    required this.subtitle,
    required this.other,
    required this.close,
    required this.thanksTitle,
    required this.thanksBody,
  });

  final String title;
  final String subtitle;
  final String other;
  final String close;
  final String thanksTitle;
  final String thanksBody;
}

class FeaturePollStyle {
  const FeaturePollStyle({
    required this.accent,
    required this.cardBackground,
    required this.textPrimary,
    required this.textSecondary,
    required this.outline,
    this.cornerRadius = 20,
    this.shadowOpacity = 0,
  });

  final Color accent;
  final Color cardBackground;
  final Color textPrimary;
  final Color textSecondary;
  final Color outline;
  final double cornerRadius;
  final double shadowOpacity;
}

class FeaturePollConfig {
  const FeaturePollConfig({
    this.pollId = 'premium_v1',
    required this.appSlug,
    required this.bundleId,
    required this.appVersion,
    required this.languageCode,
    required this.options,
    required this.strings,
    required this.style,
    this.source = 'home_card',
    this.isPro = _never,
    this.endpoint = defaultEndpoint,
  });

  static const String defaultEndpoint = 'https://gambitstudiotech.com/api/suggest.php';
  static bool _never() => false;

  final String pollId;
  final String appSlug;

  /// Sent as `X-Gambit-App`; the endpoint only accepts `com.gambitstudio.*`.
  final String bundleId;
  final String appVersion;
  final String languageCode;
  final List<FeaturePollOption> options;
  final FeaturePollStrings strings;
  final FeaturePollStyle style;
  final String source;
  final bool Function() isPro;
  final String endpoint;
}

enum FeaturePollPhase { question, thanks, closed }

/// One use-day per return to the foreground.
class _ResumeObserver with WidgetsBindingObserver {
  _ResumeObserver(this.service);

  final FeaturePollService service;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(service.recordUse());
  }
}

// MARK: - Service

class FeaturePollService extends ChangeNotifier {
  FeaturePollService._();

  static final FeaturePollService instance = FeaturePollService._();

  /// For tests: a fresh instance with its own session state.
  @visibleForTesting
  factory FeaturePollService.forTesting() => FeaturePollService._();

  // Storage keys (same names as the Swift kit).
  /// Capture builds only (`--dart-define=FEATURE_POLL_PREVIEW=true`): the card opens regardless
  /// of the rule, for screenshots / UX review. Store builds never define it.
  static const bool previewBuild = bool.fromEnvironment('FEATURE_POLL_PREVIEW');

  static const String useDaysKey = 'gck.poll.useDays';
  static const String firstUseKey = 'gck.poll.firstUse';
  static const String lastVersionKey = 'gck.poll.lastVersion';
  static const String retiredPrefix = 'gck.poll.retired.';
  static const String orderPrefix = 'gck.poll.order.';
  static const String pendingKey = 'gck.poll.pending';
  static const int maxStoredDays = 31;
  static const int maxPending = 20;

  /// Analytics hook: `(name, params)` → FirebaseAnalytics.logEvent.
  void Function(String name, Map<String, Object> params)? onEvent;

  SharedPreferences? _prefs;
  bool _didStartSession = false;
  bool _isFlushing = false;

  FeaturePollPhase phase = FeaturePollPhase.question;

  /// True once the card entered the screen in this process: the review prompt waits.
  bool isCardVisibleThisSession = false;
  bool reviewRequestedThisSession = false;
  bool isFirstSessionAfterUpdate = false;

  // MARK: Session

  /// Once per launch, before the first frame of the Home. Flutter has no bundle version without
  /// a plugin, so an update is also told by the executable's timestamp (it changes with every
  /// installed build); `appVersion` is the pubspec version the app passes.
  Future<void> startSession({required String appVersion, DateTime? now, String? buildStamp}) async {
    if (_didStartSession) return;
    _didStartSession = true;
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    final build = '$appVersion|${buildStamp ?? executableStamp()}';
    final previous = prefs.getString(lastVersionKey);
    isFirstSessionAfterUpdate = previous != null && previous != build;
    await prefs.setString(lastVersionKey, build);
    await recordUse(now: now);
    WidgetsBinding.instance.addObserver(_ResumeObserver(this));
    unawaited(flushPending());
    notifyListeners();
  }

  /// Modification time of the running binary ('' when unreadable).
  static String executableStamp() {
    try {
      return '${File(Platform.resolvedExecutable).statSync().modified.millisecondsSinceEpoch}';
    } catch (_) {
      return '';
    }
  }

  /// One calendar day per call at most (call on resume).
  Future<void> recordUse({DateTime? now}) async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    final date = now ?? DateTime.now();
    if (!prefs.containsKey(firstUseKey)) {
      await prefs.setInt(firstUseKey, date.millisecondsSinceEpoch);
    }
    final days = prefs.getStringList(useDaysKey) ?? <String>[];
    final key = dayKey(date);
    if (days.contains(key) || days.length >= maxStoredDays) return;
    await prefs.setStringList(useDaysKey, [...days, key]);
    notifyListeners();
  }

  void noteReviewRequested() {
    reviewRequestedThisSession = true;
    notifyListeners();
  }

  // MARK: Rule inputs

  int get distinctUseDays => _prefs?.getStringList(useDaysKey)?.length ?? 0;

  int? daysSinceInstall({DateTime? now}) {
    final first = _prefs?.getInt(firstUseKey);
    if (first == null) return null;
    final start = DateTime.fromMillisecondsSinceEpoch(first);
    final end = now ?? DateTime.now();
    final a = DateTime(start.year, start.month, start.day);
    final b = DateTime(end.year, end.month, end.day);
    return max(0, b.difference(a).inHours ~/ 24);
  }

  bool isRetired(String pollId) => _prefs?.getBool('$retiredPrefix$pollId') ?? false;

  // MARK: Display

  /// The Home asks this on every build. Prefs not loaded yet = not shown.
  bool shouldShow(String pollId, {required bool isBlocked, DateTime? now}) {
    if (_prefs == null || phase == FeaturePollPhase.closed) return false;
    if (isCardVisibleThisSession) return !isBlocked || phase == FeaturePollPhase.thanks;
    if (previewBuild) return !isBlocked;
    return FeaturePollRule.isEligible(
      distinctUseDays: distinctUseDays,
      daysSinceInstall: daysSinceInstall(now: now),
      isRetired: isRetired(pollId),
      isBlocked: isBlocked,
      reviewRequestedThisSession: reviewRequestedThisSession,
      isFirstSessionAfterUpdate: isFirstSessionAfterUpdate,
    );
  }

  /// The card is ≥ 50% on screen: the once-only showing is used up.
  void noteVisible(String pollId) {
    if (isCardVisibleThisSession) return;
    isCardVisibleThisSession = true;
    _retire(pollId);
    _emit('feature_poll_shown', pollId);
  }

  /// The 3 options in this user's order (shuffled once, then fixed); "other" never included.
  List<FeaturePollOption> orderedOptions(FeaturePollConfig config, {Random? random}) {
    final options = config.options.where((o) => o.id != FeaturePollOption.otherId).toList();
    final ids = options.map((o) => o.id).toList();
    final key = '$orderPrefix${config.pollId}';
    final stored = _prefs?.getStringList(key);
    if (stored != null && stored.length == ids.length && stored.toSet().containsAll(ids)) {
      return stored.map((id) => options.firstWhere((o) => o.id == id)).toList();
    }
    options.shuffle(random ?? Random());
    _prefs?.setStringList(key, options.map((o) => o.id).toList());
    return options;
  }

  // MARK: Answers

  void answer(FeaturePollOption option, int position, FeaturePollConfig config) {
    if (phase != FeaturePollPhase.question) return;
    phase = FeaturePollPhase.thanks;
    _record(option.id, position, config);
    notifyListeners();
  }

  /// "Outra coisa…": counted as `other`; the card stays until the sheet sends.
  void chooseOther(int position, FeaturePollConfig config) {
    if (phase != FeaturePollPhase.question) return;
    _record(FeaturePollOption.otherId, position, config);
  }

  void closeAfterOther() {
    phase = FeaturePollPhase.closed;
    notifyListeners();
  }

  void finishThanks() {
    if (phase != FeaturePollPhase.thanks) return;
    phase = FeaturePollPhase.closed;
    notifyListeners();
  }

  /// The X: never again.
  void dismiss(String pollId) {
    if (phase == FeaturePollPhase.closed) return;
    _retire(pollId);
    phase = FeaturePollPhase.closed;
    _emit('feature_poll_dismissed', pollId);
    notifyListeners();
  }

  // MARK: Helpers

  void _retire(String pollId) => _prefs?.setBool('$retiredPrefix$pollId', true);

  void _emit(String name, String pollId, [Map<String, Object> details = const {}]) {
    onEvent?.call(name, {...details, 'poll_id': pollId});
  }

  void _record(String optionId, int position, FeaturePollConfig config) {
    _retire(config.pollId);
    _emit('feature_poll_answered', config.pollId, {'option': optionId, 'position': '$position'});
    final payload = buildPayload(config, optionId, position);
    _enqueue({'endpoint': config.endpoint, 'bundle_id': config.bundleId, 'payload': payload});
    unawaited(flushPending());
  }

  @visibleForTesting
  Map<String, Object> buildPayload(FeaturePollConfig config, String optionId, int position) => {
        'kind': 'poll',
        'suggestion_id': _uuid(),
        'app': config.appSlug,
        'app_version': config.appVersion,
        'locale': config.languageCode,
        'poll_id': config.pollId,
        'option': optionId,
        'position': position,
        'text': '',
        'source': config.source,
        'days_since_install': daysBucket(daysSinceInstall()),
        'core_action_count': '',
        'is_pro': config.isPro(),
        'ios': osVersion(),
      };

  static String dayKey(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  /// 0-1 · 2-7 · 8-30 · 30+ (same buckets as the suggestion box).
  static String daysBucket(int? days) {
    if (days == null) return '';
    if (days <= 1) return '0-1';
    if (days <= 7) return '2-7';
    if (days <= 30) return '8-30';
    return '30+';
  }

  /// "17.2" out of "Version 17.2 (Build 21C62)"; empty off iOS.
  static String osVersion() {
    if (!Platform.isIOS) return '';
    return RegExp(r'\d+(\.\d+)+').firstMatch(Platform.operatingSystemVersion)?.group(0) ?? '';
  }

  static String _uuid() {
    final r = Random.secure();
    String hex(int n) => List.generate(n, (_) => r.nextInt(16).toRadixString(16)).join();
    return '${hex(8)}-${hex(4)}-4${hex(3)}-${hex(4)}-${hex(12)}';
  }

  // MARK: Offline queue

  @visibleForTesting
  List<Map<String, dynamic>> get pending {
    final raw = _prefs?.getStringList(pendingKey) ?? const <String>[];
    return raw.map((s) => jsonDecode(s) as Map<String, dynamic>).toList();
  }

  void _savePending(List<Map<String, dynamic>> list) {
    final keep = list.length > maxPending ? list.sublist(list.length - maxPending) : list;
    if (keep.isEmpty) {
      _prefs?.remove(pendingKey);
    } else {
      _prefs?.setStringList(pendingKey, keep.map(jsonEncode).toList());
    }
  }

  void _enqueue(Map<String, dynamic> vote) => _savePending([...pending, vote]);

  /// Sends every queued vote; a vote never shows an error (kept for the next launch).
  Future<void> flushPending() async {
    if (_isFlushing || pending.isEmpty) return;
    _isFlushing = true;
    try {
      while (pending.isNotEmpty) {
        final vote = pending.first;
        if (!await _send(vote)) break;
        final rest = pending;
        rest.removeAt(0);
        _savePending(rest);
      }
    } finally {
      _isFlushing = false;
    }
  }

  /// true = stored, or refused for good (4xx except 429): it leaves the queue.
  static Future<bool> _send(Map<String, dynamic> vote) async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 20);
    try {
      final request = await client.postUrl(Uri.parse(vote['endpoint'] as String));
      request.headers.contentType = ContentType.json;
      request.headers.set('Accept', 'application/json');
      request.headers.set('X-Gambit-App', vote['bundle_id'] as String);
      request.add(utf8.encode(jsonEncode(vote['payload'])));
      final response = await request.close().timeout(const Duration(seconds: 20));
      await response.drain<void>();
      final status = response.statusCode;
      return status == 200 || (status >= 400 && status < 500 && status != 429);
    } catch (_) {
      return false;
    } finally {
      client.close(force: true);
    }
  }

  /// A text suggestion ("Outra coisa…" / "Sugerir uma ideia"): true when the server stored it.
  static Future<bool> sendSuggestion(FeaturePollConfig config, String text, String source) async {
    final payload = <String, Object>{
      'suggestion_id': _uuid(),
      'app': config.appSlug,
      'app_version': config.appVersion,
      'locale': config.languageCode,
      'chip': '',
      'text': text,
      'email': '',
      'source': source,
      'days_since_install': daysBucket(instance.daysSinceInstall()),
      'core_action_count': '',
      'is_pro': config.isPro(),
      'ios': osVersion(),
    };
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 20);
    try {
      final request = await client.postUrl(Uri.parse(config.endpoint));
      request.headers.contentType = ContentType.json;
      request.headers.set('X-Gambit-App', config.bundleId);
      request.add(utf8.encode(jsonEncode(payload)));
      final response = await request.close().timeout(const Duration(seconds: 20));
      await response.drain<void>();
      return response.statusCode == 200;
    } catch (_) {
      return false;
    } finally {
      client.close(force: true);
    }
  }

  @visibleForTesting
  Future<void> loadForTesting() async {
    _prefs = await SharedPreferences.getInstance();
  }
}
