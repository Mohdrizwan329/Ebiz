// lib/presentation/controllers/payment_success_controller.dart

import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PaymentSuccessController extends GetxController {
  final amount = 999.obs;
  final refNumber = "123454230012".obs;
  final paymentMethod = "Credit Card".obs;
  final senderName = "Ebiz Card".obs;
  final paymentTime = "".obs;

  @override
  void onInit() {
    super.onInit();
    paymentTime.value = DateFormat(
      'dd-MM-yyyy, HH:mm:ss',
    ).format(DateTime.now());
  }
}
