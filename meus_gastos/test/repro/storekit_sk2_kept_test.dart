// Guard for the macOS 11 fix: on systems WITH StoreKit 2 (macOS 12+ /
// iOS 15+, i.e. almost every user) the boot step must keep the plugin's
// StoreKit 2 path. Passes on the field build; it is here so a fallback for
// macOS 11 cannot silently move everyone else to StoreKit 1.

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:meus_gastos/services/StoreKitBootstrap.dart';

import 'native_storekit_emulator.dart';

/// The app's StoreKit boot step: since the fix it is configureStoreKit()
/// (lib/services/StoreKitBootstrap.dart), called first thing in main().
Future<void> bootStoreKit() => configureStoreKit();

void main() {
  testWidgets(
    'macOS 12+ (StoreKit 2 available): store calls go to StoreKit 2',
    (tester) async {
      final native = NativeStoreKitEmulator(hasStoreKit2: true)..install();

      await bootStoreKit();
      native.calls.clear();
      expect(await InAppPurchase.instance.isAvailable(), isTrue);

      expect(native.calls, ['InAppPurchase2API.canMakePayments']);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.macOS),
  );
}
