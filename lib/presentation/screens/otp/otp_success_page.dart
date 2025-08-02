import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/screens/home/home_page.dart'; // 🔁 replace with your target screen
import 'package:ebiz/presentation/screens/login/LoginPage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OTPSuccessPage extends StatefulWidget {
  @override
  _OTPSuccessPageState createState() => _OTPSuccessPageState();
}

class _OTPSuccessPageState extends State<OTPSuccessPage> {
  @override
  void initState() {
    super.initState();

    // Navigate after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      Get.offAll(() => LoginPage());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      body: Padding(
        padding: const EdgeInsets.all(13.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/Otp success image.png',
                height: SizeConfig.getProportionateScreenHeight(200),
                width: SizeConfig.getProportionateScreenWidth(200),
                fit: BoxFit.cover,
              ),
              SizedBox(height: SizeConfig.getProportionateScreenHeight(33)),
              Text(
                "Your OTP Verification has been completed successfully!",
                style: ConstStyle.menuHeading,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
