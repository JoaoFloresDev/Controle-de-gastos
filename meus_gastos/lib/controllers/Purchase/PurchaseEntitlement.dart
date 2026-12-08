import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_2_wrappers.dart';

/// Decides whether a transaction from `purchaseStream` unlocks Pro.
///
/// It only ever grants: an already stored Pro flag is never revoked here
/// (grandfathered users stay Pro, nothing downgrades on error or offline).
class PurchaseEntitlement {
  PurchaseEntitlement._();

  // MARK: - Entitlement

  /// - `purchased` (a purchase made now, a renewal, or an unfinished
  ///   transaction replayed by `Transaction.updates`): unlocks only when it is
  ///   not revoked and its subscription period has not ended.
  /// - `restored`: StoreKit 2 restore emits only `Transaction.currentEntitlements`
  ///   (active or in billing grace period, never expired or refunded), so it
  ///   unlocks unless it carries a revocation.
  static bool grantsAccess(PurchaseDetails details, {DateTime? now}) {
    final status = details.status;
    if (status != PurchaseStatus.purchased &&
        status != PurchaseStatus.restored) {
      return false;
    }
    final payload = _payload(details);
    if (payload['revocationDate'] != null) return false;
    if (status == PurchaseStatus.restored) return true;

    final expiration = expirationOf(details, payload: payload);
    if (expiration == null) return true;
    return expiration.isAfter(now ?? DateTime.now());
  }

  /// Expiration of a subscription transaction, or null for a one-off purchase
  /// or when the store did not send it.
  static DateTime? expirationOf(PurchaseDetails details,
      {Map<String, dynamic>? payload}) {
    if (details is SK2PurchaseDetails) {
      final fromPlugin = _millis(details.expirationDate);
      if (fromPlugin != null) return fromPlugin;
    }
    return _millis((payload ?? _payload(details))['expiresDate']);
  }

  // MARK: - Finishing transactions

  /// Finishes every unfinished StoreKit 2 transaction. Builds up to 45.3.3
  /// (plugin 0.4.3) left purchases unfinished; StoreKit replays them as new
  /// purchases and plugin >= 0.4.10 refuses to buy the same product again
  /// while one is pending. Finishing never changes what the user is entitled
  /// to: active subscriptions come back through the silent restore.
  static Future<void> finishUnfinishedTransactions() async {
    if (kIsWeb) return;
    if (defaultTargetPlatform != TargetPlatform.iOS &&
        defaultTargetPlatform != TargetPlatform.macOS) {
      return;
    }
    if (!InAppPurchaseStoreKitPlatform.isStoreKit2Enabled) return;
    try {
      final unfinished = await SK2Transaction.unfinishedTransactions();
      for (final transaction in unfinished) {
        final id = int.tryParse(transaction.id);
        // 0 is valid: StoreKit testing numbers transactions from 0.
        if (id == null || id < 0) continue;
        try {
          // The plugin never answers when it cannot find the id, so bound
          // the wait: a stuck finish must not block the purchase button.
          await SK2Transaction.finish(id).timeout(const Duration(seconds: 5));
        } catch (_) {
          // One transaction that fails to finish must not block the others.
        }
      }
    } catch (_) {
      // The store being unreachable must never surface as a crash.
    }
  }

  // MARK: - Helpers

  /// The StoreKit 2 transaction JSON (`Transaction.jsonRepresentation`).
  static Map<String, dynamic> _payload(PurchaseDetails details) {
    try {
      final decoded =
          jsonDecode(details.verificationData.localVerificationData);
      if (decoded is Map<String, dynamic>) return decoded;
    } catch (_) {
      // StoreKit 1 sends a receipt, not JSON.
    }
    return const {};
  }

  static DateTime? _millis(Object? value) {
    final millis = switch (value) {
      num n => n.toInt(),
      String s => int.tryParse(s) ?? double.tryParse(s)?.toInt(),
      _ => null,
    };
    if (millis == null || millis <= 0) return null;
    return DateTime.fromMillisecondsSinceEpoch(millis);
  }
}
