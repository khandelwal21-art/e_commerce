
import 'package:ecommerce/routes/app_routes.dart';
import 'package:ecommerce/services/auth/login_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final TextEditingController _emailController=TextEditingController();
  final TextEditingController _passwordController=TextEditingController();


  final LoginService service=Get.find();

  Future<void> login()async{
    final result =await  service.login(_emailController.text, _passwordController.text);
     if(result["success"]){
     Get.snackbar('Success', "Login successfully");
     Get.toNamed(AppRoutes.home);
     }else{
       Get.snackbar('Failure', result['message']);
     }
  }

}