import 'package:get/get.dart';

class BuyCardController extends GetxController {
  var selectedType = 'Silver'.obs;
  var selectedCardDropdown = RxnString();
  var isCustomDesign = false.obs;
  final isPlatinumAccount = false.obs;

  final cardTypes = ['Silver', 'Gold', 'Platinum'];

  final cardImages = {
    'Silver': List.filled(5, 'assets/card/Save Card Back Image.png'),
    'Gold': List.filled(5, 'assets/card/Save Card Back Image.png'),
    'Platinum': List.filled(5, 'assets/card/Save Card Back Image.png'),
  };

  void setSelectedType(String type) => selectedType.value = type;

  void setDropdownValue(String? val) => selectedCardDropdown.value = val;

  void setCustomDesign(bool value) => isCustomDesign.value = value;
}
