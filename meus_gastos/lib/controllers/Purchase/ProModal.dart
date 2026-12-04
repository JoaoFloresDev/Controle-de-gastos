import 'dart:async';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:meus_gastos/designSystem/ImplDS.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:intl/intl.dart';
import 'package:meus_gastos/l10n/app_localizations.dart';
import 'package:meus_gastos/services/AnalyticsService.dart';

class ProModal extends StatefulWidget {
  final bool isLoading;
  final VoidCallback onSubscriptionPurchased;

  /// Called when the user dismisses the paywall. Defaults to popping the route.
  final VoidCallback? onClose;

  const ProModal({
    super.key,
    required this.isLoading,
    required this.onSubscriptionPurchased,
    this.onClose,
  });

  @override
  _ProModalState createState() => _ProModalState();
}

class _ProModalState extends State<ProModal> {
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

  @override
  void initState() {
    super.initState();
    AnalyticsService().paywallViewed('pro_modal');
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

    _fetchProductDetails();
    _restorePurchases();
    updateProStatus();
  }

  @override
  void dispose() {
    final subscription = _purchaseSubscription;
    _guardStore('purchase_stream_cancel', () => subscription?.cancel());
    super.dispose();
  }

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

  Future<void> updateProStatus() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      isYearlyPro = prefs.getBool('yearly.pro') ?? false;
      isMonthlyPro = prefs.getBool('monthly.pro') ?? false;
    });
  }

  void _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
    bool isPurchaseUpdated = false;

    for (var purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.purchased ||
          purchaseDetails.status == PurchaseStatus.restored) {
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
        AnalyticsService().purchaseFailed(purchaseDetails.productID);
      }
      if (purchaseDetails.pendingCompletePurchase) {
        unawaited(InAppPurchase.instance
            .completePurchase(purchaseDetails)
            .catchError((Object error, StackTrace stack) =>
                _reportStoreError(error, stack, 'complete_purchase')));
      }
    }

    if (isPurchaseUpdated) {
      widget.onSubscriptionPurchased();
    }
    if (!mounted) return;
    setState(() {
      loadingPurchases.clear();
    });
  }

  Future<void> saveIsPremiummonthly() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('monthly.pro', true);
    if (!mounted) return;
    setState(() {
      isMonthlyPro = true;
    });
  }

  Future<void> saveIsPremiumyearly() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('yearly.pro', true);
    if (!mounted) return;
    setState(() {
      isYearlyPro = true;
    });
  }

  void _deliverProduct(PurchaseDetails purchase) {
    if (!mounted) return;
    setState(() {
      purchasedProductIds.add(purchase.productID);
    });
  }

  Future<void> _fetchProductDetails() async {
    setState(() {
      isLoadingPrice = true;
      plansLoadFailed = false;
    });

    ProductDetails? yearly;
    ProductDetails? monthly;
    try {
      final bool available = await InAppPurchase.instance.isAvailable();
      if (available) {
        final ProductDetailsResponse response = await InAppPurchase.instance
            .queryProductDetails({yearlyProId, monthlyProId});
        if (response.error == null) {
          // Safe lookup: the store may return only one of the two plans
          // (Crashlytics c20c4994 — firstWhere threw "No element").
          yearly = _productById(response.productDetails, yearlyProId);
          monthly = _productById(response.productDetails, monthlyProId);
        }
      }
    } catch (error, stack) {
      _reportStoreError(error, stack, 'query_products');
    }

    if (!mounted) return;
    setState(() {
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

  Future<void> _buySubscription(String productId) async {
    AnalyticsService().purchaseStarted(productId);
    setState(() {
      loadingPurchases.add(productId);
    });

    try {
      final bool available = await InAppPurchase.instance.isAvailable();
      if (!available) {
        _endPurchaseAttempt(productId, loadFailed: true);
        return;
      }

      final ProductDetailsResponse response =
          await InAppPurchase.instance.queryProductDetails({productId});
      final productDetails =
          _productById(response.productDetails, productId);
      if (response.error != null || productDetails == null) {
        _endPurchaseAttempt(productId, loadFailed: true);
        return;
      }

      final purchaseParam = PurchaseParam(productDetails: productDetails);
      // Awaited so a StoreKit 2 error (cancel included) is caught here
      // instead of escaping as an uncaught fatal (Crashlytics e445dc0a).
      // Success is delivered through purchaseStream.
      await InAppPurchase.instance.buyNonConsumable(purchaseParam: purchaseParam);
    } catch (error, stack) {
      if (_isUserCancellation(error)) {
        // User closed the App Store sheet: not an error, just stop loading.
        _endPurchaseAttempt(productId);
        return;
      }
      AnalyticsService().purchaseFailed(productId);
      _reportStoreError(error, stack, 'buy');
      _endPurchaseAttempt(productId);
    }
  }

  void _endPurchaseAttempt(String productId, {bool loadFailed = false}) {
    if (!mounted) return;
    setState(() {
      loadingPurchases.remove(productId);
      if (loadFailed &&
          yearlyProductDetails == null &&
          monthlyProductDetails == null) {
        plansLoadFailed = true;
      }
    });
  }

  Future<void> _restorePurchases() async {
    try {
      await InAppPurchase.instance.restorePurchases();
    } catch (error, stack) {
      _reportStoreError(error, stack, 'restore');
    }
  }

  bool get _isPro => isYearlyPro || isMonthlyPro;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final viewPadding = MediaQueryData.fromView(View.of(context)).viewPadding;

    return Scaffold(
      backgroundColor: AppColors.background1,
      body: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                left: 8,
                right: 8,
                top: viewPadding.top + 8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(
                      CupertinoIcons.xmark,
                      color: AppColors.label,
                      size: 26,
                    ),
                    onPressed: widget.onClose ?? () => Navigator.of(context).pop(),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.info_outline_rounded,
                      color: AppColors.label,
                      size: 26,
                    ),
                    onPressed: () => _showMenuOptions(context),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Image.asset(
                      'assets/onboarding/hero_pro.png',
                      height: 130,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.star_rounded,
                        color: AppColors.button,
                        size: 72,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l.unlockPremium,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.label,
                        letterSpacing: -0.8,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l.proDescription,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColors.label.withOpacity(0.7),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.card.withOpacity(0.35),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          _buildFeatureRow(
                            icon: Icons.file_download_outlined,
                            title: l.exportToExcelOrPdf,
                          ),
                          const SizedBox(height: 14),
                          _buildFeatureRow(
                            icon: Icons.cloud_sync_outlined,
                            title: l.cloudBackup,
                          ),
                          const SizedBox(height: 14),
                          _buildFeatureRow(
                            icon: Icons.block_rounded,
                            title: l.adFreeFeature,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  if (plansLoadFailed) ...[
                    _buildPlansLoadError(l),
                    const SizedBox(height: 12),
                  ],
                  _buildPlanCard(
                    productId: yearlyProId,
                    label: l.planYearly,
                    badge: l.bestValue,
                    price: yearlyProductDetails != null
                        ? formatPrice(yearlyProductDetails!.rawPrice,
                            yearlyProductDetails!.currencySymbol)
                        : null,
                    priceDetail: yearlyProductDetails != null
                        ? '${formatPrice(yearlyProductDetails!.rawPrice / 12, yearlyProductDetails!.currencySymbol)}${l.perMonthShort}'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  _buildPlanCard(
                    productId: monthlyProId,
                    label: l.planMonthly,
                    price: monthlyProductDetails != null
                        ? formatPrice(monthlyProductDetails!.rawPrice,
                            monthlyProductDetails!.currencySymbol)
                        : null,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _isPro || loadingPurchases.isNotEmpty
                      ? null
                      : () => _buySubscription(selectedPlanId),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.button,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: _isPro
                        ? CupertinoColors.activeGreen
                        : AppColors.button.withOpacity(0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: loadingPurchases.isNotEmpty
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : Text(
                          _isPro ? l.subscribed : l.startFreeTrial,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: viewPadding.bottom + 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildFooterLink(l.restorePurchases, _restorePurchases),
                  _footerDot(),
                  _buildFooterLink(
                    l.privacyPolicy,
                    () => _launchURL(
                        'https://drive.google.com/file/d/147xkp4cekrxhrBYZnzV-J4PzCSqkix7t/view?usp=sharing'),
                  ),
                  _footerDot(),
                  _buildFooterLink(
                    l.termsOfUse,
                    () => _launchURL(
                        'https://www.apple.com/legal/internet-services/itunes/dev/stdeula/'),
                  ),
                ],
              ),
            ),
          ],
      ),
    );
  }

  Widget _buildPlansLoadError(AppLocalizations l) {
    return GestureDetector(
      onTap: _fetchProductDetails,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            CupertinoIcons.exclamationmark_circle,
            color: AppColors.label.withOpacity(0.7),
            size: 16,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              l.plansLoadError,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.label.withOpacity(0.7),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            l.tryAgain,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.button,
            ),
          ),
        ],
      ),
    );
  }

  Widget _footerDot() {
    return Text(
      ' · ',
      style: TextStyle(
        color: AppColors.label.withOpacity(0.4),
        fontSize: 12,
      ),
    );
  }

  Widget _buildFooterLink(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.label.withOpacity(0.6),
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  void _showMenuOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.of(context).pop();
                _launchURL(
                    'https://www.apple.com/legal/internet-services/itunes/dev/stdeula/');
              },
              child: Text(AppLocalizations.of(context)!.termsOfUse),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.of(context).pop();
                _launchURL(
                    'https://drive.google.com/file/d/147xkp4cekrxhrBYZnzV-J4PzCSqkix7t/view?usp=sharing');
              },
              child: Text(AppLocalizations.of(context)!.privacyPolicy),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
        );
      },
    );
  }

  void _launchURL(String url) async {
    // A throw here was uncaught (fatal); failing to open a link is not a crash.
    try {
      if (await canLaunch(url)) {
        await launch(url);
      }
    } catch (_) {}
  }

  Widget _buildFeatureRow({
    required IconData icon,
    required String title,
  }) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.button.withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: AppColors.button,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.label,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPlanCard({
    required String productId,
    required String label,
    String? price,
    String? priceDetail,
    String? badge,
  }) {
    final bool isSelected = selectedPlanId == productId;

    return GestureDetector(
      onTap: () => setState(() => selectedPlanId = productId),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.button.withOpacity(0.12)
              : AppColors.card.withOpacity(0.3),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? AppColors.button
                : AppColors.label.withOpacity(0.12),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked,
              color: isSelected
                  ? AppColors.button
                  : AppColors.label.withOpacity(0.35),
              size: 26,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.label,
                          letterSpacing: -0.3,
                        ),
                      ),
                      if (badge != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1A33C),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            badge,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    AppLocalizations.of(context)!.freeTrial3Days,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.label.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            if (price == null && !isLoadingPrice)
              Text(
                '—',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.label.withOpacity(0.35),
                ),
              )
            else if (price == null)
              const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColors.labelPlaceholder,
                  ),
                ),
              )
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.label,
                      letterSpacing: -0.5,
                    ),
                  ),
                  if (priceDetail != null)
                    Text(
                      priceDetail,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.label.withOpacity(0.6),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
