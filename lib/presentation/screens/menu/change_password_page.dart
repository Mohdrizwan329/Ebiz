import 'dart:async';

import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/controllers/menu%20controller/menu_change_password_controller.dart';
import 'package:ebiz/presentation/controllers/profile%20controller/change_password_controller.dart';
import 'package:ebiz/presentation/controllers/login%20controller/register_controller.dart';
import 'package:ebiz/presentation/screens/home/home_page.dart';
import 'package:ebiz/presentation/screens/menu/menu_page.dart';
import 'package:ebiz/presentation/widgets/custom_dropdown_form_field.dart';
import 'package:ebiz/presentation/widgets/custom_rounded_button.dart';
import 'package:ebiz/presentation/widgets/custom_text_form_field.dart';
import 'package:ebiz/routes/app_routes.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rounded_loading_button_plus/rounded_loading_button.dart';

class ChangePasswordPage extends StatefulWidget {
  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? selectedValue;
  final controller = Get.find<MenuChangePasswordController>();

  final RoundedLoadingButtonController _loginController =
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

  @override
  void initState() {
    super.initState();
    _loginController.stateStream.listen((state) {
      debugPrint("Login Button State: $state");
    });
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      appBar: AppBar(
        backgroundColor: ConstColors.backgroundColorWhite,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Get.offAll(() => HomePage());
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: ConstColors.textColor,
            size: 22,
          ),
        ),
        title: Text('Change Password', style: ConstStyle.otpPageText),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(SizeConfig.getProportionateScreenWidth(13)),
          child: Column(
            children: [
              SizedBox(height: SizeConfig.getProportionateScreenHeight(45)),

              Obx(
                () => Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(
                        height: SizeConfig.getProportionateScreenHeight(22),
                      ),

                      // Password Field
                      SizedBox(
                        height: SizeConfig.getProportionateScreenHeight(47),
                        width: double.infinity,
                        child: CustomTextFormField(
                          keyboardType: TextInputType.text,

                          controller: controller.newPasswordController,
                          hintText: "New Password",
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
                        height: SizeConfig.getProportionateScreenHeight(34),
                      ),

                      // Confirm Password Field
                      SizedBox(
                        height: SizeConfig.getProportionateScreenHeight(47),
                        width: double.infinity,
                        child: CustomTextFormField(
                          keyboardType: TextInputType.text,

                          controller: controller.confirmPasswordController,
                          hintText: "Confirm Password",
                          obscureText: controller.isConfirmPasswordHidden.value,
                          toggleVisibility:
                              controller.toggleConfirmPasswordVisibility,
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
                        height: SizeConfig.getProportionateScreenHeight(400),
                      ),

                      // Submit Button
                      SizedBox(
                        height: SizeConfig.getProportionateScreenHeight(47),
                        width: SizeConfig.getProportionateScreenWidth(160),
                        child: CustomRoundedLoadingButton(
                          controller: _loginController,
                          text: "Submit",
                          onPressed: () {
                            // if (_formKey.currentState!.validate()) {
                            _onButtonPressed(_loginController);
                            print("Form valid, submitting...");
                            // }
                          },
                        ),
                      ),

                      // Login Text
                      SizedBox(
                        height: SizeConfig.getProportionateScreenHeight(20),
                      ),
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
