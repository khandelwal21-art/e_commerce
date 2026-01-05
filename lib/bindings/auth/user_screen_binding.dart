import 'package:ecommerce/controller/auth/user_screen_controller.dart';
import 'package:ecommerce/services/auth/user_screen_service.dart';
import 'package:get/get.dart';

class UserScreenBinding extends Bindings{
  @override
  void dependencies() {
    // service
  Get.lazyPut<UserScreenService>(()=>UserScreenService());
  //controller
  Get.lazyPut<UserScreenController>(()=>UserScreenController());
  }

}