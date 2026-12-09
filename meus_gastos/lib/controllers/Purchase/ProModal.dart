import 'dart:async';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:meus_gastos/designSystem/ImplDS.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:intl/intl.dart';
import 'package:meus_gastos/l10n/app_localizations.dart';
import 'package:meus_gastos/services/AnalyticsService.dart';
import 'package:meus_gastos/controllers/Purchase/PurchaseEntitlement.dart';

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
  late String selectedPlanId = yearlyProId;

  Set<String> purchasedProductIds = {};
  Set<String> loadingPurchases = {};

  /// Products whose purchase the user started on this screen; only these
  /// may log `purchase_success` (renewals and replayed transactions may not).
  final Set<String> _purchasesStartedHere = {};

  late InAppPurchase _inAppPurchase;
  StreamSubscription<List<PurchaseDetails>>? _purchaseSubscription;

  @override
  void initState() {
    super.initState();
    AnalyticsService().paywallViewed('pro_modal');
    _inAppPurchase = InAppPurchase.instance;
    _purchaseSubscription = _inAppPurchase.purchaseStream.listen(
      _listenToPurchaseUpdated,
      onError: (error) {
        // Trate erros aqui, se necessário
      },
    );

    _fetchProductDetails();
    PurchaseEntitlement.finishUnfinishedTransactions();
    _restorePurchases();
    updateProStatus();
  }

  @override
  void dispose() {
    _purchaseSubscription?.cancel();
    super.dispose();
  }

  Future<void> updateProStatus() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      isYearlyPro = prefs.getBool('yearly.pro') ?? false;
      isMonthlyPro = prefs.getBool('monthly.pro') ?? false;
    });
  }

  // Grants only: a stored Pro flag is never set back to false here, so users
  // who already have Pro keep it. Expired or refunded transactions do not
  // unlock, and every transaction that needs it is finished.
  void _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
    bool isPurchaseUpdated = false;
    bool restoredAny = false;

    for (var purchaseDetails in purchaseDetailsList) {
      final productId = purchaseDetails.productID;
      if (PurchaseEntitlement.grantsAccess(purchaseDetails)) {
        if (purchaseDetails.status == PurchaseStatus.purchased) {
          if (_purchasesStartedHere.remove(productId)) {
            AnalyticsService().purchaseCompleted(productId);
          }
        } else {
          restoredAny = true;
        }
        _deliverProduct(purchaseDetails);
        isPurchaseUpdated = true;
        if (productId == yearlyProId) {
          saveIsPremiumyearly();
        }
        if (productId == monthlyProId) {
          saveIsPremiummonthly();
        }
      } else if (purchaseDetails.status == PurchaseStatus.error) {
        if (_purchasesStartedHere.remove(productId)) {
          AnalyticsService().purchaseFailed(productId);
        }
      } else if (purchaseDetails.status == PurchaseStatus.canceled) {
        _purchasesStartedHere.remove(productId);
      }
      _completeIfPending(purchaseDetails);
    }

    if (restoredAny) {
      AnalyticsService().purchaseRestored();
    }
    if (isPurchaseUpdated) {
      widget.onSubscriptionPurchased();
    }
    if (!mounted) return;
    setState(() {
      loadingPurchases.clear();
    });
  }

  /// Finishes the transaction even when it does not unlock (expired, refunded):
  /// an unfinished one is replayed on every launch and blocks a new purchase.
  void _completeIfPending(PurchaseDetails purchaseDetails) {
    if (!purchaseDetails.pendingCompletePurchase) return;
    if (purchaseDetails.purchaseID == null) return;
    InAppPurchase.instance
        .completePurchase(purchaseDetails)
        .catchError((Object _) {});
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

  // The paywall can be closed while the store is still answering (crash in
  // 45.3.1: setState after dispose), so every await re-checks `mounted`.
  Future<void> _fetchProductDetails() async {
    setState(() {
      isLoadingPrice = true;
    });

    final bool available = await InAppPurchase.instance.isAvailable();
    if (!mounted) return;
    if (!available) {
      setState(() {
        isLoadingPrice = false;
      });
      return;
    }

    final ProductDetailsResponse response = await InAppPurchase.instance
        .queryProductDetails({yearlyProId, monthlyProId});
    if (!mounted) return;
    if (response.error != null || response.productDetails.isEmpty) {
      setState(() {
        isLoadingPrice = false;
      });
      return;
    }

    setState(() {
      yearlyProductDetails = response.productDetails
          .where((product) => product.id == yearlyProId)
          .firstOrNull;
      monthlyProductDetails = response.productDetails
          .where((product) => product.id == monthlyProId)
          .firstOrNull;
      isLoadingPrice = false;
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
    _purchasesStartedHere.add(productId);
    setState(() {
      loadingPurchases.add(productId);
    });

    final bool available = await InAppPurchase.instance.isAvailable();
    if (!available) {
      _purchasesStartedHere.remove(productId);
      _stopLoading(productId);
      return;
    }

    final ProductDetailsResponse response =
        await InAppPurchase.instance.queryProductDetails({productId});
    if (response.error == null && response.productDetails.isNotEmpty) {
      final productDetails = response.productDetails.first;
      final purchaseParam = PurchaseParam(productDetails: productDetails);
      // With StoreKit 2 a cancelled or failed purchase is thrown here instead of
      // reaching purchaseStream. Unawaited, it became an uncaught error that
      // Crashlytics recorded as fatal (45.3.1: PlatformException StoreKitError).
      try {
        await _buy(purchaseParam);
      } on PlatformException catch (e) {
        if (e.code == 'storekit_duplicate_product_object') {
          // A transaction left unfinished by an older build blocks the
          // purchase: finish it and try once more.
          await PurchaseEntitlement.finishUnfinishedTransactions();
          try {
            await _buy(purchaseParam);
            return;
          } catch (_) {
            // Falls through to the failure handling below.
          }
        }
        if (e.code != 'storekit2_purchase_cancelled' &&
            e.code != 'storekit2_purchase_pending') {
          AnalyticsService().purchaseFailed(productId);
        }
        _purchasesStartedHere.remove(productId);
        _stopLoading(productId);
      } catch (_) {
        AnalyticsService().purchaseFailed(productId);
        _purchasesStartedHere.remove(productId);
        _stopLoading(productId);
      }
    } else {
      _purchasesStartedHere.remove(productId);
      _stopLoading(productId);
    }
  }

  Future<void> _buy(PurchaseParam purchaseParam) =>
      InAppPurchase.instance.buyNonConsumable(purchaseParam: purchaseParam);

  void _stopLoading(String productId) {
    if (!mounted) return;
    setState(() {
      loadingPurchases.remove(productId);
    });
  }

  Future<void> _restorePurchases() async {
    try {
      await InAppPurchase.instance.restorePurchases();
    } catch (_) {
      // A failed silent restore on open must not surface as a crash.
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
                  // Small, discreet glyphs; the 44 pt tap target stays.
                  IconButton(
                    key: const Key('paywall_close'),
                    constraints:
                        const BoxConstraints(minWidth: 44, minHeight: 44),
                    icon: Icon(
                      CupertinoIcons.xmark,
                      color: AppColors.label.withOpacity(0.4),
                      size: 18,
                    ),
                    onPressed: widget.onClose ?? () => Navigator.of(context).pop(),
                  ),
                  IconButton(
                    constraints:
                        const BoxConstraints(minWidth: 44, minHeight: 44),
                    icon: Icon(
                      Icons.info_outline_rounded,
                      color: AppColors.label.withOpacity(0.4),
                      size: 20,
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
                          // Never "no ads" as a benefit (lab rule; the app
                          // has no ads).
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
                            icon: Icons.sync_rounded,
                            title: l.backupSyncDesc,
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
                  _buildPlanCard(
                    productId: yearlyProId,
                    label: l.planYearly,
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
                          _isPro ? l.subscribed : l.subscribe,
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
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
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
              // No free-trial line and no "best value" tag (lab paywall standard).
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.label,
                  letterSpacing: -0.3,
                ),
              ),
            ),
            if (price == null)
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
