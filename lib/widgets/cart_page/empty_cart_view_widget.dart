import 'package:flutter/material.dart';

class EmptyCartView extends StatelessWidget {
  const EmptyCartView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(
            Icons.shopping_cart_outlined,
            size: 58,
            color: Color(0xFFC4C4C4),
          ),
          SizedBox(height: 12),
          Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF7A7A7A),
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Add items to start shopping',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFFB0B0B0),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}