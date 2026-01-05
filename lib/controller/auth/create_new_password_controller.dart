import 'package:ecommerce/routes/app_routes.dart';
import 'package:ecommerce/services/auth/create_new_password_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class CreateNewPasswordController extends GetxController {
  final TextEditingController passwordController=TextEditingController();
  final TextEditingController newPasswordController=TextEditingController();
 final CreateNewPasswordService service=Get.find();
RxBool isLoading=false.obs;
Future<void> createNewPassword()async{
isLoading.value=true;
try{
  final result=await service.createNewPassword(newPasswordController.text,passwordController.text);
  if(result['success']){
    Get.snackbar('Success', "Password changed Successfully");
    Get.toNamed(AppRoutes.login);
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