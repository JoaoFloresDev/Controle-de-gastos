// Repro of the Mac 45.4.0 paywall crashes (Crashlytics, 90 d):
//   c20c4994  Bad state: No element  in _ProModalState._fetchProductDetails
//   e445dc0a  unhandled PlatformException(storekit2_purchase_cancelled)
//             from InAppPurchaseStoreKitPlatform.buyNonConsumable
// Drives the real ProModal against a fake store platform.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meus_gastos/controllers/Purchase/ProModal.dart';
import 'package:meus_gastos/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_store_platform.dart';

Future<void> _pumpPaywall(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1200, 2000);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('en'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: ProModal(isLoading: false, onSubscriptionPurchased: () {}),
  ));
  // Let initState's store queries resolve (no pumpAndSettle: spinners).
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  // Field stack: ProModal.dart:163 (monthly lookup) -> the store answered
  // with yearly.pro only; the yearly lookup (line 161) fails the same way.
  for (final (id, price, shown) in [
    ('yearly.pro', 29.99, '\$29.99'),
    ('monthly.pro', 4.99, '\$4.99'),
  ]) {
    testWidgets(
        'c20c4994: store returns only $id -> paywall loads without '
        '"Bad state: No element"', (tester) async {
      FakeStorePlatform(products: [storeProduct(id, price)]).install();

      await _pumpPaywall(tester);

      expect(tester.takeException(), isNull);
      expect(find.text(shown), findsOneWidget);
    });
  }

  testWidgets(
      'e445dc0a: user cancels the StoreKit 2 sheet -> no uncaught '
      'PlatformException, CTA usable again', (tester) async {
    final store = FakeStorePlatform(
      products: [
        storeProduct('yearly.pro', 29.99),
        storeProduct('monthly.pro', 4.99),
      ],
      buyError: PlatformException(
        code: 'storekit2_purchase_cancelled',
        message: 'This transaction has been cancelled by the user.',
        details: 'Product ID : yearly.pro',
      ),
    )..install();

    await _pumpPaywall(tester);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byType(ElevatedButton));
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }

    expect(store.buyCalls, 1);
    expect(tester.takeException(), isNull);
    final cta = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(cta.onPressed, isNotNull, reason: 'CTA stuck in loading');
  });
}
