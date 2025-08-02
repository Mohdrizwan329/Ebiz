import 'dart:async';
import 'package:ebiz/core/themes/const_colors.dart';

import 'package:ebiz/presentation/controllers/login%20controller/register_controller.dart';
import 'package:ebiz/presentation/screens/login/LoginPage.dart';
import 'package:ebiz/presentation/screens/login/register_page.dart';
import 'package:ebiz/presentation/widgets/custom_rounded_button.dart';
import 'package:ebiz/presentation/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rounded_loading_button_plus/rounded_loading_button.dart';

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rounded_loading_button_plus/rounded_loading_button.dart';

import 'package:ebiz/presentation/controllers/login%20controller/register_controller.dart';
import 'register_page.dart';

class ResetPasswordPage extends StatefulWidget {
  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final RegisterController controller = Get.put(RegisterController());
  final RoundedLoadingButtonController _loginController =
      RoundedLoadingButtonController();

  @override
  void initState() {
    super.initState();
    _loginController.stateStream.listen((state) {
      debugPrint("Login Button State: $state");
    });
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final width = media.width;
    final height = media.height;

    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.035,
          ), // ~13 on standard width
          child: Column(
            children: [
              SizedBox(height: height * 0.08), // ~62 on 800 height

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.065,
                ), // ~26-27
                child: SizedBox(
                  height: height * 0.44, // ~351 on 800
                  width: width,
                  child: Image.asset(
                    "assets/images/Reset Password Image.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              SizedBox(height: height * 0.045), // ~36

              Obx(
                () => Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(
                        height: height * 0.06, // ~47
                        width: width,
                        child: CustomTextFormField(
                          keyboardType: TextInputType.text,

                          controller: controller.passwordController,
                          hintText: "Eibz ID/Number",
                          obscureText: controller.isPasswordHidden.value,
                          toggleVisibility: controller.togglePasswordVisibility,
                          showSuffixIcon: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Eibz ID/Number cannot be empty';
                            } else if (value.length < 6) {
                              return 'Eibz ID/Number must be at least 6 characters';
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: height * 0.03),

                      SizedBox(
                        height: height * 0.06,
                        width: width,
                        child: CustomTextFormField(
                          keyboardType: TextInputType.text,

                          controller: controller.passwordController,
                          hintText: "New Password",
                          obscureText: controller.isPasswordHidden.value,
                          toggleVisibility: controller.togglePasswordVisibility,
                          showSuffixIcon: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'New Password cannot be empty';
                            } else if (value.length < 6) {
                              return 'New Password must be at least 6 characters';
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: height * 0.03),

                      SizedBox(
                        height: height * 0.06,
                        width: width,
                        child: CustomTextFormField(
                          keyboardType: TextInputType.text,

                          controller: controller.passwordController,
                          hintText: "Confirm Password",
                          obscureText: controller.isPasswordHidden.value,
                          toggleVisibility: controller.togglePasswordVisibility,
                          showSuffixIcon: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Confirm Password cannot be empty';
                            } else if (value.length < 6) {
                              return 'Password must be at least 6 characters';
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: height * 0.11), // ~91

                      SizedBox(
                        height: height * 0.055, // ~45
                        width: width / 2.3,
                        child: CustomRoundedLoadingButton(
                          controller: _loginController,
                          text: "Submit",
                          onPressed: () {
                            // if (_formKey.currentState!.validate()) {
                            Get.offAll(() => LoginPage());
                            print("Form valid, submitting...");
                            // } else {
                            Future.delayed(const Duration(seconds: 3), () {
                              _loginController.reset();
                            });
                            // }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: height * 0.04),
            ],
          ),
        ),
      ),
    );
  }
}
