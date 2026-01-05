import 'package:ecommerce/routes/app_routes.dart';
import 'package:ecommerce/services/auth/user_screen_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserScreenController extends GetxController
{
  final TextEditingController emailController=TextEditingController();
  final TextEditingController passwordController=TextEditingController();
 final UserScreenService service=UserScreenService();
 final RxBool isLoading = false.obs;

  Future<void> logIn()async {
    isLoading.value = true;
 try {
   final result = await service.login(
       emailController.text,
       passwordController.text);
   if (result["success"]) {
     Get.snackbar("success", "Log in Successfully");
     Get.toNamed(AppRoutes.home);
   }
   else {
     Get.snackbar("Login failed", result['message']);
   }
 } finally {
   isLoading.value = false;
 }
  }
}