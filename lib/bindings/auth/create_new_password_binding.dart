import 'package:ecommerce/controller/auth/create_new_password_controller.dart';
import 'package:get/get.dart';

import '../../services/auth/create_new_password_service.dart';

class CreateNewPasswordBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>CreateNewPasswordService());
    Get.lazyPut(()=>CreateNewPasswordController());

  }

}