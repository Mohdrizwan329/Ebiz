import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PaymentMethodController extends GetxController {
  final cardNumberController = TextEditingController();
  final companyNameController = TextEditingController();
  final expiryDateController = TextEditingController();

  var selectedIndex = 0.obs;

  void setIndex(int index) {
    selectedIndex.value = index;
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      expiryDateController.text = DateFormat('dd/MM/yyyy').format(pickedDate);
    }
  }

  @override
  void onClose() {
    cardNumberController.dispose();
    companyNameController.dispose();
    expiryDateController.dispose();
    super.onClose();
  }
}
