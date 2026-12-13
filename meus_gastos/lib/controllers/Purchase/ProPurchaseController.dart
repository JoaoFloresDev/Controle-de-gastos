import 'dart:async';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:intl/intl.dart';
import 'package:meus_gastos/controllers/Purchase/PurchaseEntitlement.dart';
import 'package:meus_gastos/services/AnalyticsService.dart';
import 'package:meus_gastos/services/StoreKitBootstrap.dart';
import 'package:shared_preferences/shared_preferences.dart';

// MARK: - ProPurchaseController

/// Store side of the iOS/macOS paywall (ProModal): loads the plans, buys,
/// restores and listens to the purchase stream. ProModal owns one instance,
/// rebuilds on [notifyListeners] and disposes it with the widget.
class ProPurchaseController extends ChangeNotifier {
  ProPurchaseController({required this.onSubscriptionPurchased});

  /// Called when a purchase or restore delivered a Pro plan.
  final VoidCallback onSubscriptionPurchased;

  ProductDetails? yearlyProductDetails;
  ProductDetails? monthlyProductDetails;

  final String yearlyProId = 'yearly.pro';
  final String monthlyProId = 'monthly.pro';

  bool isYearlyPro = false;
  bool isMonthlyPro = false;
  bool isLoadingPrice = true;
  bool plansLoadFailed = false;
  late String selectedPlanId = yearlyProId;

  Set<String> purchasedProductIds = {};
  Set<String> loadingPurchases = {};

  late InAppPurchase _inAppPurchase;
  StreamSubscription<List<PurchaseDetails>>? _purchaseSubscription;
  bool _disposed = false;

  bool get isPro => isYearlyPro || isMonthlyPro;

  // MARK: - Lifecycle

  /// Same sequence the paywall ran in initState.
  void start() {
    if (!isStoreKitSupported) {
      // No StoreKit 2 on this OS (macOS 11): never touch the store, whose
      // every call fails there with a channel error.
      updateProStatus();
      _update(() {
        isLoadingPrice = false;
        plansLoadFailed = true;
      });
      return;
    }
    _inAppPurchase = InAppPurchase.instance;
    // Listening/cancelling makes the StoreKit plugin call the native side
    // without awaiting it; a channel failure there surfaced as an uncaught
    // (fatal) error. The guarded zone turns it into a non-fatal report.
    _guardStore('purchase_stream_listen', () {
      _purchaseSubscription = _inAppPurchase.purchaseStream.listen(
        _listenToPurchaseUpdated,
        onError: (Object error, StackTrace stack) =>
            _reportStoreError(error, stack, 'purchase_stream'),
      );
    });

    fetchProductDetails();
    restorePurchases();
    updateProStatus();
  }

  @override
  void dispose() {
    _disposed = true;
    final subscription = _purchaseSubscription;
    if (subscription != null) {
      _guardStore('purchase_stream_cancel', () => subscription.cancel());
    }
    super.dispose();
  }

  /// Applies [change] and rebuilds the paywall, unless it was closed.
  void _update(VoidCallback change) {
    if (_disposed) return;
    change();
    notifyListeners();
  }

  void selectPlan(String productId) =>
      _update(() => selectedPlanId = productId);

  // MARK: - Store error handling

  /// Runs [body] in a zone that reports async store errors as non-fatal
  /// instead of letting them reach PlatformDispatcher.onError (fatal).
  void _guardStore(String reason, void Function() body) {
    runZonedGuarded(body, (error, stack) {
      _reportStoreError(error, stack, reason);
    });
  }

  static void _reportStoreError(Object error, StackTrace stack, String reason) {
    try {
      unawaited(FirebaseCrashlytics.instance
          .recordError(error, stack, reason: 'iap:$reason', fatal: false)
          .catchError((Object _) {}));
    } catch (_) {
      // Crashlytics unavailable on this platform/build: nothing to report.
    }
  }

  static bool _isUserCancellation(Object error) {
    if (error is! PlatformException) return false;
    final code = error.code.toLowerCase();
    return code.contains('cancel');
  }

  ProductDetails? _productById(List<ProductDetails> products, String id) {
    for (final product in products) {
      if (product.id == id) return product;
    }
    return null;
  }

  // MARK: - Pro status

  Future<void> updateProStatus() async {
    final prefs = await SharedPreferences.getInstance();
    _update(() {
      isYearlyPro = prefs.getBool('yearly.pro') ?? false;
      isMonthlyPro = prefs.getBool('monthly.pro') ?? false;
    });
  }

  /// Grants only: a stored Pro flag is never set back to false here, so users
  /// who already have Pro keep it. Refunded, revoked or expired transactions
  /// do not unlock (PurchaseEntitlement), and every pending one is finished.
  @visibleForTesting
  void handlePurchaseUpdates(List<PurchaseDetails> purchaseDetailsList) =>
      _listenToPurchaseUpdated(purchaseDetailsList);

  void _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
    bool isPurchaseUpdated = false;

    for (var purchaseDetails in purchaseDetailsList) {
      if (PurchaseEntitlement.grantsAccess(purchaseDetails)) {
        if (purchaseDetails.status == PurchaseStatus.purchased) {
          AnalyticsService().purchaseCompleted(purchaseDetails.productID);
        } else {
          AnalyticsService().purchaseRestored();
        }
        _deliverProduct(purchaseDetails);
        isPurchaseUpdated = true;
        if (purchaseDetails.productID == yearlyProId) {
          saveIsPremiumyearly();
        }
        if (purchaseDetails.productID == monthlyProId) {
          saveIsPremiummonthly();
        }
      } else if (purchaseDetails.status == PurchaseStatus.error) {
        AnalyticsService().purchaseFailed(
          purchaseDetails.productID,
          errorCode: purchaseDetails.error?.code ?? 'unknown',
        );
      } else if (purchaseDetails.status == PurchaseStatus.canceled) {
        AnalyticsService().purchaseCancelled(purchaseDetails.productID);
      }
      if (purchaseDetails.pendingCompletePurchase) {
        unawaited(InAppPurchase.instance
            .completePurchase(purchaseDetails)
            .catchError((Object error, StackTrace stack) =>
                _reportStoreError(error, stack, 'complete_purchase')));
      }
    }

    if (isPurchaseUpdated) {
      onSubscriptionPurchased();
    }
    _update(() => loadingPurchases.clear());
  }

  Future<void> saveIsPremiummonthly() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('monthly.pro', true);
    _update(() => isMonthlyPro = true);
  }

  Future<void> saveIsPremiumyearly() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('yearly.pro', true);
    _update(() => isYearlyPro = true);
  }

  void _deliverProduct(PurchaseDetails purchase) {
    _update(() => purchasedProductIds.add(purchase.productID));
  }

  // MARK: - Plans

  Future<void> fetchProductDetails() async {
    if (!isStoreKitSupported) return;
    _update(() {
      isLoadingPrice = true;
      plansLoadFailed = false;
    });

    ProductDetails? yearly;
    ProductDetails? monthly;
    String failure = 'empty_response';
    try {
      final bool available = await InAppPurchase.instance.isAvailable();
      if (available) {
        final ProductDetailsResponse response = await InAppPurchase.instance
            .queryProductDetails({yearlyProId, monthlyProId});
        if (response.error != null) failure = response.error!.code;
        if (response.error == null) {
          // Safe lookup: the store may return only one of the two plans
          // (Crashlytics c20c4994 — firstWhere threw "No element").
          yearly = _productById(response.productDetails, yearlyProId);
          monthly = _productById(response.productDetails, monthlyProId);
        }
      } else {
        failure = 'store_unavailable';
      }
    } catch (error, stack) {
      failure = error is PlatformException ? error.code : 'exception';
      _reportStoreError(error, stack, 'query_products');
    }
    if (yearly == null && monthly == null) {
      AnalyticsService().paywallProductsFailed(failure);
    }

    _update(() {
      yearlyProductDetails = yearly;
      monthlyProductDetails = monthly;
      isLoadingPrice = false;
      plansLoadFailed = yearly == null && monthly == null;
      // Never leave the CTA pointing at a plan the store did not return.
      if (selectedPlanId == yearlyProId && yearly == null && monthly != null) {
        selectedPlanId = monthlyProId;
      } else if (selectedPlanId == monthlyProId &&
          monthly == null &&
          yearly != null) {
        selectedPlanId = yearlyProId;
      }
    });
  }

  String formatPrice(double price, String currencySymbol) {
    final format = NumberFormat.currency(
      locale: currencySymbol == 'R\$' ? 'pt_BR' : Intl.defaultLocale,
      symbol: currencySymbol,
    );
    return format.format(price);
  }

  // MARK: - Purchase

  Future<void> buySubscription(String productId) async {
    if (!isStoreKitSupported) {
      _endPurchaseAttempt(productId, loadFailed: true);
      return;
    }
    AnalyticsService().purchaseStarted(productId);
    _update(() => loadingPurchases.add(productId));

    try {
      final bool available = await InAppPurchase.instance.isAvailable();
      if (!available) {
        _endPurchaseAttempt(productId, loadFailed: true);
        return;
      }

      final ProductDetailsResponse response =
          await InAppPurchase.instance.queryProductDetails({productId});
      final productDetails = _productById(response.productDetails, productId);
      if (response.error != null || productDetails == null) {
        _endPurchaseAttempt(productId, loadFailed: true);
        return;
      }

      final purchaseParam = PurchaseParam(productDetails: productDetails);
      // Awaited so a StoreKit 2 error (cancel included) is caught here
      // instead of escaping as an uncaught fatal (Crashlytics e445dc0a).
      // Success is delivered through purchaseStream.
      await InAppPurchase.instance
          .buyNonConsumable(purchaseParam: purchaseParam);
    } catch (error, stack) {
      if (_isUserCancellation(error)) {
        // User closed the App Store sheet: a cancel, not a failure.
        AnalyticsService().purchaseCancelled(productId);
        _endPurchaseAttempt(productId);
        return;
      }
      AnalyticsService().purchaseFailed(
        productId,
        errorCode: error is PlatformException ? error.code : 'exception',
      );
      _reportStoreError(error, stack, 'buy');
      _endPurchaseAttempt(productId);
    }
  }

  void _endPurchaseAttempt(String productId, {bool loadFailed = false}) {
    _update(() {
      loadingPurchases.remove(productId);
      if (loadFailed &&
          yearlyProductDetails == null &&
          monthlyProductDetails == null) {
        plansLoadFailed = true;
      }
    });
  }

  Future<void> restorePurchases() async {
    if (!isStoreKitSupported) return;
    try {
      await InAppPurchase.instance.restorePurchases();
    } catch (error, stack) {
      _reportStoreError(error, stack, 'restore');
    }
  }
}
