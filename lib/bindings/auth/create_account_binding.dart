import 'package:ecommerce/controller/auth/create_account_controller.dart';
import 'package:ecommerce/services/auth/create_account_service.dart';
import 'package:get/get.dart';

class CreateAccountBinding extends Bindings{
  @override
  void dependencies() {
    // services
    Get.lazyPut<CreateAccountService>(()=>CreateAccountService());
    // controller
    Get.lazyPut<CreateAccountController>(()=>CreateAccountController());
  }

}