import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:ebiz/presentation/widgets/custom_button.dart';
import 'package:ebiz/presentation/widgets/custom_otp_box.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class PaymentOtpVerificationScreen extends StatefulWidget {
  const PaymentOtpVerificationScreen({super.key});

  @override
  State<PaymentOtpVerificationScreen> createState() =>
      _PaymentOtpVerificationScreenState();
}

class _PaymentOtpVerificationScreenState
    extends State<PaymentOtpVerificationScreen> {
  int _selectedIndex = 0;
  final List<TextEditingController> _controllers = List.generate(
    4,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < _controllers.length; i++) {
      _controllers[i].addListener(() => setState(() {})); // trigger rebuild
    }
  }

  bool _isPreviousFilled(int index) {
    if (index == 0) return true; // first box is always allowed
    return _controllers[index - 1].text.isNotEmpty;
  }

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  // void _submitOtp() {
  //   final otp = _controllers.map((e) => e.text).join();
  //   print("Entered OTP: $otp");
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(13.0),
          child: Container(
            width: 404,
            height: 404,
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/banner/Payment Otp Verify Image.png"),
              ),
              borderRadius: BorderRadius.circular(15),
              // boxShadow: const [
              //   BoxShadow(
              //     color: Colors.black12,
              //     blurRadius: 10,
              //     offset: Offset(0, 4),
              //   ),
              // ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 31),

                Text('OTP Verification', style: ConstStyle.otpPageText),
                const SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(4, (index) {
                    return SizedBox(
                      width: 50,
                      height: 50,
                      child: AbsorbPointer(
                        absorbing: !_isPreviousFilled(index),
                        child: CustomOtpBox(
                          controller: _controllers[index],
                          focusNode: _focusNodes[index],
                          nextFocus: index < 3 ? _focusNodes[index + 1] : null,
                          onChanged: (val) {
                            if (index == 3 && val.isNotEmpty) {
                              // _submitOtp();
                            }
                          },
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 26),
                Text(
                  'Please enter the 4-digit OTP to authorize your payment of ₹999',
                  textAlign: TextAlign.center,
                  style: ConstStyle.homeHeading1,
                ),
                const SizedBox(height: 31),
                SizedBox(
                  height: 47,
                  width: 187,
                  child: CustomElevatedButton(
                    text: 'Verify',
                    onPressed: () {
                      Get.back(result: "Payment Processing");
                    },
                    backgroundColor: ConstColors.buttoncolors,
                    borderColor: ConstColors.buttoncolors,
                    borderWidth: 1,
                    borderRadius: 5,
                    // width: 250,
                    // height: 55,
                    textStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      // letterSpacing: 1.2,
                    ),
                  ),
                ),
                SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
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
