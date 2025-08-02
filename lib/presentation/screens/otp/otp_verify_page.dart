import 'dart:async';
import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/presentation/controllers/login%20controller/otp_controller.dart';
import 'package:ebiz/presentation/screens/otp/otp_success_page.dart';
import 'package:ebiz/presentation/screens/otp/otp_verify_with_password_page.dart';
import 'package:ebiz/presentation/widgets/custom_otp_box.dart';
import 'package:ebiz/presentation/widgets/custom_rounded_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rounded_loading_button_plus/rounded_loading_button.dart';

import 'package:ebiz/core/utils/size_config.dart';

class OTPVerifyPage extends StatefulWidget {
  @override
  State<OTPVerifyPage> createState() => _OTPVerifyPageState();
}

class _OTPVerifyPageState extends State<OTPVerifyPage> {
  final controller = Get.find<OTPController>();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final RoundedLoadingButtonController _OTPController =
      RoundedLoadingButtonController();
  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  void _onButtonPressed(
    RoundedLoadingButtonController controller, {
    bool shouldFail = false,
  }) {
    Timer(const Duration(seconds: 2), () {
      if (shouldFail) {
        controller.error();
      } else {
        controller.success();
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _OTPController.stateStream.listen((state) {
      debugPrint("OTP Button State: $state");
    });
  }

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
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // 👈 Responsive scaling init

    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      body: Padding(
        padding: EdgeInsets.all(SizeConfig.getProportionateScreenWidth(13)),
        child: Column(
          children: [
            SizedBox(height: SizeConfig.getProportionateScreenHeight(45)),

            Image.asset(
              'assets/images/Otp Image.png',
              height: SizeConfig.getProportionateScreenHeight(354),
              width: SizeConfig.getProportionateScreenWidth(394),
              fit: BoxFit.cover,
            ),

            SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),

            Text(
              "We will send you OTP via email to continue.",
              textAlign: TextAlign.center,
              style: ConstStyle.otpPageText,
            ),

            SizedBox(height: SizeConfig.getProportionateScreenHeight(36)),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(6, (index) {
                return Padding(
                  padding: EdgeInsets.only(
                    left: SizeConfig.getProportionateScreenWidth(0),
                    right: SizeConfig.getProportionateScreenWidth(0),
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

            SizedBox(height: SizeConfig.getProportionateScreenHeight(20)),

            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.getProportionateScreenWidth(13),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: TextSpan(
                      text: "Don't Get it ? ",
                      style: ConstStyle.smallText1,
                      children: [
                        TextSpan(
                          text: "Resend code",
                          style: ConstStyle.smallText2,
                          recognizer: TapGestureRecognizer()..onTap = () {},
                        ),
                      ],
                    ),
                  ),
                  Text("60 sec", style: ConstStyle.smallText1),
                ],
              ),
            ),

            SizedBox(height: SizeConfig.getProportionateScreenHeight(92)),

            SizedBox(
              height: SizeConfig.getProportionateScreenHeight(47),
              width: SizeConfig.screenWidth / 2.3,
              child: CustomRoundedLoadingButton(
                controller: _OTPController,
                text: "Verify OTP",
                onPressed: () {
                  //  if (_formKey.currentState!.validate()) {
                  Get.offAll(() => OTPSuccessPage());
                  //   print("Form valid, submitting...");
                  // } else {
                  //   Future.delayed(const Duration(seconds: 3), () {
                  //     _loginController.reset();
                  //   });
                  // }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
