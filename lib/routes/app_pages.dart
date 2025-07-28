import 'package:ebiz/presentation/screens/LoginPage.dart';
import 'package:ebiz/presentation/screens/auth_binding.dart';
import 'package:ebiz/presentation/screens/otp_success_page.dart';
import 'package:ebiz/presentation/screens/otp_verify_page.dart';
import 'package:ebiz/presentation/screens/register_page.dart';
import 'package:ebiz/presentation/screens/reset_password_page.dart';
import 'package:ebiz/presentation/screens/splash_page.dart';
import 'package:get/get.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => RegisterPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.otp,
      page: () => OTPVerifyPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.otpSuccess,
      page: () => OTPSuccessPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.reset,
      page: () => ResetPasswordPage(),
      binding: AuthBinding(),
    ),
  ];
}
