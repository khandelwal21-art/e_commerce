import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/constants/my_string_constants.dart';
import 'package:ecommerce/controller/auth/forget_password_controller.dart';
import 'package:ecommerce/routes/app_routes.dart';
import 'package:ecommerce/widgets/custom_btn_widget.dart';
import 'package:ecommerce/widgets/custom_text_form_field_widget.dart';
import 'package:ecommerce/widgets/social_login_btn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ForgetPasswordScreen extends GetView<ForgetPasswordController> {


  const  ForgetPasswordScreen({super.key});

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
                  Text(MyStringConstants.forgetPasswordHeadingText,style: AppTextStyles.homeScreenHeadingTextStyle,),
                  SizedBox(height: 10,),
                  //sub heading text
                  Text(MyStringConstants.forgetPasswordSubHeadingText,style: AppTextStyles.homeScreenSubHeadingTextStyle,),
                  SizedBox(height: 40,),
                  //email text form field
                  Padding(
                    padding: const EdgeInsets.only(right: 10,left: 10),
                    child: CustomTextFormFieldWidget(
                        label:MyStringConstants.emailHintText,
                        controller: controller.emailController),
                  ),
                  SizedBox(height: 50,),
                  //send btn
                  Padding(
                    padding: const EdgeInsets.only(right: 10,left: 10),
                    child: CustomBtnWidget(name: MyStringConstants.sendBtnText,
                      onPressed: (){
                      controller.forgotPassword();
                      Get.toNamed(AppRoutes.createNewPassword);
                      },
                      btnColor: MyColorConstants.textPrimaryAccent,
                        isActive: true,
                    ),
                  ),
                  SizedBox(height: 22,),

                  Text('Or',style: AppTextStyles.homeScreenSubHeadingTextStyle.copyWith(fontSize: 20),),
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
