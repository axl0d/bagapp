import 'package:dio/dio.dart';

import '../domain/product.dart';

class ProductsService {
  Future<List<Product>> getProducts() async {
    final dio = Dio();
    final response = await dio.get('https://fakestoreapi.com/products?limit=20');
    final List data = response.data;
    return data.map((json) => Product.fromJson(json)).toList();
  }

  Future<List<Product>> getProductsByCategory(String category) async {
    final dio = Dio();
    final response = await dio.get('https://fakestoreapi.com/products/category/$category');
    final List data = response.data;
    return data.map((json) => Product.fromJson(json)).toList();
  }
}
