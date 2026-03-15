import 'package:flutter/material.dart';
import '../../models/product_model.dart';
import 'product_card_widget.dart';

class ProductsGrid extends StatelessWidget {
  const ProductsGrid({
    super.key,
    required this.filteredProducts,
  });

  final List<Product> filteredProducts;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: filteredProducts.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 0.76,
      ),
      itemBuilder: (context, index) {
        final product = filteredProducts[index];
        return ProductCard(product: product);
      },
    );
  }
}