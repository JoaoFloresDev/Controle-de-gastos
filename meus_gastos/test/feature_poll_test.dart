// Display rule of the one-tap feature poll (card #375): 5 distinct days AND 7 days since
// install, once only, never blocked / in a review session / in the first session after an update.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meus_gastos/feature_poll/feature_poll.dart';

FeaturePollConfig _config() => const FeaturePollConfig(
      appSlug: 'test_app',
      bundleId: 'com.gambitstudio.test',
      appVersion: '1.0',
      languageCode: 'pt',
      endpoint: 'http://127.0.0.1:9/none',
      options: [
        FeaturePollOption('a', 'A'),
        FeaturePollOption('b', 'B'),
        FeaturePollOption('c', 'C'),
      ],
      strings: FeaturePollStrings(
          title: 't', subtitle: 's', other: 'o', close: 'x', thanksTitle: 'ty', thanksBody: 'tb'),
      style: FeaturePollStyle(
          accent: Colors.blue,
          cardBackground: Colors.white,
          textPrimary: Colors.black,
          textSecondary: Colors.grey,
          outline: Colors.grey),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final start = DateTime(2026, 12, 1, 10);

  bool eligible({int days = 6, int? installed = 10, bool retired = false, bool blocked = false,
          bool review = false, bool update = false}) =>
      FeaturePollRule.isEligible(
        distinctUseDays: days,
        daysSinceInstall: installed,
        isRetired: retired,
        isBlocked: blocked,
        reviewRequestedThisSession: review,
        isFirstSessionAfterUpdate: update,
      );

  test('thresholds live in one place', () {
    expect(FeaturePollRule.minDistinctDays, 5);
    expect(FeaturePollRule.minDaysSinceInstall, 7);
  });

  test('needs 5 distinct days AND 7 days since install', () {
    expect(eligible(days: 4, installed: 30), isFalse);
    expect(eligible(days: 5, installed: 6), isFalse);
    expect(eligible(days: 9, installed: null), isFalse);
    expect(eligible(days: 5, installed: 7), isTrue);
  });

  test('blocks: once only, onboarding/paywall, review session, first session after update', () {
    expect(eligible(), isTrue);
    expect(eligible(retired: true), isFalse);
    expect(eligible(blocked: true), isFalse);
    expect(eligible(review: true), isFalse);
    expect(eligible(update: true), isFalse);
  });

  test('service: distinct days, install age, once only, dismiss', () async {
    SharedPreferences.setMockInitialValues({});
    final service = FeaturePollService.forTesting();
    await service.loadForTesting();
    for (var i = 0; i < 4; i++) {
      await service.recordUse(now: start.add(Duration(days: i)));
    }
    await service.recordUse(now: start.add(const Duration(days: 3, hours: 2)));
    expect(service.distinctUseDays, 4);
    expect(service.shouldShow('premium_v1', isBlocked: false, now: start.add(const Duration(days: 8))), isFalse);
    await service.recordUse(now: start.add(const Duration(days: 4)));
    expect(service.distinctUseDays, 5);
    expect(service.shouldShow('premium_v1', isBlocked: false, now: start.add(const Duration(days: 6))), isFalse,
        reason: '6 days since the first use');
    final day7 = start.add(const Duration(days: 7));
    expect(service.shouldShow('premium_v1', isBlocked: false, now: day7), isTrue);
    expect(service.shouldShow('premium_v1', isBlocked: true, now: day7), isFalse);

    service.noteVisible('premium_v1');
    expect(service.shouldShow('premium_v1', isBlocked: false, now: day7), isTrue, reason: 'stays this session');
    final next = FeaturePollService.forTesting();
    await next.loadForTesting();
    expect(next.shouldShow('premium_v1', isBlocked: false, now: day7), isFalse, reason: 'once only');
    expect(next.shouldShow('premium_v2', isBlocked: false, now: day7), isTrue, reason: 'a new poll id');

    next.dismiss('premium_v2');
    expect(next.shouldShow('premium_v2', isBlocked: false, now: day7), isFalse);
  });

  test('first session after an update and review session never show', () async {
    SharedPreferences.setMockInitialValues({});
    final fresh = FeaturePollService.forTesting();
    await fresh.startSession(appVersion: '1.0', now: start, buildStamp: 'b1');
    for (var i = 1; i < 5; i++) {
      await fresh.recordUse(now: start.add(Duration(days: i)));
    }
    final day8 = start.add(const Duration(days: 8));
    expect(fresh.isFirstSessionAfterUpdate, isFalse);
    expect(fresh.shouldShow('premium_v1', isBlocked: false, now: day8), isTrue);
    fresh.noteReviewRequested();
    expect(fresh.shouldShow('premium_v1', isBlocked: false, now: day8), isFalse);

    final updated = FeaturePollService.forTesting();
    await updated.startSession(appVersion: '1.1', now: day8, buildStamp: 'b1');
    expect(updated.isFirstSessionAfterUpdate, isTrue);
    expect(updated.shouldShow('premium_v1', isBlocked: false, now: day8), isFalse);
  });

  test('answer: thanks, one event, queued payload with server keys, fixed option order', () async {
    SharedPreferences.setMockInitialValues({});
    final service = FeaturePollService.forTesting();
    await service.loadForTesting();
    final events = <String, Map<String, Object>>{};
    service.onEvent = (name, params) => events[name] = params;
    final config = _config();
    final order = service.orderedOptions(config).map((o) => o.id).toList();
    for (var i = 0; i < 4; i++) {
      expect(service.orderedOptions(config).map((o) => o.id).toList(), order);
    }
    service.answer(config.options.first, 2, config);
    service.answer(config.options.first, 2, config);
    expect(service.phase, FeaturePollPhase.thanks);
    expect(events['feature_poll_answered'], {'option': 'a', 'position': '2', 'poll_id': 'premium_v1'});
    final payload = service.buildPayload(config, 'a', 2);
    expect(payload.keys.toSet(), {
      'kind', 'suggestion_id', 'app', 'app_version', 'locale', 'poll_id', 'option', 'position', 'text',
      'source', 'days_since_install', 'core_action_count', 'is_pro', 'ios'
    });
    expect(payload['kind'], 'poll');
    service.finishThanks();
    expect(service.phase, FeaturePollPhase.closed);
  });
}
