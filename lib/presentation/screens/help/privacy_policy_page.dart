import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/screens/home/home_page.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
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
        title: Text("Privacy Policy", style: ConstStyle.otpPageText),
        centerTitle: true,
        backgroundColor: ConstColors.textColorWhit,
        foregroundColor: ConstColors.textColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome to eBizCard.", style: ConstStyle.cardTextStyle),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
            Text(
              "Your privacy is very important to us. This Privacy Policy explains how we collect, use, and safeguard your personal information when you use our mobile application and services. We are committed to maintaining the confidentiality of your data and ensuring transparency about what information we collect and why. By using the app, you agree to the terms outlined in this policy. Please take a moment to read it carefully.",
              style: ConstStyle.textFieldDetails,
            ),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(20)),
            Text(
              "To provide you with a smooth and personalized experience, we collect only the information that is necessary for the core functionality of eBizCard. This includes creating your digital business card, enabling easy sharing, and helping you manage your professional identity in a smarter way.",
              style: ConstStyle.textFieldDetails,
            ),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(20)),
            Text(
              "You are always in control of your information. You can edit or delete your profile at any time from the app. If you choose to stop using eBizCard, you can permanently delete your account and all associated data with just a few steps from the settings.",
              style: ConstStyle.textFieldDetails,
            ),
          ],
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
