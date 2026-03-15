import 'package:flutter/material.dart';
import '../../pages/product_detail_page.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    required this.widget,
  });

  final ProductDetailPage widget;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Hero(
        tag: 'product-${widget.product.id}',
        child: Container(
          height: 340,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFF4F4F4),
            image: DecorationImage(
              image: NetworkImage(widget.product.imagePath),
              fit: BoxFit.cover,
              onError: (exception, stackTrace) {},
            ),
          ),
        ),
      ),
    );
  }
}