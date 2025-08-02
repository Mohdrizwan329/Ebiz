import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MenuChangePasswordController extends GetxController {
  // TextEditingControllers for input fields
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  // Reactive booleans for password visibility toggles
  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;

  /// Toggle visibility for new password field
  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  /// Toggle visibility for confirm password field
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  /// Password validation logic (optional utility)
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password cannot be empty';
    } else if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
