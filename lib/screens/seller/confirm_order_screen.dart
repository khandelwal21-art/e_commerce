import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ConfirmOrderScreen extends StatelessWidget {
  const ConfirmOrderScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: CommonAppBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: MyColorConstants.mainGradient,
        ),
        child:Center(
          child:Lottie.asset(
            'assets/images/Order completed.json',
            width: 200,
            height: 200,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
