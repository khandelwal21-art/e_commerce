import 'package:ecommerce/routes/app_pages.dart';
import 'package:ecommerce/routes/app_routes.dart';
import 'package:ecommerce/screens/accounts/gst_detail_screen.dart';
import 'package:ecommerce/screens/seller/setting_widgets/gst_detail_widget.dart';
import 'package:ecommerce/widgets/bottom_navigation_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'E Commerce',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:BottomNavigationBarWidget(),
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
    );
  }
}
