import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Product> _products = [];

  bool _isLoading = false;

  String _errorMessage = '';

  String _selectedCategory = 'all';

  final List<Map<String, String>> categories = [
    {'key': 'all', 'label': 'Semua'},
    {'key': 'beauty', 'label': 'Cosmetics'},
    {'key': 'furniture', 'label': 'Furniture'},
    {'key': 'groceries', 'label': 'Food'},
  ];

  List<Product> get products => _products;

  bool get isLoading => _isLoading;

  String get errorMessage => _errorMessage;

  String get selectedCategory => _selectedCategory;

  Future<void> fetchProducts(String category) async {
    try {
      _isLoading = true;
      _selectedCategory = category;
      _errorMessage = '';
      notifyListeners();

      try {
        _products = await _apiService.getProducts(category: category);
      } catch (e) {
        _errorMessage = 'Gagal memuat produk: $e';
      } finally {
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan: $e';
      _isLoading = false;
      notifyListeners();
    }
  }
}
