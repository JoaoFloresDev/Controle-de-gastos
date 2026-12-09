// Regression tests for the two paywall crashes of 45.3.1 (build 14) in Crashlytics:
// - 49554b28: "Null check operator used on a null value" in State.setState from
//   _ProModalState._fetchProductDetails (paywall closed before the store answered).
// - 447c9779: uncaught PlatformException(StoreKitError) from buyNonConsumable.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_platform_interface/in_app_purchase_platform_interface.dart';
import 'package:meus_gastos/controllers/Purchase/ProModal.dart';
import 'package:meus_gastos/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

// MARK: - Fake store

class FakeStore extends InAppPurchasePlatform {
  Completer<ProductDetailsResponse>? pendingQuery;
  Object? buyError;
  final StreamController<List<PurchaseDetails>> _purchases =
      StreamController<List<PurchaseDetails>>.broadcast();

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => _purchases.stream;

  @override
  Future<bool> isAvailable() async => true;

  @override
  Future<ProductDetailsResponse> queryProductDetails(Set<String> identifiers) {
    final pending = pendingQuery;
    if (pending != null) return pending.future;
    return Future.value(ProductDetailsResponse(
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
  }

  @override
  Future<bool> buyNonConsumable({required PurchaseParam purchaseParam}) async {
    final error = buyError;
    if (error != null) throw error;
    return true;
  }

  @override
  Future<void> restorePurchases({String? applicationUserName}) async {}
}

// MARK: - Helpers

Widget _host(Widget child, {Locale locale = const Locale('en')}) => MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    );

ProModal _paywall() => ProModal(
      isLoading: false,
      onSubscriptionPurchased: () {},
      onClose: () {},
    );

void main() {
  late FakeStore store;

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
  });

  testWidgets('closing the paywall before prices load does not call setState after dispose',
      (tester) async {
    store.pendingQuery = Completer<ProductDetailsResponse>();
    await tester.pumpWidget(_host(_paywall()));
    await tester.pump();

    await tester.pumpWidget(_host(const SizedBox()));
    store.pendingQuery!.complete(ProductDetailsResponse(
      productDetails: const [],
      notFoundIDs: const ['yearly.pro', 'monthly.pro'],
    ));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('a StoreKit error on purchase is handled and the button comes back',
      (tester) async {
    store.buyError = PlatformException(code: 'unknown', message: 'StoreKitError');
    await tester.pumpWidget(_host(_paywall()));
    await tester.pumpAndSettle();

    final cta = find.byType(ElevatedButton);
    await tester.ensureVisible(cta);
    await tester.tap(cta);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(tester.widget<ElevatedButton>(cta).onPressed, isNotNull);
  });

  testWidgets('a cancelled StoreKit 2 purchase brings the button back', (tester) async {
    store.buyError = PlatformException(code: 'storekit2_purchase_cancelled');
    await tester.pumpWidget(_host(_paywall()));
    await tester.pumpAndSettle();

    final cta = find.byType(ElevatedButton);
    await tester.ensureVisible(cta);
    await tester.tap(cta);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(tester.widget<ElevatedButton>(cta).onPressed, isNotNull);
  });

  // Lab paywall standard (João 03/12/2026): no free-trial copy and no
  // "best value" tag on any plan; the close button is small but tappable.
  for (final locale in const [Locale('en'), Locale('pt')]) {
    testWidgets('paywall in ${locale.languageCode} has no trial copy or badge',
        (tester) async {
      await tester.pumpWidget(_host(_paywall(), locale: locale));
      await tester.pumpAndSettle();

      final banned = RegExp(
        // Never "no ads" as a benefit: the app has no ads.
        r'trial|days free|best value|popular|gr[aá]tis|teste|melhor valor'
        r'|an[uú]ncio|\bads?\b|ad-free',
        caseSensitive: false,
      );
      final texts = tester
          .widgetList<Text>(find.byType(Text))
          .map((t) => t.data ?? '')
          .toList();
      expect(texts.where(banned.hasMatch), isEmpty);
      expect(find.text(locale.languageCode == 'pt' ? 'Assinar' : 'Subscribe'),
          findsOneWidget);

      final close = tester.getSize(find.byKey(const Key('paywall_close')));
      expect(close.width, greaterThanOrEqualTo(44));
      expect(close.height, greaterThanOrEqualTo(44));
    });
  }
}
