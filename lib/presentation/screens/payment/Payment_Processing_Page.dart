import 'package:ebiz/core/utils/const_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class PaymentProcessingScreen extends StatelessWidget {
  const PaymentProcessingScreen({super.key});

  void _showProcessingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, // back press se band na ho
      builder: (context) {
        return Center(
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
                const SizedBox(height: 66),
                const SpinKitFadingCircle(
                  color: Colors.greenAccent, // Match with your image loader
                  size: 140.0,
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.only(left: 57, right: 76),
                  child: Text(
                    "Payment Processing",
                    textAlign: TextAlign.center,
                    style: ConstStyle.cardPageText,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    // Auto close after 3 seconds (for demo)
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment Example')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _showProcessingDialog(context),
          child: const Text("Start Payment"),
        ),
      ),
    );
  }
}
