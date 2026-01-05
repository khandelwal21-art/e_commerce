import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:flutter/material.dart';

class CustomTextFormFieldWidget extends StatelessWidget {
  final String? hintText;
  final String label;
  final Color backgroundColor;
  final IconData? suffixIcon;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType keyBoardType;
  const CustomTextFormFieldWidget(
      {
        super.key,
         this.hintText,
        required this.label,
        required this.controller,
        this.suffixIcon,
        this.validator,
        this.keyBoardType=TextInputType.text,
        this.backgroundColor=MyColorConstants.textBoxBackground
      });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyBoardType,
      decoration: InputDecoration(
        suffixIcon: Icon(suffixIcon,size: 27,),
        filled: true,
        fillColor:backgroundColor ,
        label: Text(label),
        labelStyle:AppTextStyles.formFieldTextStyle ,
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: MyColorConstants.textPrimaryAccent),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: MyColorConstants.textPrimaryAccent),          borderRadius: BorderRadius.circular(8),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(12),
        ),
      ),

    );
  }
}
