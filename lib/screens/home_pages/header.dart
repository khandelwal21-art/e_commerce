import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/constants/my_string_constants.dart';
import 'package:ecommerce/widgets/custom_btn_widget.dart';
import 'package:ecommerce/widgets/transparent_btn.dart';
import 'package:flutter/cupertino.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return  SliverToBoxAdapter(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 40.0),
                  child: RichText(
                    text: TextSpan(
                      style: AppTextStyles.homeScreenHeadingTextStyle,
                      children: [
                        TextSpan(text: "Elegance in\n"),
                        TextSpan(
                          text: "Every Stitch",
                          style: AppTextStyles.homeScreenHeading2TextStyle,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                MyStringConstants.homeScreenSubHeadingText,
                style: AppTextStyles.homeScreenSubHeadingTextStyle,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
