// entitlement-gate: covers lib/controllers/Purchase/PurchaseEntitlement.dart lib/controllers/Purchase/ProPurchaseController.dart lib/services/ProManeger.dart
// entitlement-gate: cases a b c d e
//
// Release gate "assinante nunca perde premium" (João 09/12/2026): a paying
// subscriber never loses Pro, a refund or an expired subscription never
// grants it. scripts/verify/checks/entitlement_gate.py blocks the release
// unless this file passes on the code being shipped.
//
//   (a) active subscription → Pro
//   (b) offline / StoreKit error / empty answer with stored Pro → stays Pro
//   (c) refunded / revoked → no Pro
//   (d) expired beyond the billing grace period → no Pro
//   (e) billing grace period / billing retry → stays Pro
//
// Grandfathering: the app never writes a Pro flag back to false, so (c) and
// (d) mean "never granted", and a stored flag survives any replay.
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:meus_gastos/controllers/Purchase/ProPurchaseController.dart';
import 'package:meus_gastos/controllers/Purchase/PurchaseEntitlement.dart';
import 'package:meus_gastos/services/ProManeger.dart';
import 'package:shared_preferences/shared_preferences.dart';

// MARK: - Helpers

PurchaseDetails _transaction({
  String productId = 'yearly.pro',
  PurchaseStatus status = PurchaseStatus.restored,
  DateTime? expires,
  DateTime? revoked,
  IAPError? error,
}) {
  final json = <String, dynamic>{
    'productId': productId,
    'purchaseDate': DateTime.now()
        .subtract(const Duration(days: 400))
        .millisecondsSinceEpoch,
    if (expires != null) 'expiresDate': expires.millisecondsSinceEpoch,
    if (revoked != null) 'revocationDate': revoked.millisecondsSinceEpoch,
  };
  final details = PurchaseDetails(
    purchaseID: '2000000123',
    productID: productId,
    verificationData: PurchaseVerificationData(
      localVerificationData: jsonEncode(json),
      serverVerificationData: '',
      source: 'app_store',
    ),
    transactionDate: '${DateTime.now().millisecondsSinceEpoch}',
    status: status,
  );
  details.error = error;
  return details;
}

Future<void> _settle() async {
  for (var i = 0; i < 5; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

/// Feeds [updates] through the paywall's purchase stream handler and returns
/// what the app decides on the next launch (ProManeger reads the stored flags).
Future<bool> _proAfter(List<PurchaseDetails> updates) async {
  final controller = ProPurchaseController(onSubscriptionPurchased: () {});
  controller.handlePurchaseUpdates(updates);
  await _settle();
  controller.dispose();
  return ProManeger().checkUserProStatus();
}

DateTime _days(int n) => DateTime.now().add(Duration(days: n));

// MARK: - Tests

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('(a) active subscription', () {
    test('a purchase with a running period unlocks Pro', () async {
      expect(
        await _proAfter([
          _transaction(status: PurchaseStatus.purchased, expires: _days(300)),
        ]),
        isTrue,
      );
    });

    test('a restore of an active monthly plan unlocks Pro', () async {
      expect(
        await _proAfter([
          _transaction(productId: 'monthly.pro', expires: _days(20)),
        ]),
        isTrue,
      );
    });
  });

  group('(b) stored Pro survives errors, offline and empty answers', () {
    setUp(() => SharedPreferences.setMockInitialValues({'yearly.pro': true}));

    test('launch with no store answer at all stays Pro', () async {
      expect(await ProManeger().checkUserProStatus(), isTrue);
    });

    test('an empty restore answer stays Pro', () async {
      expect(await _proAfter([]), isTrue);
    });

    test('a StoreKit error stays Pro', () async {
      expect(
        await _proAfter([
          _transaction(
            status: PurchaseStatus.error,
            error: IAPError(
                source: 'app_store', code: 'storekit_network', message: 'x'),
          ),
        ]),
        isTrue,
      );
    });

    test('an expired or revoked replay never downgrades a stored Pro',
        () async {
      expect(
        await _proAfter([
          _transaction(expires: _days(-200)),
          _transaction(revoked: _days(-1), expires: _days(100)),
        ]),
        isTrue,
      );
    });
  });

  group('(c) refunded / revoked', () {
    test('a refunded subscription does not unlock', () async {
      expect(
        await _proAfter([
          _transaction(expires: _days(200), revoked: _days(-2)),
        ]),
        isFalse,
      );
    });

    test('a refunded purchase reported as purchased does not unlock',
        () async {
      expect(
        await _proAfter([
          _transaction(
            status: PurchaseStatus.purchased,
            expires: _days(200),
            revoked: _days(-2),
          ),
        ]),
        isFalse,
      );
    });
  });

  group('(d) expired beyond the grace period', () {
    test('a lapsed subscription replayed on a fresh install keeps the paywall',
        () async {
      expect(await _proAfter([_transaction(expires: _days(-60))]), isFalse);
    });

    test('a lapsed purchase reported as purchased does not unlock', () async {
      expect(
        await _proAfter([
          _transaction(status: PurchaseStatus.purchased, expires: _days(-90)),
        ]),
        isFalse,
      );
    });
  });

  group('(e) billing grace period', () {
    test('a subscription in billing retry a few days past renewal stays Pro',
        () async {
      expect(await _proAfter([_transaction(expires: _days(-3))]), isTrue);
    });

    test('the policy keeps grace up to the longest Apple window', () {
      final ended = DateTime(2026, 12, 1);
      final details = _transaction(expires: ended);
      expect(
        PurchaseEntitlement.grantsAccess(details,
            now: ended.add(const Duration(days: 27))),
        isTrue,
      );
      expect(
        PurchaseEntitlement.grantsAccess(details,
            now: ended.add(const Duration(days: 29))),
        isFalse,
      );
    });
  });

  test('pending and cancelled never unlock', () async {
    expect(
      await _proAfter([
        _transaction(status: PurchaseStatus.pending, expires: _days(300)),
        _transaction(status: PurchaseStatus.canceled, expires: _days(300)),
      ]),
      isFalse,
    );
  });
}
