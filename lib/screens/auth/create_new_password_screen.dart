import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/constants/my_string_constants.dart';
import 'package:ecommerce/controller/auth/create_new_password_controller.dart';
import 'package:ecommerce/widgets/custom_btn_widget.dart';
import 'package:ecommerce/widgets/custom_text_form_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateNewPasswordScreen extends GetView<CreateNewPasswordController> {

   const CreateNewPasswordScreen({super.key});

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
          child: Column(
              mainAxisAlignment: .center,
              crossAxisAlignment: .center,
              children: [
                CircleAvatar(

                  backgroundColor: MyColorConstants.registerBtnGradientStart,
                  radius: 50,
                  child: Icon(Icons.fingerprint,color: Colors.white,size: 60,),

                ),
                SizedBox(height: 30,),
                Text(MyStringConstants.createNewPasswordText,
                  style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(
                    fontSize: 35
                  ),
                ),
                SizedBox(height: 20,),
                //sub heading text
                Text(MyStringConstants.createNewSubHeadingText,
                  style: AppTextStyles.homeScreenSubHeadingTextStyle,
                textAlign: TextAlign.center,),
                SizedBox(height: 35,),
                Padding(
                  padding: const EdgeInsets.only(right: 10,left: 10),
                  child: CustomTextFormFieldWidget(
                    label:MyStringConstants.passwordText,
                    controller: controller.passwordController,
                    suffixIcon: Icons.remove_red_eye,),
                ),
                SizedBox(height: 30,),
                Padding(
                  padding: const EdgeInsets.only(right: 10,left: 10),
                  child: CustomTextFormFieldWidget(
                    label:MyStringConstants.newPasswordText,
                    controller: controller.newPasswordController,
                    suffixIcon: Icons.remove_red_eye,),
                ),
                SizedBox(height: 80,),

                Padding(
                  padding: const EdgeInsets.only(right: 10,left: 10),
                  child: CustomBtnWidget
                    (name: MyStringConstants.otpBtnText,
                    btnColor: MyColorConstants.textPrimaryAccent,
                    isActive: true,
                    onPressed: (){
                      controller.createNewPassword();
                    },

                  ),
                ),




              ]
          ),
        ),
      ),
    );
  }
}
