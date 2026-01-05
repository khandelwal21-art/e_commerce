import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;

  const CategoryCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: AspectRatio(
            aspectRatio: 16 / 20, // all cards will have same width:height ratio
            child: Stack(
              children: [
                Image.asset(
                  imageUrl,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover, // cover the whole card
                ),
                Container(
                  color: Colors.black.withOpacity(0.3),
                ),
                Positioned(
                  bottom: 80,
                  left: 20,
                  child: Text(
                    title,
                    style: AppTextStyles.homeScreenCategoryHeadingTextStyle.copyWith(
                      color: MyColorConstants.cardBackgroundColor,
                      fontSize: 30,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 50,
                  left: 20,
                  child: Text(
                    subtitle,
                    style: AppTextStyles.subHeadingTextStyle.copyWith(
                      color: MyColorConstants.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 20,
                  child: Text('Explore Collections',
                    style: AppTextStyles.subHeadingTextStyle.copyWith(
                    color: MyColorConstants.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),)
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
