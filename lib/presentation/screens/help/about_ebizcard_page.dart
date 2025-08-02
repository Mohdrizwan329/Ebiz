import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/screens/home/home_page.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class AboutEbizCardScreen extends StatefulWidget {
  const AboutEbizCardScreen({super.key});

  @override
  State<AboutEbizCardScreen> createState() => _AboutEbizCardScreenState();
}

class _AboutEbizCardScreenState extends State<AboutEbizCardScreen> {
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
        title: Text("About Ebiz Card", style: ConstStyle.otpPageText),
        centerTitle: true,
        backgroundColor: ConstColors.textColorWhit,
        foregroundColor: ConstColors.textColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome to eBizCard.", style: ConstStyle.cardTextStyle),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
            Text(
              "Ebiz Card is a digital business card that offers a smart and modern way to showcase your professional profile. With Ebiz Card, you can share your contact details, social media links, portfolio, and business information all in one place. Unlike traditional paper cards, it is eco-friendly and can be updated anytime. Whether you're an entrepreneur, freelancer, or a company representative, Ebiz Card helps elevate your digital identity to the next level.",
              style: ConstStyle.textFieldDetails,
            ),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(20)),
            Text(
              "In today’s fast-paced digital world, first impressions matter—and Ebiz Card ensures you make a lasting one. This innovative digital solution helps you present your brand, services, and contact details in a sleek, interactive format. It’s easy to share via QR code, NFC, or link, and eliminates the need to carry physical cards. Plus, you can update your details anytime, making it the smart choice for modern professionals who want to stay connected on the go.",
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
