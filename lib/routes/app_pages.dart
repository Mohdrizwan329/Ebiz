import 'package:ebiz/presentation/screens/add%20profile%20details/add_details_page.dart';
import 'package:ebiz/presentation/screens/add%20profile%20details/view_details_page.dart';
import 'package:ebiz/presentation/screens/card/buy_card_page.dart';
import 'package:ebiz/presentation/screens/card/saved_card_screen.dart';
import 'package:ebiz/presentation/screens/card/shared_card_screen.dart';
import 'package:ebiz/presentation/screens/contact/contact_list_screen.dart';
import 'package:ebiz/presentation/screens/help/about_ebizcard_page.dart';
import 'package:ebiz/presentation/screens/help/help_support_page.dart';
import 'package:ebiz/presentation/screens/help/privacy_policy_page.dart';
import 'package:ebiz/presentation/screens/home/home_page.dart';
import 'package:ebiz/presentation/screens/login/LoginPage.dart';
import 'package:ebiz/data/repositories/auth_binding.dart';
import 'package:ebiz/presentation/screens/menu/change_password_page.dart';
import 'package:ebiz/presentation/screens/menu/menu_page.dart';
import 'package:ebiz/presentation/screens/otp/otp_success_page.dart';
import 'package:ebiz/presentation/screens/otp/otp_verify_page.dart';
import 'package:ebiz/presentation/screens/login/register_page.dart';
import 'package:ebiz/presentation/screens/login/reset_password_page.dart';
import 'package:ebiz/presentation/screens/login/splash_page.dart';
import 'package:ebiz/presentation/screens/payment/payment_method_page.dart';
import 'package:ebiz/presentation/screens/payment/payment_page.dart';
import 'package:ebiz/presentation/screens/payment/payment_success_invoice_page.dart';
import 'package:ebiz/presentation/screens/profile/profile_screen.dart';
import 'package:get/get.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    // 1
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashScreen(),
      binding: AuthBinding(),
    ),
    // 2
    GetPage(
      name: AppRoutes.login,
      page: () => LoginPage(),
      binding: AuthBinding(),
    ),
    // 3
    GetPage(
      name: AppRoutes.register,
      page: () => RegisterPage(),
      binding: AuthBinding(),
    ),
    // 4
    GetPage(
      name: AppRoutes.otp,
      page: () => OTPVerifyPage(),
      binding: AuthBinding(),
    ),
    // 5
    GetPage(
      name: AppRoutes.otpSuccess,
      page: () => OTPSuccessPage(),
      binding: AuthBinding(),
    ),
    // 6
    GetPage(
      name: AppRoutes.reset,
      page: () => ResetPasswordPage(),
      binding: AuthBinding(),
    ),
    // 7
    GetPage(
      name: AppRoutes.homepage,
      page: () => HomePage(),
      binding: AuthBinding(),
    ),
    // 8
    GetPage(
      name: AppRoutes.contactpage,
      page: () => ContactListPage(),
      binding: AuthBinding(),
    ),
    // 9
    GetPage(
      name: AppRoutes.SavedCardScreen,
      page: () => SavedCardScreen(),
      binding: AuthBinding(),
    ),
    // 10
    GetPage(
      name: AppRoutes.SharedCardScreen,
      page: () => SharedCardScreen(),
      binding: AuthBinding(),
    ),
    // 11
    GetPage(
      name: AppRoutes.ProfileScreen,
      page: () => ProfileScreen(),
      binding: AuthBinding(),
    ),
    // 12
    GetPage(
      name: AppRoutes.MenuScreen,
      page: () => MenuScreen(),
      binding: AuthBinding(),
    ),
    // 13
    GetPage(
      name: AppRoutes.ChangePasswordPage,
      page: () => ChangePasswordPage(),
      binding: AuthBinding(),
    ),
    // 14
    GetPage(
      name: AppRoutes.HelpSupportScreen,
      page: () => HelpSupportScreen(),
      binding: AuthBinding(),
    ),
    // 15
    GetPage(
      name: AppRoutes.PrivacyPolicyScreen,
      page: () => PrivacyPolicyScreen(),
      binding: AuthBinding(),
    ),
    // 16
    GetPage(
      name: AppRoutes.AboutEbizCardScreen,
      page: () => AboutEbizCardScreen(),
      binding: AuthBinding(),
    ),
    // 17
    GetPage(
      name: AppRoutes.AddDetailsPage,
      page: () => AddDetailsPage(),
      binding: AuthBinding(),
    ),
    // 18
    GetPage(
      name: AppRoutes.ViewDetailsScreen,
      page: () => ViewDetailsScreen(),
      binding: AuthBinding(),
    ),
    // 19
    GetPage(
      name: AppRoutes.BuyCardScreen,
      page: () => BuyCardScreen(),
      binding: AuthBinding(),
    ),
    // 20
    GetPage(
      name: AppRoutes.PaymentMethodScreen,
      page: () => PaymentMethodScreen(),
      binding: AuthBinding(),
    ),
    // 21
    GetPage(
      name: AppRoutes.PaymentOptionPage,
      page: () => PaymentOptionPage(),
      binding: AuthBinding(),
    ),
    // 22
    GetPage(
      name: AppRoutes.PaymentSuccessInvoiceScreen,
      page: () => PaymentSuccessInvoiceScreen(),
      binding: AuthBinding(),
    ),
  ];
}
