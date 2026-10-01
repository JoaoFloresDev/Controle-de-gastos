import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:meus_gastos/designSystem/ImplDS.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:intl/intl.dart';
import 'package:meus_gastos/l10n/app_localizations.dart';
import 'package:meus_gastos/services/AnalyticsService.dart';
class ProModalAndroid extends StatefulWidget {
  final bool isLoading;
  final VoidCallback onSubscriptionPurchased;

  /// Where the paywall was opened from: `onboarding`, `settings` or `gate_<feature>`.
  final String source;

  const ProModalAndroid({
    super.key,
    required this.isLoading,
    required this.onSubscriptionPurchased,
    required this.source,
  });

  @override
  _ProModalAndroidState createState() => _ProModalAndroidState();
}

class _ProModalAndroidState extends State<ProModalAndroid> {
  String formatPrice(double price, String currencySymbol) {
    final format = NumberFormat.currency(
      locale: currencySymbol == 'R\$' ? 'pt_BR' : Intl.defaultLocale,
      symbol: currencySymbol,
    );
    return format.format(price);
  }

  late final List<ProductDetails> _products = <ProductDetails>[];

  final InAppPurchase _inAppPurchase = InAppPurchase.instance;

  final List<String> _storeProductIds = [
    "id_remove_ads_month",
    "id_remove_ads_year",
  ];
  Set<String> loadingPurchases = {};

  late bool isYearlyPro;
  late bool isMonthlyPro;
  bool isLoadingPrice = true;

  /// The restore on open is automatic; only a tap on "Restore" is a user restore.
  bool _restoreRequested = false;
  final Set<String> _restoredLogged = {};

  final String YearlyProKey = "yearly.pro";
  final String monthlyProKey = 'monthly.pro';

  @override
  void initState() {
    super.initState();
    AnalyticsService().logScreen('paywall');
    AnalyticsService().paywallShown(source: widget.source, placement: 'pro_modal_android');
    updateProStatus();

    _inAppPurchase.purchaseStream.listen((list) {
      listenPurchases(list);
    });
    getProducts();
    _restorePurchases();
    updateProStatus();
  }

  Future<void> updateProStatus() async {
    final prefs = await SharedPreferences.getInstance();
      isYearlyPro = prefs.getBool('yearly.pro') ?? false;
      isMonthlyPro = prefs.getBool('monthly.pro') ?? false;
    widget.onSubscriptionPurchased();
  }

  void getProducts() async {
    final bool available = await _inAppPurchase.isAvailable();
    if (available) {
      final ProductDetailsResponse response =
          await _inAppPurchase.queryProductDetails(_storeProductIds.toSet());
      if (response.error == null) {
        setState(() {
          _products.addAll(response.productDetails);
          isLoadingPrice = false;
        });
      }
    }
  }

  // Future<void> listenPurchases(List<PurchaseDetails> list) async {
  //   for (final purchase in list) {
  //     if ((purchase.status == PurchaseStatus.restored) ||
  //         (purchase.status == PurchaseStatus.purchased)) {
  //       if (iApEngine
  //           .getProductIdsOnly(storeProductIds)
  //           .contains(purchase.productID)) {
  //         final InAppPurchaseAndroidPlatformAddition androidAddition = iApEngine
  //             .inAppPurchase
  //             .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>();
  //       }
  //       if (purchase.pendingCompletePurchase) {
  //         await iApEngine.inAppPurchase.completePurchase(purchase);
  //       }

  //       // restore purchase of the usuary
  //     }
  //   }
  // }
  Future<void> listenPurchases(List<PurchaseDetails> list) async {
    for (final purchase in list) {
      if ((purchase.status == PurchaseStatus.restored) ||
          (purchase.status == PurchaseStatus.purchased)) {
        if (purchase.status == PurchaseStatus.purchased) {
          AnalyticsService().purchaseCompleted(purchase.productID,
              period: _periodOf(purchase.productID), source: widget.source);
        } else if (_restoreRequested && _restoredLogged.add(purchase.productID)) {
          AnalyticsService().purchaseRestored(purchase.productID);
        }
        // Identificar produto comprado
        if (_storeProductIds[0] == purchase.productID) {
          await restore_purchases(purchase); // Atualizar estado
          widget.onSubscriptionPurchased(); // Ação pós-compra
        } else if (_storeProductIds[1] == purchase.productID) {
          await restore_purchases(purchase); // Atualizar estado
          widget.onSubscriptionPurchased(); // Ação pós-compra
        }

        // Completar a compra se pendente
        if (purchase.pendingCompletePurchase) {
          await InAppPurchase.instance.completePurchase(purchase);
        }
      }
    }
  }

  Future<void> restore_purchases(PurchaseDetails purchaseDetails) async {
    final prefs = await SharedPreferences.getInstance();
    if (_storeProductIds[0] == purchaseDetails.productID) {
      await prefs.setBool(monthlyProKey, true);
      
        isMonthlyPro = true;
      
    } else if (_storeProductIds[1] == purchaseDetails.productID) {
      await prefs.setBool(YearlyProKey, true);
      
      isYearlyPro = true;
      
    }
    // Atualizar UI após restauração
    updateProStatus();
  }

  Future<void> _restorePurchases() async {
    await InAppPurchase.instance.restorePurchases();
  }

@override
Widget build(BuildContext context) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    decoration: const BoxDecoration(
      color: AppColors.modalBackground,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.cardShadow,
          blurRadius: 10,
          offset: Offset(0, 5),
        ),
      ],
    ),
    child: SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 20),
      child: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 40), // espaço pro botão de fechar
              const Icon(
                Icons.star_rounded,
                color: Colors.amber,
                size: 80,
              ),
              Text(
                AppLocalizations.of(context)!.premiumVersion,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.label,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                AppLocalizations.of(context)!.enjoyExclusiveFeatures,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.labelSecondary,
                ),
              ),
              const SizedBox(height: 30),
              _buildFeatureRow(
                icon: Icons.file_present_rounded,
                label: AppLocalizations.of(context)!.exportToExcelOrPdf,
              ),
              const SizedBox(height: 30),
              Column(
                children: [
                  _buildSubscriptionButton(
                    label: AppLocalizations.of(context)!.monthlySubscription,
                    price: _products.isNotEmpty
                        ? formatPrice(
                            _products[0].rawPrice,
                            _products[0].currencySymbol,
                          )
                        : AppLocalizations.of(context)!.loading,
                    onPressed: () {
                      if (_products.isNotEmpty) {
                        _buySubscription(_products[0].id);
                      }
                    },
                    productId: _products.isNotEmpty ? _products[0].id : '',
                  ),
                  const SizedBox(height: 22),
                  _buildSubscriptionButton(
                    label: AppLocalizations.of(context)!.yearlySubscription,
                    price: _products.length > 1
                        ? formatPrice(
                            _products[1].rawPrice,
                            _products[1].currencySymbol,
                          )
                        : AppLocalizations.of(context)!.loading,
                    onPressed: () {
                      if (_products.length > 1) {
                        _buySubscription(_products[1].id);
                      }
                    },
                    productId: _products.length > 1 ? _products[1].id : '',
                  ),
                  const SizedBox(height: 15),
                  TextButton(
                    onPressed: () {
                      _restoreRequested = true;
                      _restorePurchases();
                    },
                    child: Text(
                      AppLocalizations.of(context)!.restorePurchases,
                      style: const TextStyle(
                        color: AppColors.label,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
      
          /// BOTÃO FECHAR
          Positioned(
            top: 0,
            left: 0,
            child: IconButton(
              icon: const Icon(
                CupertinoIcons.clear,
                color: AppColors.label,
                size: 28,
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
      
          /// BOTÃO AJUDA
          Positioned(
            top: 0,
            right: 0,
            child: IconButton(
              icon: const Icon(
                CupertinoIcons.question_circle,
                color: AppColors.label,
                size: 28,
              ),
              onPressed: () {
                // _showMenuOptions(context);
              },
            ),
          ),
        ],
      ),
    ),
  );
}

  String _periodOf(String productId) {
    if (productId == _storeProductIds[0]) return 'monthly';
    if (productId == _storeProductIds[1]) return 'yearly';
    return 'unknown';
  }

  Future<void> _buySubscription(String productId) async {
    AnalyticsService().purchaseStarted(productId,
        period: _periodOf(productId), source: widget.source);
    setState(() {
      loadingPurchases.add(productId);
    });

    final bool available = await InAppPurchase.instance.isAvailable();
    if (!available) {
      setState(() {
        loadingPurchases.remove(productId);
      });
      return;
    }

    final ProductDetailsResponse response =
        await InAppPurchase.instance.queryProductDetails({productId});
    if (response.error == null && response.productDetails.isNotEmpty) {
      final productDetails = response.productDetails.first;
      final purchaseParam = PurchaseParam(productDetails: productDetails);
      InAppPurchase.instance.buyNonConsumable(purchaseParam: purchaseParam);
    } else {}
    setState(() {
      loadingPurchases.remove(productId);
    });
  }

  Widget _buildSubscriptionButton({
    required String label,
    required String price,
    required VoidCallback onPressed,
    required String productId,
  }) {
    bool isPurchased = (productId == _storeProductIds[1] && isYearlyPro) ||
        (productId == _storeProductIds[0] && isMonthlyPro);

    bool isLoading = isLoadingPrice || loadingPurchases.contains(productId);

    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: isPurchased ? voidFunc : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isPurchased
              ? const Color.fromARGB(255, 5, 162, 0)
              : AppColors.button,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                isPurchased ? "$label ✓✓" : "$label - $price",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }

  void voidFunc() {}

  Widget _buildFeatureRow({required IconData icon, required String label}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(width: 8),
          Icon(
            icon,
            color: AppColors.button,
            size: 30,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.label,
            ),
          ),
        ],
      ),
    );
  }
}
