import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/presentation/screens/card/buy_card_page.dart';
import 'package:ebiz/presentation/screens/card/saved_card_screen.dart';
import 'package:ebiz/presentation/screens/card/shared_card_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/route_manager.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int? selectedIndex;
  bool showSocialIcons = false;
  bool selectSocialIcons = false;
  bool showGenderDropdown = false;
  String selectedGender = "Gender";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      selectedIndex;
      showSocialIcons;
      selectSocialIcons;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: Border(top: BorderSide(color: Colors.white)),
      backgroundColor: ConstColors.backgroundColorWhite,
      width: MediaQuery.of(context).size.width * 0.75,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Header
            Container(
              height: 150,
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(color: ConstColors.buttonColor),
              child: Padding(
                padding: const EdgeInsets.only(top: 40, left: 15, bottom: 10),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 37,
                      backgroundImage: AssetImage(
                        "assets/images/Profile Image.png",
                      ),
                    ),
                    const SizedBox(width: 15),
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Welcome!",
                            style: ConstStyle.profileHedlineStyle,
                          ),
                          Text(
                            "Ebiz",
                            style: ConstStyle.profileSubHedlineStyle,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Tabs
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  height: 40,
                  child: _tab("Personal", Colors.pink[100]!),
                ),
                SizedBox(
                  height: 40,
                  child: _tab("Corporate", Colors.blue[100]!),
                ),
              ],
            ),
            const Divider(),

            // All menu items with highlight logic
            Container(
              decoration: BoxDecoration(
                color: selectSocialIcons
                    ? ConstColors.buttonColor
                    : ConstColors.textColorWhit,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(15),
                  bottomRight: Radius.circular(15),
                ),
              ),
              child: _buildItem(
                0,
                Icons.person,
                "Arnav Singh",
                onPressed: () {},
              ),
            ),
            SizedBox(height: 4),

            _buildItem(1, Icons.badge, "ebiz ID", onPressed: () {}),
            SizedBox(height: 4),

            _buildItem(4, Icons.email, "demo12@gmail.com", onPressed: () {}),
            SizedBox(height: 4),

            _buildItem(3, Icons.phone, "+91 1234567890", onPressed: () {}),
            SizedBox(height: 4),
            _buildItem(2, Icons.transgender, selectedGender, onPressed: () {}),

            // _buildItem(4, Icons.transgender, "Gender", onPressed: () {}),
            SizedBox(height: 4),

            _buildItem(5, Icons.cake, "Date of Birth", onPressed: () {}),
            SizedBox(height: 4),

            _buildItem(6, Icons.person_pin, "User Type", onPressed: () {}),
            SizedBox(height: 4),

            _buildItem(
              7,
              Icons.save,
              "Saved Cards (20)",
              onPressed: () {
                Get.offAll(() => SavedCardScreen());
              },
            ),
            SizedBox(height: 4),

            _buildItem(
              8,
              Icons.share,
              "Shared Cards (10)",
              onPressed: () {
                Get.offAll(() => SharedCardScreen());
              },
            ),
            SizedBox(height: 4),

            // Social Media Button
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildItem(
                  9,
                  Icons.language,
                  "Social Media",
                  onPressed: () {
                    setState(() {
                      showSocialIcons = !showSocialIcons;
                    });
                  },
                ),

                const SizedBox(width: 30),
                // Social icons displayed next to button
                if (showSocialIcons)
                  Flexible(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: SizedBox(
                        height: 40,
                        child: Container(
                          decoration: BoxDecoration(
                            color: ConstColors.textColorWhit,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(8),
                              bottomLeft: Radius.circular(8),
                            ),
                            border: Border.all(color: ConstColors.dividerColor),
                          ),

                          child: ListView(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 5,
                            ),

                            scrollDirection: Axis.horizontal,
                            children: const [
                              Icon(
                                Icons.facebook,
                                color: Colors.blue,
                                size: 18,
                              ),
                              SizedBox(width: 12),
                              Icon(
                                Icons.facebook,
                                color: Colors.blue,
                                size: 18,
                              ),
                              SizedBox(width: 12),
                              Icon(
                                Icons.facebook,
                                color: Colors.blue,
                                size: 18,
                              ),
                              SizedBox(width: 12),
                              Icon(
                                Icons.facebook,
                                color: Colors.blue,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const Divider(),
            _buildItem(
              10,
              Icons.credit_card,
              "Buy Cards",
              onPressed: () {
                Get.offAll(() => BuyCardScreen());
              },
            ),

            // Logout Button
            Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: TextButton.icon(
                  onPressed: () {},
                  label: Text(
                    "Logout",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.red),
                  ),
                  icon: Icon(Icons.logout, size: 22),
                ),
              ),
            ),
            // const Divider(),
          ],
        ),
      ),
    );
  }

  Widget _tab(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
      child: Text(label, style: ConstStyle.profilebutton),
    );
  }

  Widget _buildItem(
    int index,
    IconData icon,
    String text, {
    required VoidCallback onPressed,
  }) {
    final isSelected = selectedIndex == index;
    final isGenderItem = index == 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              if (selectedIndex == index) {
                selectedIndex = -1;
              } else {
                selectedIndex = index;
              }
            });
            onPressed();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? ConstColors.buttonColor
                    : ConstColors.textColorWhit,
                borderRadius: isSelected
                    ? const BorderRadius.only(
                        topRight: Radius.circular(15),
                        bottomRight: Radius.circular(15),
                      )
                    : null,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        icon,
                        size: 22,
                        color: isSelected
                            ? ConstColors.textColorWhit
                            : ConstColors.textColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        text,
                        style: TextStyle(
                          color: isSelected
                              ? ConstColors.textColorWhit
                              : ConstColors.textColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  if (isGenderItem)
                    Icon(
                      isSelected ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                      color: isSelected
                          ? ConstColors.textColorWhit
                          : ConstColors.textColor,
                    ),
                ],
              ),
            ),
          ),
        ),
        if (isGenderItem && isSelected)
          Padding(
            padding: const EdgeInsets.only(
              left: 10,
              right: 10,
              top: 4,
              bottom: 8,
            ),
            child: Container(
              // width: 240, // ✅ Set custom width
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(6), // ✅ Smaller radius
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: ['Male', 'Female', 'Other'].map((gender) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedGender = gender;
                        selectedIndex = -1;
                      });
                    },
                    child: Container(
                      height: 36, // ✅ Smaller height for each item
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        gender,
                        style: TextStyle(
                          fontSize: 14,
                          color: ConstColors.textColor,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

        const Divider(height: 1),
      ],
    );
  }
}

class ProfileButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool hasDropdown;

  const ProfileButton({
    super.key,
    required this.icon,
    required this.text,
    this.hasDropdown = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Handle each button click here
        // ScaffoldMessenger.of(
        //   context,
        // ).showSnackBar(SnackBar(content: Text('Clicked: $text')));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
        child: Row(
          children: [
            Icon(icon, size: 20),
            const SizedBox(width: 4),
            Expanded(child: Text(text)),
            if (hasDropdown)
              const Icon(Icons.keyboard_arrow_down_rounded, size: 20),
          ],
        ),
      ),
    );
  }
}
