// Repro of the macOS 11 channel errors (Mac 45.4.0, Crashlytics 0e1f012b /
// 142a0e60 / 7a70bcae / e385f7ce, 6+5+2+2 users, sample on macOS 11.7.11):
//   PlatformException(channel-error, Unable to establish connection on channel:
//   "dev.flutter.pigeon.in_app_purchase_storekit.InAppPurchase2API.*")
// in_app_purchase_storekit 0.4.x runs StoreKit 2 in Dart, but registers the
// native InAppPurchase2API channels only on macOS 12+ / iOS 15+. The app boots
// the store and opens the real ProModal against an emulated macOS 11 native
// side (StoreKit 1 channels only, supportsStoreKit2 = false).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:meus_gastos/controllers/Purchase/ProModal.dart';
import 'package:meus_gastos/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'native_storekit_emulator.dart';

/// The app's StoreKit boot step. Field 45.4.0 has it inline in lib/main.dart
/// (`InAppPurchase.instance.isAvailable();`, first call after the binding).
Future<void> bootStoreKit() async {
  // ignore: unawaited_futures
  InAppPurchase.instance.isAvailable();
}

void main() {
  testWidgets(
    'macOS 11 (no StoreKit 2): boot + paywall never call InAppPurchase2API',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final native = NativeStoreKitEmulator(hasStoreKit2: false)..install();

      await bootStoreKit();
      tester.view.physicalSize = const Size(1200, 2000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ProModal(isLoading: false, onSubscriptionPurchased: () {}),
      ));
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      await tester.tap(find.byType(ElevatedButton));
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump();

      expect(native.storeKit2Calls, isEmpty,
          reason: 'each of these is a channel-error on macOS 11');
      expect(tester.takeException(), isNull);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.macOS),
  );
}
