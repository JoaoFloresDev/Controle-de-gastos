import 'dart:async';

// The app reaches the store only through InAppPurchase.instance, which reads
// InAppPurchasePlatform.instance on every call; the platform interface is a
// transitive dependency of in_app_purchase.
// ignore: depend_on_referenced_packages
import 'package:in_app_purchase_platform_interface/in_app_purchase_platform_interface.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

// MARK: - FakeStorePlatform

/// In-memory store used by the paywall repro tests.
///
/// [products] is what the store answers to queryProductDetails; [buyError] is
/// thrown by buyNonConsumable, like the StoreKit 2 plugin does on cancel.
class FakeStorePlatform extends InAppPurchasePlatform {
  FakeStorePlatform({required this.products, this.buyError});

  final List<ProductDetails> products;
  final Object? buyError;
  int buyCalls = 0;

  final StreamController<List<PurchaseDetails>> _purchases =
      StreamController<List<PurchaseDetails>>.broadcast();

  /// Installs this fake as the platform behind InAppPurchase.instance.
  ///
  /// InAppPurchase.instance registers the default platform on first access,
  /// so it is touched first and then replaced.
  void install() {
    InAppPurchase.instance;
    InAppPurchasePlatform.instance = this;
  }

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => _purchases.stream;

  @override
  Future<bool> isAvailable() async => true;

  @override
  Future<ProductDetailsResponse> queryProductDetails(
      Set<String> identifiers) async {
    final found = products.where((p) => identifiers.contains(p.id)).toList();
    final foundIds = found.map((p) => p.id).toSet();
    return ProductDetailsResponse(
      productDetails: found,
      notFoundIDs: identifiers.difference(foundIds).toList(),
    );
  }

  @override
  Future<bool> buyNonConsumable({required PurchaseParam purchaseParam}) async {
    buyCalls++;
    final error = buyError;
    if (error != null) throw error;
    return true;
  }

  @override
  Future<void> restorePurchases({String? applicationUserName}) async {}

  @override
  Future<void> completePurchase(PurchaseDetails purchase) async {}
}

// MARK: - Products

ProductDetails storeProduct(String id, double price) => ProductDetails(
      id: id,
      title: id,
      description: id,
      price: '\$$price',
      rawPrice: price,
      currencyCode: 'USD',
      currencySymbol: '\$',
    );
