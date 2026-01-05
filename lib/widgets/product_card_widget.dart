import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class ProductCardWidget extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;

  const ProductCardWidget({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .start,
      crossAxisAlignment: .start,
      children: [
        Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio:
                  16 / 20, // all cards will have same width:height ratio
              child: Stack(
                children: [
                  Image.asset(
                    imageUrl,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover, // cover the whole card
                  ),
                  Container(color: Colors.black.withOpacity(0.3)),
                  Positioned(
                    top: 10,
                    right: 5,
                    child: CircleAvatar(
                      radius: 18,
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.favorite_border, size: 22),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.only(left: 15),
          child: Text(
            title,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15),
          child: Text(
            subtitle,
            style: AppTextStyles.homeScreenCategoryHeadingTextStyle.copyWith(
              fontSize: 16,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15, top: 5),
          child: Text(
            '499',
            style: AppTextStyles.homeScreenCategoryHeadingTextStyle.copyWith(
              fontSize: 14,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        // Padding(
        //   padding: const EdgeInsets.only(left: 15, top: 8),
        //   child: Text(
        //     'Free Delivery',
        //     style: AppTextStyles.homeScreenCategoryHeadingTextStyle.copyWith(
        //       fontSize: 13,
        //       color: Colors.green,
        //     ),
        //     maxLines: 2,
        //     overflow: TextOverflow.ellipsis,
        //   ),
        // ),
      ],
    );
  }
}
