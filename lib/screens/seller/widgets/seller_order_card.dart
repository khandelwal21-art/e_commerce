import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:flutter/material.dart';

class SellerOrderCard extends StatelessWidget {
  final String name;
  final String subTitle;
  final double price;
  const SellerOrderCard(
      {super.key,
      required this.name,
       required this.price,
      required this.subTitle
      });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 12),
        child: Row(
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: MyColorConstants.textPrimaryAccent
                )
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Column(
                children: [
                  Text(name,style: AppTextStyles.subHeadingTextStyle.copyWith(color: Colors.black,fontSize: 18),),
                  Text(subTitle,style: AppTextStyles.homeScreenSubHeadingTextStyle.copyWith(fontSize: 15)),
                ],
              ),
            ),
            Spacer(),
            Text(price.toString(),style: AppTextStyles.homeBtnStyle.copyWith(fontSize: 15),),
          ],
        ),
      ),
    );
  }
}
