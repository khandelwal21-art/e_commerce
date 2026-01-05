import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/screens/cart_screen.dart';
import 'package:ecommerce/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';
import '../constants/my_color_constants.dart';

class ShowProductScreen extends StatefulWidget {
  final List<String> items;
  final String title;
  final String subTitle;

  const ShowProductScreen({
    super.key,
    required this.title,
    required this.subTitle,
    required this.items,
  });

  @override
  State<ShowProductScreen> createState() => _ShowProductScreenState();
}

class _ShowProductScreenState extends State<ShowProductScreen> {
  int selectedSizeIndex = -1;
  int selectedColorIndex = 0;
  bool isAddToCartSelected = false;
  bool isBuyNowSelected = false;

  final List<String> sizes = ['S', 'M', 'L', 'XL', 'XXL'];
  final List<Color> colors = [
    Colors.black,
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.orange,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(),
      bottomNavigationBar:  Container(
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CartScreen()),
                  );
                },
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.black),
                  ),
                  child: const Center(
                    child: Text(
                      'Add to Cart',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CartScreen()),
                  );
                },
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: MyColorConstants.textPrimaryAccent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Center(
                    child: Text(
                      'Buy Now',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: MyColorConstants.mainGradient,
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// 🔹 IMAGE CAROUSEL
                CarouselSlider(
                  items: widget.items.map((image) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        image,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    );
                  }).toList(),
                  options: CarouselOptions(
                    autoPlay: true,
                    viewportFraction: 1,
                    aspectRatio: 0.75,
                  ),
                ),

                const SizedBox(height: 25),

                /// 🔹 TITLE
                Text(
                  widget.title,
                  style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 23),
                ),

                const SizedBox(height: 6),

                Text(
                  widget.subTitle,
                  style: AppTextStyles.subHeadingTextStyle.copyWith(
                    fontSize: 18,
                    color: Colors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 20),

                /// 🔹 PRICE
                Row(
                  children: [
                    const Text(
                      'MRP ',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 8),
                    RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: '₹1299 ',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 18,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          TextSpan(
                            text: '₹300',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                /// 🔹 SIZE SELECTOR
                Text(
                  'Select Size',
                  style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 22),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  height: 60,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: sizes.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedSizeIndex == index;
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: InkWell(
                          onTap: () {
                            setState(() => selectedSizeIndex = index);
                          },
                          child: Container(
                            width: 55,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? MyColorConstants.textPrimaryAccent
                                  : const Color(0xFFF3E9DB),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                sizes[index],
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected ? Colors.white : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 25),

                /// 🔹 COLOR SELECTOR
                Text(
                  'Select Color',
                  style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 22),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: colors.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedColorIndex == index;
                      return GestureDetector(
                        onTap: () {
                          setState(() => selectedColorIndex = index);
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected ? Colors.black : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 18,
                            backgroundColor: colors[index],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 30),

                /// 🔹 DELIVERY CHECK
                Text(
                  'Delivery Options',
                  style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 22),
                ),

                const SizedBox(height: 10),

                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: TextField(
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'Enter Pincode',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Check',
                          style: TextStyle(
                            color: MyColorConstants.textPrimaryAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                const Row(
                  children: [
                    Icon(Icons.local_shipping_outlined, size: 18),
                    SizedBox(width: 6),
                    Text('Delivery in 3-5 days'),
                  ],
                ),

                const SizedBox(height: 30),

                /// 🔹 OFFERS
                Text(
                  'Available Offers',
                  style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 22),
                ),

                const SizedBox(height: 12),
                _offerTile('10% Instant Discount on HDFC Cards'),
                _offerTile('Buy 2 Get Extra 5% Off'),
                _offerTile('Free Delivery on Prepaid Orders'),

                const SizedBox(height: 30),

                /// 🔹 PRODUCT DETAILS
                Text(
                  'Product Details',
                  style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 22),
                ),

                const SizedBox(height: 10),

                const Text(
                  '• Anarkali Kurti\n'
                      '• Fabric: Rayon\n'
                      '• Sleeve: 3/4th Sleeve\n'
                      '• Fit: Regular\n'
                      '• Occasion: Casual & Festive',
                  style: TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 25),

                /// 🔹 RETURN INFO
                const Row(
                  children: [
                    Icon(Icons.assignment_return_outlined),
                    SizedBox(width: 8),
                    Text('7 Days Easy Return'),
                  ],
                ),

                const SizedBox(height: 8),

                const Row(
                  children: [
                    Icon(Icons.verified_outlined),
                    SizedBox(width: 8),
                    Text('100% Original Products'),
                  ],
                ),

                const SizedBox(height: 30),

              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _offerTile(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(Icons.local_offer_outlined, size: 18, color: Colors.green),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
