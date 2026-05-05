import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/dio_client.dart';
import '../domain/product.dart';
import '../services/products_service.dart';

final productsServiceProvider = Provider<ProductsService>((ref) {
  final dio = ref.watch(dioProvider);
  return ProductsService(dio);
});

final productsProvider = FutureProvider<List<Product>>((ref) {
  return ref.watch(productsServiceProvider).getProducts();
});

final relatedProductsProvider =
    FutureProvider.family<List<Product>, ({String category, int excludeId})>((
      ref,
      args,
    ) async {
      final service = ref.watch(productsServiceProvider);
      final all = await service.getProductsByCategory(args.category);
      return all.where((p) => p.id != args.excludeId).take(4).toList();
    });
