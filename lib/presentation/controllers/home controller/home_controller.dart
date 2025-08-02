import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  var selectedIndex = 0.obs;
  final searchController = TextEditingController();

  void onItemTapped(int index) {
    selectedIndex.value = index;
  }

  void onSearchChanged(String value) {
    // You can add filtering or search logic here.
    print("Searching: $value");
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
