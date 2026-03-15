import 'package:flutter/material.dart';

import '../../pages/product_detail_page.dart';
import 'specification_card.dart';

class ProductContentWidget extends StatelessWidget {
  const ProductContentWidget({
    super.key,
    required this.widget,
  });

  final ProductDetailPage widget;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.product.name,
            style: const TextStyle(
              fontSize: 22,
              height: 1.2,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Color-pop.',
            style: TextStyle(
              fontSize: 14,
              fontStyle: FontStyle.italic,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 22),
    
          const Text(
            'Description',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            widget.product.description,
            style: TextStyle(
              fontSize: 14,
              height: 1.65,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 28),
    
          const Text(
            'Specifications',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 14),
    
          Row(
            children: const [
              Expanded(
                child: SpecificationCard(
                  title: 'SIZE',
                  value: '3.3 inches',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: SpecificationCard(
                  title: 'AUDIO',
                  value: '360-degree',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: SpecificationCard(
                  title: 'COLORS',
                  value: '5 colors',
                ),
              ),
            ],
          ),
    
          const SizedBox(height: 120),
        ],
      ),
    );
  }
}
