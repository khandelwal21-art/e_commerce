import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/screens/buy_screen.dart';
import 'package:ecommerce/screens/cart/price_widget.dart';
import 'package:ecommerce/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';

import 'cart/rating_widget.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<Map<String, dynamic>> cartItems = [
    {
      'title': 'Anarkali Kurti with Trouser & Dupatta',
      'subtitle': 'Traditional Wear',
      'price': 300,
      'quantity': 1,
      'image': 'assets/images/kurti_images/long_kurti1.jpg',
      'rating': 4,
    },
    {
      'title': 'Rayon Crop Top',
      'subtitle': 'Rayon Fabric',
      'price': 500,
      'quantity': 2,
      'image': 'assets/images/kurti_images/rayon_kurti_2.jpg',
      'rating': 5,
    },
  ];

  int get totalPrice {
    return cartItems.fold<int>(0, (sum, item) {
      final int price = item['price'] as int;
      final int quantity = item['quantity'] as int;
      return sum + (price * quantity);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: MyColorConstants.mainGradient
        ),
        child: cartItems.isEmpty
            ? const Center(child: Text('Your cart is empty!'))
            : Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartItems[index];

                  return Card(
                    color: Colors.white,
                    elevation: 3,
                    margin: const EdgeInsets.only(bottom: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// IMAGE + QUANTITY
                          Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  item['image'],
                                  width: 90,
                                  height: 100,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 8),
                              _quantitySelector(item, index),
                            ],
                          ),

                          const SizedBox(width: 14),

                          /// PRODUCT INFO
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item['subtitle'],
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 6),

                                /// ⭐ RATING
                                RatingWidget(rating: item['rating'],),

                                const SizedBox(height: 8),

                                /// 💰 PRICE
                                PriceWidget(price: item['price']),

                                const SizedBox(height: 6),
                                const Text(
                                  '14 days return available',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            /// CHECKOUT BAR
            _checkoutBar(context),
          ],
        ),
      ),
    );
  }

  // ---------------- QUANTITY SELECTOR ----------------
  Widget _quantitySelector(Map<String, dynamic> item, int index) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: MyColorConstants.textPrimaryAccent,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                if (item['quantity'] > 1) {
                  item['quantity']--;
                } else {
                  cartItems.removeAt(index);
                }
              });
            },
            child: CircleAvatar(
              radius: 16,
              backgroundColor:
              MyColorConstants.textPrimaryAccent.withOpacity(0.1),
              child: Icon(
                item['quantity'] > 1
                    ? Icons.remove
                    : Icons.delete_outline,
                size: 18,
                color: MyColorConstants.textPrimaryAccent,
              ),
            ),
          ),
          const SizedBox(width: 12),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, animation) =>
                ScaleTransition(scale: animation, child: child),
            child: Text(
              '${item['quantity']}',
              key: ValueKey(item['quantity']),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () {
              setState(() => item['quantity']++);
            },
            child: CircleAvatar(
              radius: 16,
              backgroundColor: MyColorConstants.textPrimaryAccent,
              child: const Icon(
                Icons.add,
                size: 18,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- CHECKOUT BAR ----------------
  Widget _checkoutBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Total Amount',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
              Text(
                '₹$totalPrice',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: MyColorConstants.textPrimaryAccent,
                ),
              ),
            ],
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: MyColorConstants.textPrimaryAccent,
              padding:
              const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BuyScreen(cartItems: cartItems),
                ),
              );
            },
            child: const Text(
              'Checkout',
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

}
