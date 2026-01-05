import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:flutter/material.dart';

class SocialLoginBtn extends StatelessWidget {
  final String name;
  final VoidCallback onPressed;
  final String? assetImage;

  const SocialLoginBtn(
      {super.key,
      required this.name,
      required this.onPressed,
      this.assetImage});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color:MyColorConstants.textPrimaryAccent,
            width: 2
          )
        )
      ),
      onPressed: onPressed,
      child: Row(
        children: [
          if(assetImage!=null)
          Image.asset(
            assetImage!,
            width: 26,   // same as your previous icon size
            height: 33,
          ),
          if(assetImage!=null)
            SizedBox(width: 60,),
          Text(name,style: AppTextStyles.socialBtnStyle,),
        ],
      ),

    );
  }
}
