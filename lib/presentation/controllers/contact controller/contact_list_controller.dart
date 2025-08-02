import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactListController extends GetxController {
  var groupedContacts = <String, List<Contact>>{}.obs;
  var alphabet = <String>[].obs;
  var permissionDenied = false.obs;

  final searchText = ''.obs;

  Future<void> fetchContacts() async {
    var status = await Permission.contacts.status;
    if (!status.isGranted) status = await Permission.contacts.request();

    if (status.isGranted) {
      final contacts = await FlutterContacts.getContacts(withProperties: true);
      contacts.sort((a, b) => a.displayName.compareTo(b.displayName));
      _groupContacts(contacts);
      permissionDenied.value = false;
    } else {
      permissionDenied.value = true;
    }
  }

  void _groupContacts(List<Contact> contacts) {
    final map = <String, List<Contact>>{};
    for (final contact in contacts) {
      String firstLetter = contact.displayName.isNotEmpty
          ? contact.displayName[0].toUpperCase()
          : "#";
      if (!RegExp(r'^[A-Z]$').hasMatch(firstLetter)) {
        firstLetter = "#";
      }
      map.putIfAbsent(firstLetter, () => []).add(contact);
    }

    final sortedKeys = map.keys.toList()..sort();
    groupedContacts.value = {for (var k in sortedKeys) k: map[k]!};
    alphabet.value = sortedKeys;
  }

  void onSearchChanged(String value) {
    searchText.value = value;
  }
}
