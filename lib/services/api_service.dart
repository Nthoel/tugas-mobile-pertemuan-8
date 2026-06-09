import 'dart:convert';

import 'package:fathul_app/models/product.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://dummyjson.com';

  Future<List<Product>> getProducts({String category = 'all'}) async {
    final String url = category == 'all'
        ? '$baseUrl/products?limit=20'
        : '$baseUrl/products/category/$category';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);

      final List productsJson = data['products'];

      return productsJson.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat produk: ${response.statusCode}');
    }
  }
}
