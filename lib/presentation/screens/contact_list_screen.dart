import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:contacts_service/contacts_service.dart';

class ContactScreen extends StatefulWidget {
  @override
  _ContactScreenState createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  List<Contact> contacts = [];

  @override
  void initState() {
    super.initState();
    requestPermissionAndLoadContacts();
  }

  Future<void> requestPermissionAndLoadContacts() async {
    var status = await Permission.contacts.status;

    if (status.isGranted) {
      _loadContacts();
    } else {
      final newStatus = await Permission.contacts.request();
      if (newStatus.isGranted) {
        _loadContacts();
      } else {
        _showPermissionError();
      }
    }
  }

  void _showPermissionError() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Permission Denied"),
        content: Text("Enable contact access from settings."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: Text("Open Settings"),
          ),
        ],
      ),
    );
  }

  Future<void> _loadContacts() async {
    Iterable<Contact> result = await ContactsService.getContacts(
      withThumbnails: false,
    );
    setState(() => contacts = result.toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contacts')),
      body: contacts.isEmpty
          ? Center(child: Text("No contacts or permission not granted"))
          : ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (_, index) {
                final c = contacts[index];
                return ListTile(
                  title: Text(c.displayName ?? "No Name"),
                  subtitle: Text(
                    c.phones?.isNotEmpty == true
                        ? c.phones!.first.value!
                        : "No Phone",
                  ),
                );
              },
            ),
    );
  }
}
