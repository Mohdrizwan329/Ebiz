import 'package:ebiz/core/const_colors.dart';
import 'package:ebiz/core/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/screens/saved_card_screen.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(radius: 25, child: Icon(Icons.person)),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Welcome !", style: ConstStyle.homeHeading2),
                        Text("Ebiz", style: ConstStyle.homeHeading1),
                      ],
                    ),
                    const Spacer(),
                    Icon(Icons.notifications_none, color: Colors.grey),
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

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int _selectedIndex = 0;

//   final List<Widget> _pages = const [
//     Center(child: Text('Home Page', style: TextStyle(fontSize: 30))),
//     Center(child: Text('Support Page', style: TextStyle(fontSize: 30))),
//     Center(child: Text('Docs Page', style: TextStyle(fontSize: 30))),
//     Center(child: Text('Profile Page', style: TextStyle(fontSize: 30))),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: ConstColors.backgroundColorWhite,
//       body: _pages[_selectedIndex],
//       bottomNavigationBar: CustomBottomNavigationBar(
//         currentIndex: _selectedIndex,
//         onTap: (index) {
//           setState(() {
//             _selectedIndex = index;
//           });
//         },
//       ),
//     );
//   }
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig.init(context); // Initialize SizeConfig here

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.all(SizeConfig.getProportionateScreenWidth(13)),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 /// 🔹 Header
//                 Row(
//                   children: [
//                     CircleAvatar(
//                       radius: SizeConfig.getProportionateScreenWidth(25),
//                       child: const Icon(Icons.person),
//                     ),
//                     SizedBox(width: SizeConfig.getProportionateScreenWidth(12)),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: const [
//                         Text(
//                           "Welcome !",
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         Text("Ebiz", style: TextStyle(fontSize: 14)),
//                       ],
//                     ),
//                     const Spacer(),
//                     Icon(Icons.notifications_none, color: Colors.grey.shade600),
//                   ],
//                 ),

//                 SizedBox(height: SizeConfig.getProportionateScreenHeight(20)),

//                 /// 🔹 Search Bar
//                 Container(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: SizeConfig.getProportionateScreenWidth(12),
//                   ),
//                   height: SizeConfig.getProportionateScreenHeight(47),
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Row(
//                     children: const [
//                       Expanded(
//                         child: TextField(
//                           decoration: InputDecoration(
//                             hintText: "Search for cards",
//                             border: InputBorder.none,
//                           ),
//                         ),
//                       ),
//                       Icon(Icons.search),
//                     ],
//                   ),
//                 ),

//                 SizedBox(height: SizeConfig.getProportionateScreenHeight(20)),

//                 /// 🔹 Info Cards
//                 Row(
//                   children: [
//                     _infoCard("Saved Cards", Icons.bookmark_border),
//                     SizedBox(width: SizeConfig.getProportionateScreenWidth(15)),
//                     _infoCard("Shared Cards", Icons.share_outlined),
//                   ],
//                 ),

//                 SizedBox(height: SizeConfig.getProportionateScreenHeight(20)),

//                 /// 🔹 Card Preview
//                 Text(
//                   "Your Card",
//                   style: TextStyle(
//                     fontSize: SizeConfig.getProportionateScreenWidth(18),
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
//                 Container(
//                   height: SizeConfig.getProportionateScreenHeight(150),
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: Colors.blue.shade50,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Center(child: Text("Card Preview")),
//                 ),

//                 SizedBox(height: SizeConfig.getProportionateScreenHeight(20)),

//                 /// 🔹 Check-in Info
//                 Text(
//                   "Check-in Details",
//                   style: TextStyle(
//                     fontSize: SizeConfig.getProportionateScreenWidth(18),
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
//                 Container(
//                   padding: EdgeInsets.all(
//                     SizeConfig.getProportionateScreenWidth(12),
//                   ),
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade300),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: const [
//                       Text("Last Check-in: 2025-07-25"),
//                       SizedBox(height: 8),
//                       Text("Location: New Delhi"),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),

//       /// 🔹 Bottom NavBar
//       bottomNavigationBar: BottomNavigationBar(
//         selectedItemColor: Colors.white,
//         unselectedItemColor: Colors.white70,
//         backgroundColor: Colors.blue[800],
//         type: BottomNavigationBarType.fixed,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
//           BottomNavigationBarItem(icon: Icon(Icons.support_agent), label: ""),
//           BottomNavigationBarItem(icon: Icon(Icons.policy), label: ""),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
//         ],
//       ),
//     );
//   }

//   /// 🔹 Custom Info Card Widget
//   Widget _infoCard(String label, IconData icon) {
//     return Expanded(
//       child: Container(
//         height: SizeConfig.getProportionateScreenHeight(129),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           color: Colors.blue.shade100,
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, size: SizeConfig.getProportionateScreenWidth(32)),
//             SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: SizeConfig.getProportionateScreenWidth(14),
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
