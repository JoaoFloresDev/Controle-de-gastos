// Premium leak of 45.3.3 (report 2026-12-08_paywall-skip-lapsed): any
// transaction StoreKit delivered unlocked Pro, even expired or refunded ones,
// and plugin 0.4.3 never finished them. These tests pin the fix.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_platform_interface/in_app_purchase_platform_interface.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:meus_gastos/controllers/Purchase/ProModal.dart';
import 'package:meus_gastos/controllers/Purchase/PurchaseEntitlement.dart';
import 'package:meus_gastos/l10n/app_localizations.dart';
import 'package:meus_gastos/services/AnalyticsService.dart';
import 'package:meus_gastos/services/ProManeger.dart';
import 'package:shared_preferences/shared_preferences.dart';

// MARK: - Fake store

class FakeStore extends InAppPurchasePlatform {
  final StreamController<List<PurchaseDetails>> purchases =
      StreamController<List<PurchaseDetails>>.broadcast();
  final List<PurchaseDetails> completed = [];

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => purchases.stream;

  @override
  Future<bool> isAvailable() async => true;

  @override
  Future<ProductDetailsResponse> queryProductDetails(Set<String> identifiers) =>
      Future.value(ProductDetailsResponse(
        productDetails: identifiers
            .map((id) => ProductDetails(
                  id: id,
                  title: id,
                  description: id,
                  price: r'$1.00',
                  rawPrice: 1.0,
                  currencyCode: 'USD',
                  currencySymbol: r'$',
                ))
            .toList(),
        notFoundIDs: const [],
      ));

  @override
  Future<bool> buyNonConsumable({required PurchaseParam purchaseParam}) async =>
      true;

  @override
  Future<void> restorePurchases({String? applicationUserName}) async {}

  @override
  Future<void> completePurchase(PurchaseDetails purchase) async {
    completed.add(purchase);
  }
}

// MARK: - Helpers

final _now = DateTime.now();

SK2PurchaseDetails _transaction({
  required PurchaseStatus status,
  required DateTime? expiresAt,
  String productId = 'yearly.pro',
  String id = '2000000123',
  DateTime? revokedAt,
}) {
  final json = <String, Object>{
    'productId': productId,
    if (expiresAt != null) 'expiresDate': expiresAt.millisecondsSinceEpoch,
    if (revokedAt != null) 'revocationDate': revokedAt.millisecondsSinceEpoch,
  };
  return SK2PurchaseDetails(
    productID: productId,
    purchaseID: id,
    verificationData: PurchaseVerificationData(
      localVerificationData: jsonEncode(json),
      serverVerificationData: 'jws',
      source: 'app_store',
    ),
    transactionDate: _now
        .subtract(const Duration(days: 400))
        .millisecondsSinceEpoch
        .toString(),
    status: status,
    expirationDate: expiresAt?.millisecondsSinceEpoch.toString(),
  );
}

Widget _host(Widget child) => MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    );

void main() {
  late FakeStore store;
  late int unlockedCalls;
  late List<String> events;

  ProModal paywall() => ProModal(
        isLoading: false,
        onSubscriptionPurchased: () => unlockedCalls++,
        onClose: () {},
      );

  setUpAll(() {
    // Create the singleton without registering a real (channel-backed) store.
    debugDefaultTargetPlatformOverride = TargetPlatform.fuchsia;
    InAppPurchase.instance;
    debugDefaultTargetPlatformOverride = null;
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    store = FakeStore();
    InAppPurchasePlatform.instance = store;
    unlockedCalls = 0;
    events = [];
    AnalyticsService.debugOnEvent = (name, _) => events.add(name);
  });

  tearDown(() => AnalyticsService.debugOnEvent = null);

  // MARK: - Paywall

  testWidgets('expired transaction on a fresh install: paywall stays, no Pro',
      (tester) async {
    await tester.pumpWidget(_host(paywall()));
    await tester.pumpAndSettle();

    final expired = _transaction(
      status: PurchaseStatus.purchased,
      expiresAt: _now.subtract(const Duration(days: 30)),
    );
    store.purchases.add([expired]);
    await tester.pumpAndSettle();

    final prefs = await SharedPreferences.getInstance();
    expect(unlockedCalls, 0);
    expect(prefs.getBool('yearly.pro'), isNull);
    expect(prefs.getBool('monthly.pro'), isNull);
    expect(await ProManeger().checkUserProStatus(), isFalse);
    expect(find.text('Subscribe'), findsOneWidget);
    expect(events, isNot(contains('purchase_success')));
    // Finished anyway, so StoreKit stops replaying it on every launch.
    expect(store.completed, [expired]);
  });

  testWidgets('refunded transaction does not unlock', (tester) async {
    await tester.pumpWidget(_host(paywall()));
    await tester.pumpAndSettle();

    store.purchases.add([
      _transaction(
        status: PurchaseStatus.purchased,
        expiresAt: _now.add(const Duration(days: 200)),
        revokedAt: _now.subtract(const Duration(days: 1)),
      ),
    ]);
    await tester.pumpAndSettle();

    expect(unlockedCalls, 0);
    expect(await ProManeger().checkUserProStatus(), isFalse);
  });

  testWidgets('valid purchase started on the paywall unlocks Pro',
      (tester) async {
    await tester.pumpWidget(_host(paywall()));
    await tester.pumpAndSettle();

    final cta = find.byType(ElevatedButton);
    await tester.ensureVisible(cta);
    await tester.tap(cta);
    await tester.pump();

    final bought = _transaction(
      status: PurchaseStatus.purchased,
      expiresAt: _now.add(const Duration(days: 365)),
    );
    store.purchases.add([bought]);
    await tester.pumpAndSettle();

    final prefs = await SharedPreferences.getInstance();
    expect(unlockedCalls, 1);
    expect(prefs.getBool('yearly.pro'), isTrue);
    expect(await ProManeger().checkUserProStatus(), isTrue);
    expect(find.text('Subscribed'), findsOneWidget);
    expect(events.where((e) => e == 'purchase_success'), hasLength(1));
    expect(store.completed, [bought]);
  });

  testWidgets('active subscription from the silent restore unlocks and logs a restore',
      (tester) async {
    await tester.pumpWidget(_host(paywall()));
    await tester.pumpAndSettle();

    store.purchases.add([
      _transaction(
        status: PurchaseStatus.restored,
        expiresAt: _now.add(const Duration(days: 20)),
        productId: 'monthly.pro',
      ),
    ]);
    await tester.pumpAndSettle();

    final prefs = await SharedPreferences.getInstance();
    expect(unlockedCalls, 1);
    expect(prefs.getBool('monthly.pro'), isTrue);
    expect(events, contains('purchase_restore'));
    expect(events, isNot(contains('purchase_success')));
  });

  testWidgets('renewal not started on the paywall unlocks without purchase_success',
      (tester) async {
    await tester.pumpWidget(_host(paywall()));
    await tester.pumpAndSettle();

    store.purchases.add([
      _transaction(
        status: PurchaseStatus.purchased,
        expiresAt: _now.add(const Duration(days: 365)),
      ),
    ]);
    await tester.pumpAndSettle();

    expect(unlockedCalls, 1);
    expect(events, isNot(contains('purchase_success')));
  });

  testWidgets('existing stored Pro stays Pro even after an expired transaction',
      (tester) async {
    SharedPreferences.setMockInitialValues({'yearly.pro': true});
    await tester.pumpWidget(_host(paywall()));
    await tester.pumpAndSettle();

    store.purchases.add([
      _transaction(
        status: PurchaseStatus.purchased,
        expiresAt: _now.subtract(const Duration(days: 90)),
      ),
    ]);
    store.purchases.add([
      PurchaseDetails(
        productID: 'yearly.pro',
        purchaseID: null,
        verificationData: PurchaseVerificationData(
          localVerificationData: '',
          serverVerificationData: '',
          source: 'app_store',
        ),
        transactionDate: null,
        status: PurchaseStatus.error,
      ),
    ]);
    await tester.pumpAndSettle();

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('yearly.pro'), isTrue);
    expect(await ProManeger().checkUserProStatus(), isTrue);
    expect(find.text('Subscribed'), findsOneWidget);
  });

  // MARK: - Policy

  test('grace period restore (expiration in the past) still unlocks', () {
    final inGrace = _transaction(
      status: PurchaseStatus.restored,
      expiresAt: _now.subtract(const Duration(days: 2)),
    );
    expect(PurchaseEntitlement.grantsAccess(inGrace), isTrue);
  });

  test('pending and cancelled never unlock', () {
    for (final status in [PurchaseStatus.pending, PurchaseStatus.canceled]) {
      expect(
        PurchaseEntitlement.grantsAccess(
            _transaction(status: status, expiresAt: null)),
        isFalse,
      );
    }
  });

  // MARK: - Lock file

  test('pubspec.lock pins in_app_purchase_storekit >= 0.4.13', () {
    final lock = File('pubspec.lock').readAsStringSync();
    final match = RegExp(
      r'^  in_app_purchase_storekit:\n(?:    .*\n)*?    version: "(\d+)\.(\d+)\.(\d+)',
      multiLine: true,
    ).firstMatch(lock);
    expect(match, isNotNull, reason: 'plugin missing from pubspec.lock');
    final version = [1, 2, 3].map((i) => int.parse(match!.group(i)!)).toList();
    final atLeast = version[0] > 0 ||
        version[1] > 4 ||
        (version[1] == 4 && version[2] >= 13);
    expect(atLeast, isTrue, reason: 'locked ${version.join('.')}');
  });
}
