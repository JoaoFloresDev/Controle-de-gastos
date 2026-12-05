import 'dart:async';
import 'dart:io';

import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';

// MARK: - StoreKit boot

/// in_app_purchase_storekit 0.4.x uses StoreKit 2 by default, but its native
/// SK2 channel is only registered on iOS 15+ / macOS 12+. On older systems
/// (the Mac build supports macOS 11) every SK2 call failed with
/// `PlatformException(channel-error ...)` — Crashlytics 0e1f012b, 142a0e60,
/// 7a70bcae, e385f7ce — and the paywall never loaded. enableStoreKit1() asks
/// the native side and keeps SK2 only where it is supported, SK1 otherwise.
Future<void> configureStoreKit() async {
  if (!(Platform.isIOS || Platform.isMacOS)) return;
  try {
    // ignore: deprecated_member_use
    await InAppPurchaseStoreKitPlatform.enableStoreKit1();
  } catch (_) {
    // Keep the plugin default; the paywall handles store errors itself.
  }
  unawaited(
    InAppPurchase.instance.isAvailable().catchError((Object _) => false),
  );
}
