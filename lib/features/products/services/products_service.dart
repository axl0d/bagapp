import 'package:dio/dio.dart';

import '../domain/product.dart';

class ProductsService {
  final Dio _dio;

  ProductsService(this._dio);

  Future<List<Product>> getProducts() async {
    final response = await _dio.get('/products?limit=20');
    final List data = response.data;
    return data.map((json) => Product.fromJson(json)).toList();
  }

  Future<List<Product>> getProductsByCategory(String category) async {
    final response = await _dio.get('/products/category/$category');
    final List data = response.data;
    return data.map((json) => Product.fromJson(json)).toList();
  }
}
