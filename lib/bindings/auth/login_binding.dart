import 'package:ecommerce/controller/auth/login_controller.dart';
import 'package:ecommerce/services/auth/login_service.dart';
import 'package:get/get.dart';

class LoginBinding extends Bindings{
  @override
  void dependencies() {
   // service
    Get.lazyPut<LoginService>(()=>LoginService());
    //controller
    Get.lazyPut<LoginController>(()=>LoginController());
  }
  
}