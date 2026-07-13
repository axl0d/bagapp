import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/product.dart';
import '../services/products_service.dart';

final productsProvider = FutureProvider<List<Product>>((ref) {
  final service = ProductsService();
  return service.getProducts();
});

final relatedProductsProvider =
    FutureProvider.family<List<Product>, ({String category, int excludeId})>((
      ref,
      args,
    ) async {
      final service = ProductsService();
      final all = await service.getProductsByCategory(args.category);
      return all.where((p) => p.id != args.excludeId).take(4).toList();
    });
