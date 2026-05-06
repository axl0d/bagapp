import 'package:bagapp/features/products/domain/product.dart';
import 'package:dio/dio.dart';

class ProductsService {
  const ProductsService(this._dio);

  final Dio _dio;

  Future<List<Product>> getProducts() async {
    final response = await _dio.get('/products?limit=20');
    final data = response.data as List<dynamic>;
    return data
        .map((json) => Product.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Product>> getProductsByCategory(String category) async {
    final response = await _dio.get('/products/category/$category');
    final data = response.data as List<dynamic>;
    return data
        .map((json) => Product.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
