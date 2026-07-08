import 'package:bagapp/features/products/domain/product.dart';
import 'package:bagapp/features/products/presentation/product_card.dart';
import 'package:bagapp/shared/screen_size.dart';
import 'package:flutter/material.dart';

class ProductsGrid extends StatelessWidget {
  const ProductsGrid({
    required this.products,
    super.key,
  });

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    final tileWidth = context.isTablet ? 180.0 : 200.0;

    return GridView.builder(
      padding: EdgeInsets.all(context.isTablet ? 24 : 16),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: tileWidth,
        childAspectRatio: 0.65,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) => ProductCard(product: products[index]),
    );
  }
}
