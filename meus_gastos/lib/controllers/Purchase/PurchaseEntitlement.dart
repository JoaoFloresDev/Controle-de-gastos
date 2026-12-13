import 'dart:convert';

import 'package:in_app_purchase/in_app_purchase.dart';

// MARK: - PurchaseEntitlement

/// Decides whether a transaction from `purchaseStream` unlocks Pro.
///
/// It only ever grants: a Pro flag already stored on the device is never
/// revoked (grandfathered users stay Pro; nothing downgrades on a store
/// error, an empty answer or offline).
class PurchaseEntitlement {
  PurchaseEntitlement._();

  /// Longest billing grace period Apple offers (28 days). A subscription whose
  /// period ended less than this ago may still be in grace / billing retry.
  static const Duration billingGrace = Duration(days: 28);

  // MARK: - Entitlement

  /// - only `purchased` / `restored` can unlock (pending, error, canceled never);
  /// - a refunded or revoked transaction (`revocationDate`) never unlocks;
  /// - a one-off purchase (no `expiresDate`) unlocks;
  /// - a subscription unlocks while its period is running, or inside the
  ///   billing grace window after it ended; expired beyond it never unlocks.
  ///   in_app_purchase_storekit 0.4.3 reports every StoreKit 2 transaction as
  ///   `restored`, replays included, so the expiration is checked for both.
  static bool grantsAccess(PurchaseDetails details, {DateTime? now}) {
    final status = details.status;
    if (status != PurchaseStatus.purchased &&
        status != PurchaseStatus.restored) {
      return false;
    }
    final payload = _payload(details);
    if (payload['revocationDate'] != null) return false;

    final expiration = _millis(payload['expiresDate']);
    if (expiration == null) return true;
    final reference = now ?? DateTime.now();
    if (expiration.isAfter(reference)) return true;
    return expiration.add(billingGrace).isAfter(reference);
  }

  // MARK: - Helpers

  /// The StoreKit 2 transaction JSON (`Transaction.jsonRepresentation`).
  static Map<String, dynamic> _payload(PurchaseDetails details) {
    try {
      final decoded =
          jsonDecode(details.verificationData.localVerificationData);
      if (decoded is Map<String, dynamic>) return decoded;
    } catch (_) {
      // StoreKit 1 sends a receipt, not JSON: nothing to read.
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
