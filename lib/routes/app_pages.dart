import 'package:ecommerce/bindings/auth/create_account_binding.dart';
import 'package:ecommerce/bindings/auth/create_new_password_binding.dart';
import 'package:ecommerce/bindings/auth/forget_password_binding.dart';
import 'package:ecommerce/bindings/auth/login_binding.dart';
import 'package:ecommerce/bindings/auth/user_screen_binding.dart';
import 'package:ecommerce/routes/app_routes.dart';
import 'package:ecommerce/screens/auth/create_account_screen.dart';
import 'package:ecommerce/screens/auth/create_new_password_screen.dart';
import 'package:ecommerce/screens/auth/forget_password_screen.dart';
import 'package:ecommerce/screens/auth/login_screen.dart';
import 'package:ecommerce/screens/auth/otp_screen.dart';
import 'package:ecommerce/screens/auth/registered_screen.dart';
import 'package:ecommerce/screens/auth/sign_in_screen.dart';
import 'package:ecommerce/screens/auth/user_screen.dart';
import 'package:ecommerce/screens/home_screen.dart';
import 'package:ecommerce/screens/seller/setting_widgets/gst_detail_widget.dart';
import 'package:get/get.dart';

class AppPages {
static final initial=AppRoutes.registered;

static final routes=[
  //login screen
  GetPage(name: AppRoutes.login,
      page: ()=>LoginScreen(),
      binding: LoginBinding()),
//registered screen
  GetPage(name: AppRoutes.registered,
      page: ()=>RegisteredScreen(),
    ),
  GetPage(name: AppRoutes.createAccount,
      page:()=>CreateAccountScreen(),
      binding: CreateAccountBinding()
  ),
  GetPage(name: AppRoutes.signIn,
    page: ()=>SignInScreen(),
  ),
  GetPage(name: AppRoutes.otpScreen,
    page: ()=>OtpScreen(),
  ),
  GetPage(name: AppRoutes.userScreen,
    page: ()=>UserScreen(),
    binding: UserScreenBinding()
  ),
  GetPage(name: AppRoutes.forgetPasswordScreen,
      page: ()=>ForgetPasswordScreen(),
    binding: ForgetPasswordBinding()
  ),
  GetPage(name: AppRoutes.createNewPassword,
      page: ()=>CreateNewPasswordScreen(),
    binding: CreateNewPasswordBinding()

  ),

  GetPage(name: AppRoutes.home,
      page: ()=>HomeScreen()),
  GetPage(name: AppRoutes.gstDetailScreen,
      page: ()=>GstDetailWidget())
];
}