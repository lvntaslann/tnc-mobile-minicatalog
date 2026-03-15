import 'package:flutter/material.dart';

import '../../core/router/navigation_service.dart';

class NavigateCartButton extends StatelessWidget {
  const NavigateCartButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: IconButton(
        splashRadius: 22,
        icon: const Icon(
          Icons.shopping_bag_outlined,
          color: Colors.black87,
          size: 22,
        ),
        onPressed: () {
          NavigationService.navigateToCart();
        },
      ),
    );
  }
}