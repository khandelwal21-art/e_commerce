import 'package:ecommerce/routes/app_routes.dart';
import 'package:ecommerce/services/auth/create_account_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class CreateAccountController extends GetxController{
  final CreateAccountService service=Get.find<CreateAccountService>();
  final TextEditingController userNameController=TextEditingController();
  final TextEditingController mobileNumberController=TextEditingController();
  final TextEditingController emailController=TextEditingController();
  final TextEditingController passwordController=TextEditingController();
 final  GlobalKey<FormState> formKey=GlobalKey<FormState>();

 Future<void> createAccount()async{
   final result=await service.createAccount(
       userNameController.text,
       emailController.text,
       passwordController.text,
       mobileNumberController.text);

   if(result["success"]){
     Get.snackbar('Success', "Account Created successfully");
     Get.toNamed(AppRoutes.login);
   }else{
     Get.snackbar('Failure', result['message']);
   }

 }
}