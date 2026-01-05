import 'package:ecommerce/services/auth/forget_password_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class ForgetPasswordController extends GetxController {
  final TextEditingController emailController=TextEditingController();
  final ForgetPasswordService service=Get.find();
 RxBool isLoading = false.obs;

  Future<void> forgotPassword() async{
    isLoading.value=true;
    try{
      final result=await service.forgetPassword(emailController.text);
      if(result['success'])
      {
        Get.snackbar("Success", "Email sent successfully");
      }
      else{
        Get.snackbar("Error", "Something went wrong");
      }
    }catch(e){
      Get.snackbar("Error", e.toString());
    }
    finally{
      isLoading.value=false;
    }


  }
}