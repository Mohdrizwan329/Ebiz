import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/screens/home/home_page.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.offAll(() => HomePage());
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: ConstColors.textColor,
            size: 22,
          ),
        ),
        title: Text("Help & Support", style: ConstStyle.otpPageText),
        centerTitle: true,
        backgroundColor: ConstColors.textColorWhit,
        foregroundColor: ConstColors.textColor,
        elevation: 0,
      ),
      body: Column(
        children: [
          SizedBox(height: SizeConfig.getProportionateScreenHeight(26)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Image.asset(
              "assets/images/Help & Support Image.png",
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: SizeConfig.getProportionateScreenHeight(25)),
          Text(
            "How can we Help you Today ?",
            textAlign: TextAlign.center,
            style: ConstStyle.helpSupportText,
          ),
          SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
          Text("Are you facing any problem ?", style: ConstStyle.cardTextStyle),
          SizedBox(height: SizeConfig.getProportionateScreenHeight(38)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: SizeConfig.getProportionateScreenWidth(150),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Add call functionality
                    },
                    icon: const Icon(
                      Icons.call,
                      color: ConstColors.textColorWhit,
                    ),
                    label: Text("Chat", style: ConstStyle.buttonStyle),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          8,
                        ), // Removes border radius
                      ),
                    ),
                  ),
                ),
              ),

              // SizedBox(width: SizeConfig.getProportionateScreenWidth(29)),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: SizeConfig.getProportionateScreenWidth(150),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Add call functionality
                    },
                    icon: const Icon(
                      Icons.call,
                      color: ConstColors.textColorWhit,
                    ),
                    label: Text("Call", style: ConstStyle.buttonStyle),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          8,
                        ), // Removes border radius
                      ),
                    ),
                  ),
                ),
              ),
            ],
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
}
