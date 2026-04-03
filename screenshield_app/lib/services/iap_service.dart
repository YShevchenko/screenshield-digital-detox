import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants.dart';

class IapService extends ChangeNotifier {
  final InAppPurchase _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  bool _isPremium = false;
  bool _isAvailable = false;
  List<ProductDetails> _products = [];

  bool get isPremium => _isPremium;
  bool get isAvailable => _isAvailable;
  List<ProductDetails> get products => _products;

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _isPremium = prefs.getBool(AppConstants.keyIsPremium) ?? false;

    _isAvailable = await _iap.isAvailable();
    if (!_isAvailable) return;

    _subscription = _iap.purchaseStream.listen(
      _onPurchaseUpdate,
      onError: (error) {
        debugPrint('IAP error: $error');
      },
    );

    await _loadProducts();
    notifyListeners();
  }

  Future<void> _loadProducts() async {
    const ids = {AppConstants.premiumProductId};
    final response = await _iap.queryProductDetails(ids);
    if (response.error != null) {
      debugPrint('IAP query error: ${response.error}');
      return;
    }
    _products = response.productDetails;
  }

  Future<void> purchasePremium() async {
    if (_products.isEmpty) return;
    final product = _products.firstWhere(
      (p) => p.id == AppConstants.premiumProductId,
      orElse: () => _products.first,
    );
    final purchaseParam = PurchaseParam(productDetails: product);
    await _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }

  Future<void> restorePurchases() async {
    await _iap.restorePurchases();
  }

  void _onPurchaseUpdate(List<PurchaseDetails> purchaseDetailsList) {
    for (final purchase in purchaseDetailsList) {
      if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        _setPremium(true);
      }
      if (purchase.pendingCompletePurchase) {
        _iap.completePurchase(purchase);
      }
    }
  }

  Future<void> _setPremium(bool value) async {
    _isPremium = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyIsPremium, value);
    notifyListeners();
  }

  /// For testing / development only
  Future<void> debugSetPremium(bool value) async {
    await _setPremium(value);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
