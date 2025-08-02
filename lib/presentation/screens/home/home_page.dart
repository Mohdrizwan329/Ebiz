import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/screens/card/saved_card_screen.dart';
import 'package:ebiz/presentation/screens/contact/contact_list_screen.dart';
import 'package:ebiz/presentation/screens/help/help_support_page.dart';
import 'package:ebiz/presentation/screens/menu/menu_page.dart';
import 'package:ebiz/presentation/screens/profile/profile_screen.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:ebiz/presentation/widgets/custom_searchbox.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedIndex = 0;
  final GlobalKey _profileKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: ProfileScreen(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Builder(
                      builder: (context) {
                        return GestureDetector(
                          onTap: () {
                            Scaffold.of(context).openDrawer();
                          },
                          child: CircleAvatar(
                            radius: 25,
                            backgroundImage: AssetImage(
                              "assets/images/Profile Image.png",
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Welcome !", style: ConstStyle.homeHeading2),
                        Text("Ebiz", style: ConstStyle.homeHeading1),
                      ],
                    ),
                    const Spacer(),
                    Icon(
                      Icons.notifications_none,
                      color: Colors.grey,
                      size: 22,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                CustomSearchBox(
                  controller: _searchController,
                  hintText: "Search your cards...",
                  onChanged: (val) {
                    print("Searching: \$val");
                  },
                ),
                const SizedBox(height: 25),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    "assets/banner/eBizCard add image.png",
                    height: 170,
                  ),
                ),
                const SizedBox(height: 26),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 129,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          image: const DecorationImage(
                            image: AssetImage(
                              "assets/banner/Save Acred Add Image.png",
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        padding: const EdgeInsets.all(12),
                      ),
                    ),
                    const SizedBox(width: 34),
                    Expanded(
                      child: Container(
                        height: 129,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          image: const DecorationImage(
                            image: AssetImage(
                              "assets/banner/Share Card Add Image.png",
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        padding: const EdgeInsets.all(12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 31),
                Container(
                  height: 148,
                  decoration: BoxDecoration(color: ConstColors.cardBorderColor),
                  child: Row(
                    children: [
                      Image.asset("assets/images/Reset Password Image.png"),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 21),
                            Text("View Card", style: ConstStyle.cardTextStyle),
                            SizedBox(height: 4),
                            Text(
                              "Preview your digital business card with complete professional contact details.",
                              style: ConstStyle.smallText,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  height: 155,
                  width: double.infinity,
                  decoration: BoxDecoration(color: ConstColors.cardScreenColor),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Deloitte", style: ConstStyle.cardTextStyle),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(
                                Icons.check_circle,
                                size: 16,
                                color: ConstColors.textFieldBorderColor,
                              ),
                              SizedBox(width: 6),
                              Text(
                                "Checked in 09:00 AM",
                                style: ConstStyle.smallText,
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: const [
                              Icon(
                                Icons.location_on,
                                size: 16,
                                color: ConstColors.textFieldBorderColor,
                              ),
                              SizedBox(width: 6),
                              Text("Office", style: ConstStyle.smallText),
                            ],
                          ),
                          SizedBox(height: 8),
                          SizedBox(
                            width: 110,
                            height: 30,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ConstColors.buttonColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                padding: EdgeInsets.zero,
                              ),
                              onPressed: () {
                                Get.offAll(() => SavedCardScreen());
                              },
                              child: const Text(
                                "Check in",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 30),

                      Image.asset(
                        "assets/banner/card image 1.png",
                        fit: BoxFit.fill,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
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
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    HelpSupportScreen(),
    ContactListPage(),
    MenuScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      body: _pages[_selectedIndex],
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
