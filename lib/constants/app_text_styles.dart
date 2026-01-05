import 'package:flutter/material.dart';
import 'package:ecommerce/constants/my_color_constants.dart';

class AppTextStyles {
  // Quicksand
  static final TextStyle headingTextStyle = TextStyle(
    fontFamily: 'Quicksand',
    fontSize: 30,
    fontWeight: FontWeight.w600,
    color: MyColorConstants.headingColor,
  );

  static final TextStyle headingStyle = TextStyle(
    fontFamily: 'Quicksand',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: MyColorConstants.headingColor,
  );

  static final TextStyle resendCodeTextStyle = TextStyle(
    fontFamily: 'Quicksand',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: MyColorConstants.registerBtnGradientStart,
  );

  // Inter
  static TextStyle get subHeadingTextStyle => TextStyle(
    fontFamily: 'Inter',
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: MyColorConstants.white,
  );

  static TextStyle get btnTextStyle => const TextStyle(
    fontFamily: 'Inter',
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: MyColorConstants.white,
  );

  static final TextStyle formFieldTextStyle = TextStyle(
    fontFamily: 'Inter',
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: Color(0xFF7F6B6F),
  );

  static final TextStyle socialBtnStyle = TextStyle(
    fontFamily: 'Inter',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: MyColorConstants.headingColor,
  );

  // Playfair Display
  static final TextStyle homeScreenHeadingTextStyle = TextStyle(
    fontFamily: 'PlayfairDisplay',
    fontWeight: FontWeight.bold,
    fontSize: 40,
    height: 1.15,
    color: Colors.black,
  );

  static TextStyle get homeScreenCategoryHeadingTextStyle => TextStyle(
    fontFamily: 'PlayfairDisplay',
    fontWeight: FontWeight.bold,
    fontSize: 33,
    height: 1.15,
    color: Colors.black,
  );

  static final TextStyle homeScreenHeading2TextStyle = TextStyle(
    fontFamily: 'PlayfairDisplay',
    fontWeight: FontWeight.bold,
    fontSize: 40,
    height: 1.15,
    color: MyColorConstants.textPrimaryAccent,
  );

  static final TextStyle homeScreenValueHeading = TextStyle(
    fontFamily: 'PlayfairDisplay',
    fontWeight: FontWeight.bold,
    fontSize: 30,
    height: 1.15,
    color: MyColorConstants.textPrimaryAccent,
  );

  // Poppins
  static final TextStyle homeScreenSubHeadingTextStyle = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 18,
    color: MyColorConstants.homeScreenSubHeadingColor,
  );

  static final TextStyle homeBtnStyle = TextStyle(
    fontFamily: 'Inter',
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: MyColorConstants.textPrimaryAccent,
  );
}
