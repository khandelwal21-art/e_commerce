import 'package:flutter/material.dart';

import '../../constants/my_color_constants.dart';

class PriceWidget extends StatelessWidget {
  final int price;
  const PriceWidget({super.key,required this.price});

  @override
  Widget build(BuildContext context) {
    int originalPrice = price + 400;

    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '₹$originalPrice ',
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
              decoration: TextDecoration.lineThrough,
            ),
          ),
          TextSpan(
            text: '₹$price',
            style: TextStyle(
              color: MyColorConstants.textPrimaryAccent,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
