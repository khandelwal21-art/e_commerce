import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';

class CatalogUpdateScreen extends StatelessWidget {
  const CatalogUpdateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: CommonAppBar(),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: MyColorConstants.mainGradient,
        ),
        child: const Center(
          child: Text("Catalog Update Screen"),
        ),
      ),
    );
  }
}