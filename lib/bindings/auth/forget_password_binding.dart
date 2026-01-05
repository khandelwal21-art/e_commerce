import 'package:ecommerce/controller/auth/forget_password_controller.dart';
import 'package:ecommerce/screens/auth/forget_password_screen.dart';
import 'package:ecommerce/services/auth/forget_password_service.dart';
import 'package:get/get.dart';

class ForgetPasswordBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>ForgetPasswordService());
    Get.lazyPut(()=>ForgetPasswordController());
  }
}