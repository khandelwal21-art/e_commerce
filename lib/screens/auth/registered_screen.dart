import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/constants/my_string_constants.dart';
import 'package:ecommerce/routes/app_routes.dart';
import 'package:ecommerce/widgets/custom_btn_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class RegisteredScreen extends StatelessWidget {
  const RegisteredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: MyColorConstants.mainGradient),
        child: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 90, right: 54, left: 54),
              child: Center(
                child: Column(
                  children: [
                    // image
                    Image.asset('assets/images/register_image.png'),
                    SizedBox(height: 61),
                    //welcome text
                    Text(
                      MyStringConstants.welcomeText,
                      style: AppTextStyles.homeScreenHeadingTextStyle,
                    ),
                    SizedBox(height: 20),
                    //subheading
                    Text(
                      MyStringConstants.welcomeSubHeadingText,
                      style: AppTextStyles.homeScreenSubHeadingTextStyle,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 40),
                    // register btn
                    CustomBtnWidget(
                      name: MyStringConstants.registerBtnText,
                      btnColor: MyColorConstants.textPrimaryAccent,
                      isActive: true,
                      width: 180,
                      radius: BorderRadius.circular(22.0),
                      //go to create account screen
                      onPressed: () {
                        Get.toNamed(AppRoutes.createAccount);
                      },
                    ),
                    SizedBox(height: 20),
                    //sign in btn
                    CustomBtnWidget(
                      name: MyStringConstants.signBtnText,
                      btnColor: Colors.grey,
                      width: 180,
                      radius: BorderRadius.circular(22.0),
                      onPressed: () {
                        Get.toNamed(AppRoutes.login);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
