import 'package:get/get.dart';

class ViewDetailsController extends GetxController {
  final RxString userName = 'Abhishek Singh'.obs;
  final RxString companyName = 'Deloitte'.obs;
  final RxString cardName = 'Elite Pro'.obs;
  final RxString cardType = 'Platinum'.obs;
  final RxString aadhar = '1234 5678 1234 1234'.obs;
  final RxString pan = 'DEY24242665'.obs;

  final RxBool isPlatinumAccount = false.obs;
}
