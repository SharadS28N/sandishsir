import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/models/cart_item.dart';
import '../data/models/product.dart';
import '../data/models/promo_code.dart';
import '../data/repositories/cart_repository.dart';

class CartViewModel extends ChangeNotifier {
  CartViewModel(this._repo);

  final CartRepository _repo;
  StreamSubscription<List<CartItem>>? _sub;
  String? _uid;

  List<CartItem> _items = [];
  PromoCode? _appliedPromo;
  String? _promoError;

  List<CartItem> get items => _items;
  PromoCode? get appliedPromo => _appliedPromo;
  String? get promoError => _promoError;

  int get totalCount => _items.fold(0, (sum, i) => sum + i.quantity);

  double get subtotal => _items.fold(0.0, (sum, i) => sum + i.lineTotal);

  double get mrpTotal =>
      _items.fold(0.0, (sum, i) => sum + (i.mrp * i.quantity));

  double get promoDiscount =>
      _appliedPromo == null ? 0.0 : _appliedPromo!.computeDiscount(subtotal);

  double get shippingFee => subtotal == 0 || subtotal >= 5000 ? 0.0 : 150.0;

  double get grandTotal =>
      (subtotal - promoDiscount + shippingFee).clamp(0.0, double.infinity);

  void bindUser(String? uid) {
    if (_uid == uid) return;
    _uid = uid;
    _sub?.cancel();
    if (uid == null) {
      _items = [];
      _appliedPromo = null;
      notifyListeners();
      return;
    }
    _sub = _repo.watchCart(uid).listen((data) {
      _items = data;
      notifyListeners();
    });
  }

  Future<void> addToBag(
    Product product, {
    required String size,
    required String color,
    int quantity = 1,
  }) async {
    final uid = _uid;
    if (uid == null) return;
    final id = '${product.id}_${size}_$color'.replaceAll(
      RegExp(r'[^a-zA-Z0-9_]'),
      '_',
    );
    await _repo.addOrIncrement(
      uid,
      CartItem(
        id: id,
        productId: product.id,
        title: product.title,
        brand: product.brand,
        imageUrl: product.imageUrl,
        unitPrice: product.price,
        mrp: product.mrp,
        selectedSize: size,
        selectedColor: color,
        quantity: quantity,
      ),
    );
  }

  Future<void> updateQuantity(String itemId, int quantity) async {
    final uid = _uid;
    if (uid == null) return;
    await _repo.updateQuantity(uid, itemId, quantity);
  }

  Future<void> removeItem(String itemId) async {
    final uid = _uid;
    if (uid == null) return;
    await _repo.removeItem(uid, itemId);
  }

  Future<void> clear() async {
    final uid = _uid;
    if (uid == null) return;
    _appliedPromo = null;
    await _repo.clearCart(uid);
  }

  bool applyPromoCode(String rawCode) {
    final code = rawCode.trim().toUpperCase();
    _promoError = null;
    if (code.isEmpty) {
      _appliedPromo = null;
      notifyListeners();
      return false;
    }
    final match = PromoCode.sandboxPromos.where((p) => p.code == code);
    if (match.isEmpty) {
      _promoError = 'Invalid code. Try HIMALAYA20, NEPAL50, or DASHAIN15.';
      notifyListeners();
      return false;
    }
    final promo = match.first;
    if (subtotal < promo.minSpend) {
      _promoError =
          'Minimum spend of Rs. ${promo.minSpend.toInt()} required for ${promo.code}.';
      notifyListeners();
      return false;
    }
    _appliedPromo = promo;
    notifyListeners();
    return true;
  }

  void removePromo() {
    _appliedPromo = null;
    _promoError = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
