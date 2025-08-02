import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/presentation/screens/help/about_ebizcard_page.dart';
import 'package:ebiz/presentation/screens/help/help_support_page.dart';
import 'package:ebiz/presentation/screens/help/privacy_policy_page.dart';
import 'package:ebiz/presentation/screens/home/home_page.dart';
import 'package:ebiz/presentation/screens/menu/change_password_page.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;
  int _selectedIndex = 0;

  // and remove the `if (_showInfoBox)` block inside `ListView`

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 270,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/images/delete Profile image .png',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 40,
                left: 10,
                child: IconButton(
                  onPressed: () {
                    Get.offAll(() => HomePage());
                  },
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    color: ConstColors.textColor,
                    size: 22,
                  ),
                ),
              ),
              Positioned(
                bottom: 25,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage(
                        "assets/images/Profile Image.png",
                      ),
                    ),
                    SizedBox(height: 10),
                    Text('Arnav Singh', style: ConstStyle.menuHeading),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          ),

          // List items
          Expanded(
            child: ListView(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              children: [
                _buildSwitchTile(
                  title: 'Dark Mode',
                  value: _isDarkMode,
                  onChanged: (val) {
                    setState(() {
                      _isDarkMode = val;
                    });
                  },
                ),
                const Divider(),

                SizedBox(
                  height: 50,
                  child: _buildTile(
                    title: 'Change Password',
                    onTap: () {
                      Get.offAll(() => ChangePasswordPage());
                    },
                  ),
                ),
                const Divider(),

                SizedBox(
                  height: 50,

                  child: _buildSwitchTile(
                    title: 'Notification',
                    value: _notificationsEnabled,
                    onChanged: (val) {
                      setState(() {
                        _notificationsEnabled = val;
                      });
                    },
                  ),
                ),
                const Divider(),

                SizedBox(
                  height: 50,

                  child: ListTile(
                    title: const Text(
                      'Delete Account',
                      style: ConstStyle.smallText,
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // showDialog(
                      //   context: context,
                      //   builder: (context) => _buildDeleteAccountPopup(context),
                      // );
                      _showDeletePopup(context);
                      // setState(() {
                      //   // onPressed:
                      //   _onDeletePressed();

                      //   // _showDeleteInfo = !_showDeleteInfo;
                      // });
                    },
                  ),
                ),

                const Divider(),
                SizedBox(
                  height: 50,
                  child: _buildTile(
                    title: 'Help & Support',
                    onTap: () {
                      Get.offAll(() => HelpSupportScreen());
                    },
                  ),
                ),
                const Divider(),
                SizedBox(
                  height: 50,
                  child: _buildTile(
                    title: 'Privacy Policy',
                    onTap: () {
                      Get.offAll(() => PrivacyPolicyScreen());
                    },
                  ),
                ),
                const Divider(),
                SizedBox(
                  height: 50,
                  child: _buildTile(
                    title: 'About',
                    onTap: () {
                      Get.offAll(() => AboutEbizCardScreen());
                    },
                  ),
                ),
                const Divider(),
              ],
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

  void _showDeletePopup(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.2),
      barrierDismissible: true,
      builder: (context) {
        return Stack(
          children: [
            Positioned(
              top: MediaQuery.of(context).size.height * 0.46,
              right: 13,
              child: _buildDeleteAccountPopup(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDeleteAccountPopup() {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 220,
        height: 120,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Account Info',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 10),
            Text('• Created: 26 July 2024', style: TextStyle(fontSize: 14)),
            SizedBox(height: 4),
            Text('• Deleted after 1 month', style: TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SizedBox(
      height: 50,

      child: SwitchListTile(
        title: Text(title, style: ConstStyle.smallText),
        value: value,
        onChanged: onChanged,
        activeColor: ConstColors.textColor,
      ),
    );
  }

  Widget _buildTile({required String title, required onTap}) {
    return ListTile(
      title: Text(title, style: ConstStyle.smallText),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: ConstColors.textColor,
      ),
      onTap: onTap,
    );
  }
}
