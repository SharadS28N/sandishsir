import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/repositories/wishlist_repository.dart';

class WishlistViewModel extends ChangeNotifier {
  WishlistViewModel(this._repo);

  final WishlistRepository _repo;
  StreamSubscription<Set<String>>? _sub;
  String? _uid;

  Set<String> _ids = <String>{};

  Set<String> get ids => _ids;
  bool isSaved(String productId) => _ids.contains(productId);

  void bindUser(String? uid) {
    if (_uid == uid) return;
    _uid = uid;
    _sub?.cancel();
    if (uid == null) {
      _ids = <String>{};
      notifyListeners();
      return;
    }
    _sub = _repo.watchWishlistIds(uid).listen((data) {
      _ids = data;
      notifyListeners();
    });
  }

  Future<void> toggle(String productId) async {
    final uid = _uid;
    if (uid == null) return;
    await _repo.toggleWishlist(uid, productId);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
