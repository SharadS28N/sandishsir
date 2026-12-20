import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/models/product.dart';
import '../data/repositories/catalog_repository.dart';
import '../data/services/catalog_seed_data.dart';

enum CatalogSort {
  featured('Featured'),
  priceLowHigh('Price: Low to High'),
  priceHighLow('Price: High to Low'),
  topRated('Top Rated'),
  biggestDiscount('Biggest Savings');

  const CatalogSort(this.label);
  final String label;
}

class CatalogViewModel extends ChangeNotifier {
  CatalogViewModel(this._repo) {
    _products = List.of(CatalogSeedData.products);
    _sub = _repo.watchProducts().listen((items) {
      _products = items;
      _loading = false;
      notifyListeners();
    });
  }

  final CatalogRepository _repo;
  StreamSubscription<List<Product>>? _sub;

  List<Product> _products = [];
  bool _loading = false;
  String _selectedCategory = 'All';
  String _selectedBrand = 'All Brands';
  String _searchQuery = '';
  CatalogSort _sort = CatalogSort.featured;
  bool _flashDealsOnly = false;

  List<Product> get allProducts => _products;
  bool get isLoading => _loading;
  String get selectedCategory => _selectedCategory;
  String get selectedBrand => _selectedBrand;
  String get searchQuery => _searchQuery;
  CatalogSort get sort => _sort;
  bool get flashDealsOnly => _flashDealsOnly;

  List<String> get brands {
    final set = <String>{'All Brands'};
    for (final p in _products) {
      set.add(p.brand);
    }
    return set.toList();
  }

  List<Product> get featuredProducts =>
      _products.where((p) => p.isFeatured).toList();

  List<Product> get flashDeals =>
      _products.where((p) => p.isFlashDeal).toList();

  List<Product> get filteredProducts {
    final query = _searchQuery.trim().toLowerCase();
    final list = _products.where((p) {
      if (_selectedCategory != 'All' && p.category != _selectedCategory) {
        return false;
      }
      if (_selectedBrand != 'All Brands' && p.brand != _selectedBrand) {
        return false;
      }
      if (_flashDealsOnly && !p.isFlashDeal) return false;
      if (query.isNotEmpty) {
        final hay = '${p.title} ${p.brand} ${p.category} ${p.description}'
            .toLowerCase();
        if (!hay.contains(query)) return false;
      }
      return true;
    }).toList();

    switch (_sort) {
      case CatalogSort.featured:
        list.sort((a, b) => (b.isFeatured ? 1 : 0).compareTo(a.isFeatured ? 1 : 0));
      case CatalogSort.priceLowHigh:
        list.sort((a, b) => a.price.compareTo(b.price));
      case CatalogSort.priceHighLow:
        list.sort((a, b) => b.price.compareTo(a.price));
      case CatalogSort.topRated:
        list.sort((a, b) => b.rating.compareTo(a.rating));
      case CatalogSort.biggestDiscount:
        list.sort((a, b) => b.discountPercent.compareTo(a.discountPercent));
    }
    return list;
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setBrand(String brand) {
    _selectedBrand = brand;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSort(CatalogSort sort) {
    _sort = sort;
    notifyListeners();
  }

  void toggleFlashDealsOnly(bool value) {
    _flashDealsOnly = value;
    notifyListeners();
  }

  void resetFilters() {
    _selectedCategory = 'All';
    _selectedBrand = 'All Brands';
    _searchQuery = '';
    _sort = CatalogSort.featured;
    _flashDealsOnly = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
