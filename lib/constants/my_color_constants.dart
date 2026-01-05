
import 'package:flutter/cupertino.dart';

class MyColorConstants {
  static const Color colorTop = Color(0xFFFFFFFF);    // White
  static const Color colorMiddle = Color(0xFFFBF7F8); // Very Light Purple/Maroon
  static const Color colorBottom = Color(0xFFF5E6E9); // Light Purple/Maroon
  static const Color headingColor = Color(0xFF161E32);
  static const Color subHeadingColor = Color(0xFF000000);
  static const Color registerBtnGradientStart = Color(0xFF8B2C3E); // Match purple theme
  static const Color registerBtnGradientEnd = Color(0xFF8B2C3E);
  static const Color btnGradientStart = Color(0xFF161E32);
  static const Color btnGradientEnd = Color(0xFF161E32);
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color textBoxBackground = Color(0xFFF2F2F2);

  static const LinearGradient mainGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      colorTop,
      colorMiddle,
      colorBottom,
    ],
    stops: [0.0, 0.4219, 1.0],
  );
  static const LinearGradient btnGradient = LinearGradient(
    colors: [
      Color(0xFF0098A2),
      Color(0xFF0098A2),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  static const LinearGradient mainBtnGradient = LinearGradient(

    colors: [
      headingColor,
      subHeadingColor
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  // Primary Accent (Deep Maroon)
  static const Color textPrimaryAccent = Color(0xFF8B2C3E);
  static const Color homeScreenSubHeadingColor = Color(0xFF8B7D72);
  static const Color cardBackgroundColor=Color(0xFFFCE8EE);

}