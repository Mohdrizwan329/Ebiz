import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddDetailsController extends GetxController {
  final nameController = TextEditingController();
  final companyController = TextEditingController();
  final aadharController = TextEditingController();
  final panController = TextEditingController();

  final selectedCard = ''.obs;
  final selectedCardType = ''.obs;

  final formKey = GlobalKey<FormState>();

  @override
  void onClose() {
    nameController.dispose();
    companyController.dispose();
    aadharController.dispose();
    panController.dispose();
    super.onClose();
  }

  bool validateForm() {
    return formKey.currentState?.validate() ?? false;
  }
}
