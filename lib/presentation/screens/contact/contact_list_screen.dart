import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/screens/card/buy_card_page.dart';
import 'package:ebiz/presentation/screens/home/home_page.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:ebiz/presentation/widgets/custom_searchbox.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactListPage extends StatefulWidget {
  const ContactListPage({super.key});

  @override
  State<ContactListPage> createState() => _ContactListPageState();
}

class _ContactListPageState extends State<ContactListPage> {
  int _selectedIndex = 0;

  Map<String, List<Contact>> groupedContacts = {};
  List<String> alphabet = [];
  bool permissionDenied = false;
  final ScrollController _scrollController = ScrollController();
  final Map<String, GlobalKey> _keys = {};
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchContacts();
  }

  Future<void> _fetchContacts() async {
    var status = await Permission.contacts.status;
    if (!status.isGranted) status = await Permission.contacts.request();

    if (status.isGranted) {
      final contacts = await FlutterContacts.getContacts(withProperties: true);
      contacts.sort((a, b) => a.displayName.compareTo(b.displayName));
      _groupContacts(contacts);
      setState(() => permissionDenied = false);
    } else {
      setState(() => permissionDenied = true);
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
    groupedContacts = {for (var k in sortedKeys) k: map[k]!};
    alphabet = groupedContacts.keys.toList();
    for (var key in alphabet) {
      _keys[key] = GlobalKey();
    }
  }

  void _scrollToSection(String letter) {
    final key = _keys[letter];
    if (key?.currentContext != null) {
      Scrollable.ensureVisible(
        key!.currentContext!,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      appBar: _buildAppBar(),
      body: permissionDenied
          ? const Center(child: Text('Permission denied'))
          : groupedContacts.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                ListView.builder(
                  controller: _scrollController,
                  itemCount: alphabet.length,
                  itemBuilder: (context, index) {
                    final letter = alphabet[index];
                    final contacts = groupedContacts[letter]!;
                    return _buildGroup(letter, contacts);
                  },
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    // width: 30,
                    color: ConstColors.textColorWhit,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: alphabet.map((letter) {
                        return GestureDetector(
                          onTap: () => _scrollToSection(letter),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2),
                            child: Text(
                              letter,
                              style: ConstStyle.contectfieldTextColor,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
      // bottomNavigationBar: CustomBottomNavigationBar(
      //   currentIndex: _selectedIndex,
      //   onTap: (index) {
      //     setState(() {
      //       _selectedIndex = index;
      //     });
      //   },
      // ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      leading: IconButton(
        onPressed: () {
          Get.offAll(() => HomePage());

          // Get.offAll(() => HomePage());
        },
        icon: Icon(
          Icons.arrow_back_ios_new,
          color: ConstColors.textColor,
          size: 22,
        ),
      ),
      actions: const [Icon(Icons.add, color: ConstColors.textColor)],
      elevation: 0,
      backgroundColor: ConstColors.backgroundColorWhite,
      centerTitle: true,
      title: const Text('Contact', style: ConstStyle.otpPageText),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: CustomSearchBox(
            controller: searchController,
            hintText: "Search......",
            onChanged: (val) {
              print("Searching: \$val");
            },
          ),
        ),
      ),
    );
  }

  Widget _buildGroup(String letter, List<Contact> contacts) {
    return Column(
      key: _keys[letter],
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          color: ConstColors.cardBorderColor,
          child: Text(letter, style: ConstStyle.cardTextStyle),
        ),
        SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),

        ...contacts.map(
          (contact) => ListTile(
            leading: const CircleAvatar(
              radius: 27,
              backgroundColor: ConstColors.textFieldBorderColor,
              backgroundImage: AssetImage("assets/images/Profile Image.png"),
            ),
            title: Text(contact.displayName, style: ConstStyle.homeHeading2),
            subtitle: Text(
              contact.phones.isNotEmpty
                  ? contact.phones.first.number
                  : '(No number)',
              style: ConstStyle.textfieldTextColor,
            ),
          ),
        ),
      ],
    );
  }
}
