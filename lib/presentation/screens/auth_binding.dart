import 'package:get/get.dart';
import 'package:ebiz/presentation/controllers/login_controller.dart';
import 'package:ebiz/presentation/controllers/register_controller.dart';
import 'package:ebiz/presentation/controllers/otp_controller.dart';
import 'package:ebiz/presentation/controllers/reset_password_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController());
    Get.lazyPut(() => RegisterController());
    Get.lazyPut(() => OTPController());
    Get.lazyPut(() => ResetPasswordController());
  }
}
