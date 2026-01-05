import 'package:ecommerce/widgets/product_card_widget.dart';
import 'package:flutter/cupertino.dart';

final List<Map<String, String>> categories = [
  {
    'image': 'assets/images/kurti_images/casual_kurti_4.jpg',
    'title': 'Casual Kurtis',
    'subtitle': 'Everyday Wear',
  },
  {
    'image': 'assets/images/kurti_images/party_wear_img.webp',
    'title': 'Party Wear',
    'subtitle': 'Shine Bright',
  },
  {
    'image': 'assets/images/kurti_images/rayon_kuri_4.jpg',
    'title': 'Traditional',
    'subtitle': 'Ethnic Collection',
  },
  {
    'image': 'assets/images/kurti_images/cotton_kurti.webp',
    'title': 'Modern',
    'subtitle': 'Trendy & Chic',
  },
];

class ProductCard extends StatelessWidget {
  const ProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return  SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 30),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 2 / 4,
        ),
        delegate: SliverChildBuilderDelegate(
              (context, index) {
            final product = categories[index];
            return ProductCardWidget(
              imageUrl: product['image']!,
              title: 'Casual',
              subtitle: 'Embroidered Kurti',
            );
          },
          childCount: categories.length,
        ),
      ),
    );
  }
}
