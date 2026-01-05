import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:flutter/material.dart';

class CustomBtnWidget extends StatelessWidget {
  final String name;
  final Color? btnColor;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final Gradient? gradient;
  final double width;
  final double height;
  final BorderRadius radius;
  final bool isActive;
  final bool isLoading;
  final VoidCallback onPressed;
  final TextStyle? textStyle;

  const CustomBtnWidget({
    super.key,
    required this.name,
    required this.onPressed,
    this.textStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.btnColor,
    this.gradient,
    this.isActive =false,
    this.isLoading = false,
    this.height = 55,
    this.width = double.infinity,
    this.radius = const BorderRadius.all(Radius.circular(12.0)),
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isLoading ? null : onPressed,
      borderRadius: radius, // ripple effect respects the border radius
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: btnColor,
          gradient: gradient,
          borderRadius: radius,
        ),
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.only(right: 12.0,left: 16.0),
          child: isLoading
              ? const SizedBox(
            height: 24,
            width: 24,
            child: CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 2,
            ),
          )
              : Row(
            mainAxisAlignment:
            (prefixIcon == null && suffixIcon == null)
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              if (prefixIcon != null) ...[
                Icon(
                  prefixIcon,
                  size: 24,
                  color: isActive
                      ? Colors.white
                      : MyColorConstants.textPrimaryAccent,
                ),
                const SizedBox(width: 12),
              ],

              Flexible(
                child: Text(
                  name,
                  maxLines: 1,
                  style: (textStyle ?? AppTextStyles.btnTextStyle).copyWith(
                    color: isActive ? Colors.white : Colors.black54,
                  ),
                ),
              ),

              if (suffixIcon != null) ...[
                Spacer(),
                Icon(
                  suffixIcon,
                  size: 20,
                  color: Colors.white,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
