import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/widgets/card_widget.dart';
import 'package:flutter/material.dart';
List<Map<String, dynamic>> cardItems = [
  {
    "title": "Free Shipping",
    "subtitle": "Free delivery on orders above ₹1999",
    "icon": Icons.local_shipping_outlined,
  },
  {
    "title": "Secure Payment",
    "subtitle": "100% secure payment gateway",
    "icon": Icons.shield_outlined,
  },
  {
    "title": "Easy Returns",
    "subtitle": "Hassle-free returns within 30 days",
    "icon": Icons.loop,
  },
  {
    "title": "24/7 Support",
    "subtitle": "We are here to help anytime",
    "icon": Icons.headphones,
  },
];
class ServicesCard extends StatelessWidget {
  const ServicesCard({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    // Maximum width of a card
    double maxCardWidth = 250;

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
              (context, index) {
            Color cardColor = (index == 0 || index == 3)
                ? MyColorConstants.textPrimaryAccent
                : MyColorConstants.cardBackgroundColor;

            TextStyle headingStyle = (index == 0 || index == 3)
                ? AppTextStyles.subHeadingTextStyle
                : AppTextStyles.subHeadingTextStyle.copyWith(
              color: MyColorConstants.textPrimaryAccent,
            );

            return CardWidget(
              cardColor: cardColor,
              cardIcons: cardItems[index]["icon"],
              heading: cardItems[index]["title"],
              subHeading: cardItems[index]["subtitle"],
              textStyle: headingStyle,
            );
          },
          childCount: cardItems.length,
        ),
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: maxCardWidth, // max width of each card
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1, // width / height ratio, adjust to taste
        ),
      ),
    );
  }
}
