// import 'package:ebiz/core/constants/const_colors.dart';
// import 'package:ebiz/core/constants/const_style.dart';
// import 'package:ebiz/core/widgets/custom_otp_field.dart';
// import 'package:ebiz/core/widgets/custom_loading_utton.dart';
// import 'package:ebiz/presentation/views/login/reset_password.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:rounded_loading_button_plus/rounded_loading_button.dart';
// import '../../controllers/otp_controller.dart';

// class OTPVerifyWithPasswordPage extends StatefulWidget {
//   @override
//   State<OTPVerifyWithPasswordPage> createState() =>
//       _OTPVerifyWithPasswordPageState();
// }

// class _OTPVerifyWithPasswordPageState extends State<OTPVerifyWithPasswordPage> {
//   final controller = Get.put(OTPController());
//   final RoundedLoadingButtonController _btnController =
//       RoundedLoadingButtonController();

//   final List<TextEditingController> _controllers = List.generate(
//     6,
//     (_) => TextEditingController(),
//   );
//   final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

//   @override
//   void dispose() {
//     for (var c in _controllers) {
//       c.dispose();
//     }
//     for (var f in _focusNodes) {
//       f.dispose();
//     }
//     super.dispose();
//   }

//   void _submitOtp() {
//     final otp = _controllers.map((e) => e.text).join();
//     print("Entered OTP: $otp");
//     // You can also validate or send to server
//   }

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;

//     return Scaffold(
//       backgroundColor: ConstColors.backgroundColorWhite,
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
//         child: Column(
//           children: [
//             SizedBox(height: size.height * 0.05),

//             /// OTP Image
//             Image.asset(
//               'assets/images/Otp Image.png',
//               height: size.height * 0.4,
//               width: size.width * 0.9,
//               fit: BoxFit.cover,
//             ),
//             SizedBox(height: size.height * 0.015),

//             /// Instruction Text
//             Text(
//               "We will send you OTP via email to continue.",
//               textAlign: TextAlign.center,
//               style: ConstStyle.otpTextStyle,
//             ),
//             SizedBox(height: size.height * 0.04),

//             /// OTP Boxes
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: List.generate(6, (index) {
//                 return Padding(
//                   padding: EdgeInsets.symmetric(horizontal: size.width * 0.01),
//                   child: CustomOtpBox(
//                     controller: _controllers[index],
//                     focusNode: _focusNodes[index],
//                     nextFocus: index < 5 ? _focusNodes[index + 1] : null,
//                     onChanged: (val) {
//                       if (index == 5 && val.isNotEmpty) {
//                         _submitOtp();
//                       }
//                     },
//                   ),
//                 );
//               }),
//             ),

//             SizedBox(height: size.height * 0.025),

//             /// Resend Code + Timer
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   RichText(
//                     text: TextSpan(
//                       text: "Didn't get it? ",
//                       style: ConstStyle.textStyle2,
//                       children: [
//                         TextSpan(
//                           text: "Resend code",
//                           style: ConstStyle.loginStyle,
//                           recognizer: TapGestureRecognizer()
//                             ..onTap = controller.resendOtp,
//                         ),
//                       ],
//                     ),
//                   ),
//                   Obx(
//                     () => Text(
//                       "${controller.timer} sec",
//                       style: ConstStyle.textStyle2,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             SizedBox(height: size.height * 0.1),

//             /// Verify OTP Button
//             SizedBox(
//               height: size.height * 0.06,
//               width: size.width * 0.5,
//               child: CustomRoundedLoadingButton(
//                 controller: _btnController,
//                 text: "Verify OTP",
//                 onPressed: () {
//                   _submitOtp();
//                   Get.offAll(() => ResetPasswordPage());
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/presentation/controllers/login%20controller/otp_controller.dart';
import 'package:ebiz/presentation/screens/home/home_page.dart';
import 'package:ebiz/presentation/screens/login/reset_password_page.dart';
import 'package:ebiz/presentation/widgets/custom_otp_box.dart';
import 'package:ebiz/presentation/widgets/custom_rounded_button.dart';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rounded_loading_button_plus/rounded_loading_button.dart';

class OTPVerifyWithPasswordPage extends StatefulWidget {
  @override
  State<OTPVerifyWithPasswordPage> createState() =>
      _OTPVerifyWithPasswordPageState();
}

class _OTPVerifyWithPasswordPageState extends State<OTPVerifyWithPasswordPage> {
  final controller = Get.put(OTPController());
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final RoundedLoadingButtonController _btnController =
      RoundedLoadingButtonController();
  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _submitOtp() {
    final otp = _controllers.map((e) => e.text).join();
    print("Entered OTP: $otp");
    // Add OTP validation or server submission here
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: media.width * 0.05),
          child: Column(
            children: [
              SizedBox(height: media.height * 0.04),
              Image.asset(
                'assets/images/Otp Image.png',
                height: media.height * 0.35,
                width: media.width,
                fit: BoxFit.cover,
              ),
              SizedBox(height: media.height * 0.02),
              Text(
                "We will send you OTP via email to continue.",
                textAlign: TextAlign.center,
                style: ConstStyle.otpPageText,
              ),
              SizedBox(height: media.height * 0.04),

              /// OTP Boxes
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(6, (index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: media.width * 0.01,
                    ),
                    child: CustomOtpBox(
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],
                      nextFocus: index < 5 ? _focusNodes[index + 1] : null,
                      onChanged: (val) {
                        if (index == 5 && val.isNotEmpty) {
                          _submitOtp();
                        }
                      },
                    ),
                  );
                }),
              ),

              SizedBox(height: media.height * 0.025),

              /// Resend + Timer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: TextSpan(
                      text: "Didn't get it ? ",
                      style: ConstStyle.smallText1,
                      children: [
                        TextSpan(
                          text: "Resend code",
                          style: ConstStyle.smallText2,
                          recognizer: TapGestureRecognizer()
                            ..onTap = controller.resendOtp,
                        ),
                      ],
                    ),
                  ),
                  Obx(
                    () => Text(
                      "${controller.timer} sec",
                      style: ConstStyle.smallText1,
                    ),
                  ),
                ],
              ),

              Spacer(),

              /// Verify OTP Button
              SizedBox(
                height: media.height * 0.06,
                width: media.width * 0.5,
                child: CustomRoundedLoadingButton(
                  controller: _btnController,
                  text: "Verify OTP",
                  onPressed: () {
                    Get.offAll(() => HomeScreen());
                    print("Form valid, submitting...");
                  },
                ),
              ),

              SizedBox(height: media.height * 0.04),
            ],
          ),
        ),
      ),
    );
  }
}
