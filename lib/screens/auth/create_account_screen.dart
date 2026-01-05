import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/constants/my_string_constants.dart';
import 'package:ecommerce/controller/auth/create_account_controller.dart';
import 'package:ecommerce/widgets/custom_btn_widget.dart';
import 'package:ecommerce/widgets/custom_form.dart';
import 'package:ecommerce/widgets/custom_text_form_field_widget.dart';
import 'package:ecommerce/widgets/social_login_btn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateAccountScreen extends GetView<CreateAccountController> {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: MyColorConstants.mainGradient
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(
                        Icons.arrow_back_ios,
                        size: 25,
                        color: MyColorConstants.headingColor,
                      ),
                    ),
                  ),
                  // heading text
                  Text(
                    MyStringConstants.signInHeadingText,
                    style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(
                      fontSize: 35,
                    ),
                  ),
                  SizedBox(height: 10),
                  //sub heading text
                  Text(
                    MyStringConstants.signInSubHeadingText,
                    style: AppTextStyles.homeScreenSubHeadingTextStyle,
                  ),
                  SizedBox(height: 30),

                  //Form
                  CustomForm(
                    formKey: controller.formKey,
                    fields: [
                      //user name form field
                      CustomTextFormFieldWidget(
                        backgroundColor: Colors.white,
                        label: MyStringConstants.userNameHintText,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "User Name is required";
                          }
                          return null;
                        },
                        controller: controller.userNameController,
                      ),
                      //mobile number form field
                      CustomTextFormFieldWidget(
                        backgroundColor: Colors.white,
                        label: MyStringConstants.mobileNumberHintText,
                        keyBoardType: TextInputType.phone,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Mobile Number is required";
                          }
                          if (!RegExp(
                            r'^[6-9][0-9]{9}$',
                          ).hasMatch(value.trim())) {
                            return "Enter valid 10-digit number";
                          }
                          return null;
                        },
                        controller: controller.mobileNumberController,
                      ),
                      //Email form field
                      CustomTextFormFieldWidget(
                        backgroundColor: Colors.white,
                        label: MyStringConstants.emailHintText,
                        keyBoardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Email is required";
                          }
                          if (!GetUtils.isEmail(value.trim())) {
                            return "Enter valid email";
                          }
                          return null;
                        },
                        controller: controller.emailController,
                      ),
                      //password
                      CustomTextFormFieldWidget(
                        backgroundColor: Colors.white,
                        label: MyStringConstants.passwordText,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password is required";
                          }
                          if (value.trim().length < 6) {
                            return "Minimum 6 characters required";
                          }
                          return null;
                        },
                        controller: controller.passwordController,
                      ),
                    ],
                  ),

                  SizedBox(height: 25),
                  //Sign in btn
                  Padding(
                    padding: const EdgeInsets.only(right: 10, left: 10),
                    //sign in btn
                    child: CustomBtnWidget(
                      name: MyStringConstants.signBtnText,
                      btnColor: MyColorConstants.textPrimaryAccent,
                      isActive: true,
                      onPressed: () {
                        if (controller.formKey.currentState!.validate()) {
                          // calling create account method
                          controller.createAccount();
                        } else {
                          Get.snackbar(
                            "Error",
                            "Enter valid detail",
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }
                      },
                    ),
                  ),
                  SizedBox(height: 22),
                  //or btn
                  Text('Or', style: AppTextStyles.subHeadingTextStyle),
                  SizedBox(height: 22),
                  //sign in with apple btn
                  Padding(
                    padding: const EdgeInsets.only(right: 10, left: 10),
                    child: SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: SocialLoginBtn(
                        name: MyStringConstants.signInWithApple,
                        onPressed: () {},
                        assetImage: 'assets/images/apple.png',
                      ),
                    ),
                  ),
                  //sign in with google btn
                  Padding(
                    padding: const EdgeInsets.only(right: 10, left: 10, top: 20),
                    child: SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: SocialLoginBtn(
                        name: MyStringConstants.signInWithGoogleText,
                        onPressed: () {},
                        assetImage: 'assets/images/google.png',
                      ),
                    ),
                  ),
                  //sign in with facebook btn
                  Padding(
                    padding: const EdgeInsets.only(right: 10, left: 10, top: 20),
                    child: SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: SocialLoginBtn(
                        name: MyStringConstants.signInWithFacebook,
                        onPressed: () {},
                        assetImage: 'assets/images/facebook.png',
                      ),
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
