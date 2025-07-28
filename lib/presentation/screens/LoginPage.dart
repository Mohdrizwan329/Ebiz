import 'dart:async';
import 'package:ebiz/core/const_colors.dart';
import 'package:ebiz/core/const_style.dart';
import 'package:ebiz/presentation/controllers/login_controller.dart';
import 'package:ebiz/presentation/screens/contact_list_screen.dart';
import 'package:ebiz/presentation/screens/contect_card.dart';
import 'package:ebiz/presentation/screens/otp_verify_page.dart';
import 'package:ebiz/presentation/screens/reset_password_page.dart';
import 'package:ebiz/presentation/screens/shared_card_screen.dart';
import 'package:ebiz/presentation/widgets/custom_rounded_button.dart';
import 'package:ebiz/presentation/widgets/custom_text_form_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rounded_loading_button_plus/rounded_loading_button.dart';

import 'package:ebiz/routes/app_routes.dart';
import 'package:ebiz/core/utils/size_config.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final LoginController controller = Get.put(LoginController());
  final RoundedLoadingButtonController _loginController =
      RoundedLoadingButtonController();
  final RoundedLoadingButtonController _registerController =
      RoundedLoadingButtonController();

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

  void _resetAllButtons() {
    _loginController.reset();
    _registerController.reset();
  }

  @override
  void initState() {
    super.initState();
    _loginController.stateStream.listen((state) {
      debugPrint("Login Button State: $state");
    });
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // 👈 Initialize screen size

    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(SizeConfig.getProportionateScreenWidth(13)),
          child: Column(
            children: [
              SizedBox(height: SizeConfig.getProportionateScreenHeight(27)),
              Image.asset(
                "assets/images/Login Image.png",
                height: SizeConfig.getProportionateScreenHeight(419),
                width: SizeConfig.screenWidth,
              ),
              Obx(
                () => Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(
                        height: SizeConfig.getProportionateScreenHeight(47),
                        width: SizeConfig.screenWidth,
                        child: CustomTextFormField(
                          controller: controller.emailController,
                          hintText: "Email",
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Email cannot be empty';
                            } else if (!value.contains('@')) {
                              return 'Please enter a valid email';
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(
                        height: SizeConfig.getProportionateScreenHeight(35),
                      ),
                      SizedBox(
                        height: SizeConfig.getProportionateScreenHeight(47),
                        width: SizeConfig.screenWidth,
                        child: CustomTextFormField(
                          controller: controller.passwordController,
                          hintText: "Password",
                          obscureText: controller.isPasswordHidden.value,
                          toggleVisibility: controller.togglePasswordVisibility,
                          showSuffixIcon: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Password cannot be empty';
                            } else if (value.length < 6) {
                              return 'Password must be at least 6 characters';
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(
                        height: SizeConfig.getProportionateScreenHeight(5),
                      ),

                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            Get.offAll(() => ContactScreen());
                          },
                          child: Text(
                            "Forgot Password",
                            style: ConstStyle.smallText,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: SizeConfig.getProportionateScreenHeight(32),
                      ),
                      SizedBox(
                        height: SizeConfig.getProportionateScreenHeight(47),
                        width: SizeConfig.screenWidth / 2.5,
                        child: CustomRoundedLoadingButton(
                          controller: _loginController,
                          text: "Login",
                          onPressed: () {
                            // if (_formKey.currentState!.validate()) {
                            Get.offAll(() => OTPVerifyPage());
                            print("Form valid, submitting...");
                            // }
                          },
                        ),
                      ),

                      SizedBox(
                        height: SizeConfig.getProportionateScreenHeight(45),
                      ),
                      RichText(
                        text: TextSpan(
                          text: "Don't have an account ? ",
                          style: ConstStyle.smallText,

                          children: [
                            TextSpan(
                              text: "Register",
                              style: ConstStyle.smallText2,

                              recognizer: TapGestureRecognizer()
                                ..onTap = () => Get.toNamed(AppRoutes.register),
                            ),
                          ],
                        ),
                      ),

                      // RichText(
                      //   text: TextSpan(
                      //     text: "Don't have an account ? ",
                      //     children: [
                      //       TextSpan(
                      //         text: "Register",
                      //         // style: ConstStyle.loginStyle,
                      //         recognizer: TapGestureRecognizer()
                      //           ..onTap = () => Get.toNamed(AppRoutes.register),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
