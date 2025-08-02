import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class PaymentSuccessDemo extends StatefulWidget {
  const PaymentSuccessDemo({super.key});

  @override
  State<PaymentSuccessDemo> createState() => _PaymentSuccessDemoState();
}

class _PaymentSuccessDemoState extends State<PaymentSuccessDemo> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Simulate loading for 3 seconds
    Timer(const Duration(seconds: 3), () {
      setState(() {
        _isLoading = false;
      });
      showSuccessDialog();
    });
  }

  void showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(
        // backgroundColor: Colors.white,
        // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        // content:
        child: Container(
          width: 301,
          height: 387,
          // padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/banner/Payment Otp Verify Image.png"),
              fit: BoxFit.fill,
            ),
            // color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 32),

              Image.asset(
                "assets/banner/Payment Success Image.png",
                height: 140,
                width: 140,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 6),
              Text(
                'Your Payment at Successful',
                textAlign: TextAlign.center,
                style: ConstStyle.cardPageText,
              ),
              const SizedBox(height: 25),
              SizedBox(
                height: 47,
                width: 187,
                child: CustomElevatedButton(
                  text: 'Back to Home',
                  onPressed: () {
                    Navigator.pop(context);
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
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : const Text("Payment Complete"),
      ),
    );
  }
}
