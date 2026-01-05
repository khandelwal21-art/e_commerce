import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/constants/my_string_constants.dart';
import 'package:ecommerce/controller/auth/user_screen_controller.dart';
import 'package:ecommerce/routes/app_routes.dart';
import 'package:ecommerce/widgets/custom_btn_widget.dart';
import 'package:ecommerce/widgets/custom_text_form_field_widget.dart';
import 'package:ecommerce/widgets/social_login_btn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserScreen extends GetView<UserScreenController> {

  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: MyColorConstants.mainGradient
        ),
        child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: SingleChildScrollView(
              child: Column(
                  mainAxisAlignment: .center,
                  crossAxisAlignment: .center,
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
                    Text(MyStringConstants.userText,
                      style: AppTextStyles.homeScreenHeadingTextStyle,),
                    SizedBox(height: 10,),
                    //sub heading text
                    Text(MyStringConstants.userTextSubHeading,
                      style: AppTextStyles.homeScreenSubHeadingTextStyle,),
                    SizedBox(height: 30,),
                    //user name text form field
                    Padding(
                      padding: const EdgeInsets.only(right: 10,left: 10),
                      child: CustomTextFormFieldWidget(
                          label:MyStringConstants.userNameText,
                          controller: controller.emailController,
                        backgroundColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: 20,),
                      //password text form field
                    Padding(
                      padding: const EdgeInsets.only(right: 10,left: 10),
                      child: CustomTextFormFieldWidget(
                        label:MyStringConstants.passwordText,
                          controller: controller.passwordController,
                        backgroundColor: Colors.white,
                        suffixIcon: Icons.remove_red_eye,),
                    ),
                    SizedBox(height: 5,),
                    //forget password text
                    Align(alignment:Alignment.centerRight,child: TextButton(
                        onPressed: (){
                          Get.toNamed(AppRoutes.forgetPasswordScreen);
                        },
                        child: Text(MyStringConstants.forgetPasswordText,
                          style: AppTextStyles.headingStyle,)
                    )
                    ),
                    SizedBox(height: 30,),
                      
                    //get start btn
                    Padding(
                      padding: const EdgeInsets.only(right: 10,left: 10),
                      child: Obx(() => CustomBtnWidget(
                        name: MyStringConstants.otpBtnText,
                        isLoading: controller.isLoading.value,
                        onPressed: (){
                          //calling login method
                          controller.logIn();
                        },
                        btnColor: MyColorConstants.textPrimaryAccent,
                        isActive: true,
                      )),
                    ),
                    SizedBox(height: 22,),
                      
                    Text('Or',style: AppTextStyles.subHeadingTextStyle,),
                    SizedBox(height: 22,),
                    //sign in with apple btn
                    Padding(
                      padding:  const EdgeInsets.only(right: 10,left: 10),
                      child: SizedBox(
                          width:double.infinity,
                          height: 55,
                          child: SocialLoginBtn(name: MyStringConstants.signInWithApple,
                            onPressed:(){},
                            assetImage: 'assets/images/apple.png',)),
                    ),
                    //sign in with google btn
                    Padding(
                      padding:  const EdgeInsets.only(right: 10,left: 10,top: 20),
                      child: SizedBox(
                          width:double.infinity,
                          height: 55,
                          child: SocialLoginBtn(name: MyStringConstants.signInWithGoogleText,
                            onPressed:(){},
                            assetImage: 'assets/images/google.png',)),
                    ),
                    //sign in with facebook btn
                    Padding(
                      padding:  const EdgeInsets.only(right: 10,left: 10,top: 20),
                      child: SizedBox(
                          width:double.infinity,
                          height: 55,
                          child: SocialLoginBtn(name: MyStringConstants.signInWithFacebook, onPressed:(){},
                              assetImage: 'assets/images/facebook.png')),
                    )
                      
                      
                  ]
              ),
            ),
          ),
      ),
    );
  }
}
