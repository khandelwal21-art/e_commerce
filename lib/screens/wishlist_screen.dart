import 'package:flutter/material.dart';
import '../constants/my_color_constants.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wishlist'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: MyColorConstants.mainGradient,
          ),
        ),
      ),
      body: const Center(
        child: Text('Your Wishlist is Empty'),
      ),
    );
  }
}
