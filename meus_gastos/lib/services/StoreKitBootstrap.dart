import 'dart:async';
import 'dart:io';

import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';

// MARK: - StoreKit boot

bool _storeKitSupported = true;

/// False on systems without StoreKit 2 (macOS 11 / iOS 14), where the store
/// must not be touched at all; the paywall shows its "could not load plans"
/// row instead. True everywhere else, and before [configureStoreKit] runs.
bool get isStoreKitSupported => _storeKitSupported;

/// in_app_purchase_storekit 0.4.x always runs on StoreKit 2 in Dart, but its
/// native SK2 channels are only registered on iOS 15+ / macOS 12+. On macOS 11
/// (the Mac build's deployment target) every store call failed with
/// `PlatformException(channel-error ... InAppPurchase2API.*)` — Crashlytics
/// 0e1f012b, 142a0e60, 7a70bcae, e385f7ce.
///
/// There is no StoreKit 1 fallback to switch to: the plugin's
/// enableStoreKit1() sets `useStoreKit2 = !supportsStoreKit2`, i.e. it moves
/// SK2-capable systems to SK1 and leaves SK2 on the ones that lack it. So the
/// plugin default (SK2) is kept, and the store is marked unsupported where the
/// native side says SK2 is missing.
Future<void> configureStoreKit() async {
  if (!(Platform.isIOS || Platform.isMacOS)) return;
  try {
    _storeKitSupported = await SKRequestMaker.supportsStoreKit2();
  } catch (_) {
    // Could not ask the native side: keep the plugin default.
    _storeKitSupported = true;
  }
  if (!_storeKitSupported) return;
  unawaited(
    InAppPurchase.instance.isAvailable().catchError((Object _) => false),
  );
}
