import 'package:ebiz/presentation/controllers/card%20controller/buy_card_controller.dart';
import 'package:ebiz/presentation/controllers/card%20controller/saved_card_controller.dart';
import 'package:ebiz/presentation/controllers/card%20controller/shared_card_controller.dart';
import 'package:ebiz/presentation/controllers/contact%20controller/contact_list_controller.dart';
import 'package:ebiz/presentation/controllers/home%20controller/home_controller.dart';
import 'package:ebiz/presentation/controllers/menu%20controller/menu_change_password_controller.dart';
import 'package:ebiz/presentation/controllers/payment%20controller/payment_method_controller.dart';
import 'package:ebiz/presentation/controllers/profile%20controller/add_profile_details_controller.dart';
import 'package:ebiz/presentation/controllers/profile%20controller/view_profile_details_controller.dart';
import 'package:get/get.dart';
import 'package:ebiz/presentation/controllers/login%20controller/login_controller.dart';
import 'package:ebiz/presentation/controllers/login%20controller/register_controller.dart';
import 'package:ebiz/presentation/controllers/login%20controller/otp_controller.dart';
import 'package:ebiz/presentation/controllers/login%20controller/reset_password_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    /// login
    Get.lazyPut(() => LoginController());
    Get.lazyPut(() => RegisterController());
    Get.lazyPut(() => OTPController());
    Get.lazyPut(() => ResetPasswordController());

    /// home
    Get.lazyPut(() => HomeController());

    /// contact
    // Get.lazyPut(() => ContactListController());

    /// card
    Get.lazyPut(() => SavedCardController());
    Get.lazyPut(() => SharedCardController());
    Get.lazyPut(() => BuyCardController());

    /// menu
    Get.lazyPut(() => MenuChangePasswordController());

    /// profile
    Get.lazyPut(() => AddDetailsController());
    Get.lazyPut(() => ViewDetailsController());

    /// payment
    Get.lazyPut(() => PaymentMethodController());
  }
}
