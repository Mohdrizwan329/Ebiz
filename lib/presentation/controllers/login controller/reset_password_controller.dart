import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordController extends GetxController {
  // TextEditingControllers for form fields
  final emailController = TextEditingController();
  final newPassController = TextEditingController();
  final confirmPassController = TextEditingController();

  // Reactive loading state
  var isLoading = false.obs;

  // Handle password reset logic
  void resetPassword() {
    final email = emailController.text.trim();
    final newPassword = newPassController.text.trim();
    final confirmPassword = confirmPassController.text.trim();

    if (email.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty) {
      Get.snackbar("Error", "All fields are required");
      return;
    }

    if (!GetUtils.isEmail(email)) {
      Get.snackbar("Error", "Invalid email format");
      return;
    }

    if (newPassword.length < 6) {
      Get.snackbar("Error", "Password must be at least 6 characters");
      return;
    }

    if (newPassword != confirmPassword) {
      Get.snackbar("Error", "Passwords do not match");
      return;
    }

    isLoading.value = true;

    // Simulate API call delay (replace with real usecase)
    Future.delayed(Duration(seconds: 2), () {
      isLoading.value = false;
      Get.snackbar("Success", "Password reset successful!");
      Get.offAllNamed('/login'); // Navigate to login or use AppRoutes.login
    });
  }

  // Dispose controllers
  @override
  void onClose() {
    emailController.dispose();
    newPassController.dispose();
    confirmPassController.dispose();
    super.onClose();
  }
}
