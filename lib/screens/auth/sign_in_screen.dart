import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/constants/my_string_constants.dart';
import 'package:ecommerce/widgets/custom_btn_widget.dart';
import 'package:ecommerce/widgets/custom_text_form_field_widget.dart';
import 'package:ecommerce/widgets/social_login_btn.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class SignInScreen extends StatelessWidget {
  final TextEditingController controller=TextEditingController();
   SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Container(
        width: double.infinity,height: double.infinity,
        decoration: BoxDecoration(
          gradient: MyColorConstants.mainGradient,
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
                Text(MyStringConstants.signBtnText
                  ,style: AppTextStyles.homeScreenHeadingTextStyle,),
                SizedBox(height: 10,),
                //sub heading text
                Text(MyStringConstants.signInWithOtpText,
                  style: AppTextStyles.homeScreenSubHeadingTextStyle,),
                SizedBox(height: 40,),
                Padding(
                  padding: const EdgeInsets.only(right: 10,left: 10),
                  child: CustomTextFormFieldWidget
                    (label:MyStringConstants.enterMobileNumberHintText,
                      backgroundColor: Colors.white,
                      controller: controller),
                ),
                SizedBox(height: 50,),
                Padding(
                  padding: const EdgeInsets.only(right: 10,left: 10),
                  child: CustomBtnWidget(
                    name: MyStringConstants.signBtnText,
                    onPressed: (){
            
                    },
                    isActive: true,
                    btnColor: MyColorConstants.textPrimaryAccent,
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
