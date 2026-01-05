import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/constants/my_string_constants.dart';
import 'package:ecommerce/routes/app_routes.dart';
import 'package:ecommerce/widgets/custom_btn_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
              gradient: MyColorConstants.mainGradient
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(
                        Icons.arrow_back_ios,
                        size: 20,
                        color: MyColorConstants.headingColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 80),
                  //login heading text
                  Text(
                    MyStringConstants.loginHeadingText,
                    style: AppTextStyles.homeScreenHeadingTextStyle,
                  ),
                  SizedBox(height: 20),
                  //login sub heading text
                  Text(
                    MyStringConstants.loginSubHeadingText,
                    style: AppTextStyles.homeScreenSubHeadingTextStyle,
                  ),
                  SizedBox(height: 40),
                  //login with mobile btn
                  Padding(
                    padding: const EdgeInsets.only(right: 10, left: 10),
                    //log in with mobile btn
                    child: CustomBtnWidget(
                      name: MyStringConstants.loginWithMobileBtnText,
                      textStyle: AppTextStyles.btnTextStyle.copyWith(fontSize: 18),
                      onPressed: () {
                        // go to sign in screen
                        Get.toNamed(AppRoutes.signIn);
                      },
                      btnColor: MyColorConstants.textPrimaryAccent,
                      isActive: true,
                      prefixIcon: Icons.phone_android,
                      suffixIcon: Icons.chevron_right,
                    ),
                  ),
                  SizedBox(height: 30),
                  //login with email btn
                  Padding(
                    padding: const EdgeInsets.only(right: 10, left: 10),
                    child: CustomBtnWidget(
                      name: MyStringConstants.loginWithEmailBtnText,
                      textStyle: AppTextStyles.btnTextStyle.copyWith(fontSize: 18),
                      onPressed: () {
                        // go to sign in screen
                        Get.toNamed(AppRoutes.userScreen);
                      },
                      btnColor: MyColorConstants.textPrimaryAccent,
                      isActive: true,
                      prefixIcon: Icons.mail_outline_rounded,
                      suffixIcon: Icons.chevron_right,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
