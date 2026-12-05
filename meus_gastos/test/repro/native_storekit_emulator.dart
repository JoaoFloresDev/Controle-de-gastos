import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

// MARK: - NativeStoreKitEmulator

const String _pigeon = 'dev.flutter.pigeon.in_app_purchase_storekit';

/// Emulates the native side of in_app_purchase_storekit 0.4.x over the pigeon
/// channels and records which ones the Dart side calls.
///
/// With [hasStoreKit2] false it behaves like macOS 11: InAppPurchase2API.* is
/// not registered natively, so every call answers null and pigeon throws
/// PlatformException(channel-error, Unable to establish connection on channel)
/// — the exact production error.
class NativeStoreKitEmulator {
  NativeStoreKitEmulator({required this.hasStoreKit2});

  final bool hasStoreKit2;
  final List<String> calls = [];

  List<String> get storeKit2Calls =>
      calls.where((c) => c.startsWith('InAppPurchase2API.')).toList();

  void install() {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const codec = StandardMessageCodec();

    void handle(String api, String method, Object? result,
        {bool registered = true}) {
      messenger.setMockMessageHandler('$_pigeon.$api.$method',
          (ByteData? _) async {
        calls.add('$api.$method');
        return registered ? codec.encodeMessage(<Object?>[result]) : null;
      });
    }

    // StoreKit 1 API (always registered natively).
    handle('InAppPurchaseAPI', 'canMakePayments', true);
    handle('InAppPurchaseAPI', 'supportsStoreKit2', hasStoreKit2);
    handle('InAppPurchaseAPI', 'startObservingPaymentQueue', null);
    handle('InAppPurchaseAPI', 'stopObservingPaymentQueue', null);
    handle('InAppPurchaseAPI', 'registerPaymentQueueDelegate', null);
    handle('InAppPurchaseAPI', 'removePaymentQueueDelegate', null);

    // StoreKit 2 API: registered only on macOS 12+ / iOS 15+.
    for (final method in [
      'canMakePayments',
      'startListeningToTransactions',
      'stopListeningToTransactions',
      'restorePurchases',
    ]) {
      handle('InAppPurchase2API', method,
          method == 'canMakePayments' ? true : null,
          registered: hasStoreKit2);
    }
  }
}
