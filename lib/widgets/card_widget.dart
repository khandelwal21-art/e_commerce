import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:flutter/material.dart';

class CardWidget  extends StatelessWidget {
  final Color? cardColor;
  final IconData? cardIcons;
  final String heading;
  final TextStyle? textStyle;
  final String subHeading;

  const CardWidget(
      {super.key,
      this.cardColor,
      this.cardIcons,
        required this.heading,
        required this.subHeading,
        this.textStyle

      });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation:10,
      shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(15.0)),
      color: cardColor,
      child:Padding(
        padding: const EdgeInsets.all(22.0),
        child: Column(
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              radius: 28,
              child:Icon(cardIcons,color: MyColorConstants.textPrimaryAccent,size: 30,) ,
            ),
            SizedBox(height: 9,),
            Text(heading,style: textStyle ?? AppTextStyles.subHeadingTextStyle,),
            SizedBox(height: 5,),
            Text(subHeading,style: textStyle ?? AppTextStyles.subHeadingTextStyle,textAlign: TextAlign.center,),


          ],
        ),
      ),

    );
  }
}
