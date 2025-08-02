import 'dart:async';
import 'dart:ui';

import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/screens/home/home_page.dart';
import 'package:ebiz/presentation/screens/payment/payment_otp_verification_page.dart';
import 'package:ebiz/presentation/screens/payment/payment_page.dart';
import 'package:ebiz/presentation/screens/payment/payment_success_invoice_page.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:ebiz/presentation/widgets/custom_button.dart';
import 'package:ebiz/presentation/widgets/custom_text_field.dart';
import 'package:ebiz/presentation/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:get/instance_manager.dart';
import 'package:intl/intl.dart';

class PaymentOptionPage extends StatefulWidget {
  const PaymentOptionPage({super.key});

  @override
  State<PaymentOptionPage> createState() => _PaymentOptionPageState();
}

class _PaymentOptionPageState extends State<PaymentOptionPage> {
  final TextEditingController _expiryDateController = TextEditingController();
  int _selectedIndex = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SizeConfig.init(context);
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        _expiryDateController.text = DateFormat(
          'dd/MM/yyyy',
        ).format(pickedDate);
      });
    }
  }

  @override
  void dispose() {
    _expiryDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.offAll(() => PaymentMethodScreen());
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: ConstColors.textColor,
            size: 22,
          ),
        ),
        title: const Text('Payment Option', style: ConstStyle.otpPageText),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.getProportionateScreenWidth(16),
          vertical: SizeConfig.getProportionateScreenHeight(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              child: AspectRatio(
                aspectRatio: 16 / 8.6,
                child: Image.asset(
                  "assets/card/Save Card Front Image.png",
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(23)),

            Text('Card Number', style: ConstStyle.homeHeading2),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
            SizedBox(
              height: SizeConfig.getProportionateScreenHeight(47),
              child: CustomTextFormFieldCard(
                showSuffixIcon: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.qr_code_scanner),
                ),
                keyboardType: TextInputType.emailAddress,

                controller: _expiryDateController,
                hintText: "1234 1234 1234 1234",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Card Number cannot be empty';
                  } else if (!value.contains('@')) {
                    return 'Please enter a valid Card Number';
                  }
                  return null;
                },
              ),
              //  TextField(
              //   decoration: InputDecoration(
              //     labelText: 'Card Number',
              //     hintText: '1234 1234 1234 1234',
              //     border: OutlineInputBorder(
              //       borderRadius: BorderRadius.circular(8),
              //     ),
              //     suffixIcon: Icon(Icons.credit_card),
              //   ),
              //   keyboardType: TextInputType.number,
              // ),
            ),

            SizedBox(height: SizeConfig.getProportionateScreenHeight(13)),
            Text('Company Name', style: ConstStyle.homeHeading2),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
            SizedBox(
              height: SizeConfig.getProportionateScreenHeight(47),
              child: CustomTextFormFieldCard(
                keyboardType: TextInputType.emailAddress,

                controller: _expiryDateController,
                hintText: "Company Name",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Company Name cannot be empty';
                  } else if (!value.contains('@')) {
                    return 'Please enter a valid Company Name';
                  }
                  return null;
                },
              ),
            ),

            SizedBox(height: SizeConfig.getProportionateScreenHeight(13)),
            Text('Expiry Date', style: ConstStyle.homeHeading2),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
            SizedBox(
              height: SizeConfig.getProportionateScreenHeight(47),
              child: TextField(
                controller: _expiryDateController,
                readOnly: true,
                onTap: () => _selectDate(context),
                decoration: InputDecoration(
                  labelText: 'Expiry Date',
                  hintText: 'DD/MM/YYYY',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
              ),
            ),

            SizedBox(height: SizeConfig.getProportionateScreenHeight(15)),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: SizeConfig.getProportionateScreenWidth(150),
                    child: CustomElevatedButton(
                      text: 'Cancle',
                      onPressed: () {
                        // Navigator.pop(context);
                      },
                      backgroundColor: ConstColors.textColorWhit,
                      borderColor: ConstColors.buttonborterGreen,
                      borderWidth: 1,
                      borderRadius: 5,
                      // width: 250,
                      // height: 55,
                      textStyle: TextStyle(
                        color: ConstColors.buttonborterGreen,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        // letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: SizeConfig.getProportionateScreenWidth(150),
                    child: CustomElevatedButton(
                      text: 'Pay',
                      onPressed: () async {
                        final result = await Get.to(
                          () => PaymentOtpVerificationScreen(),
                        );
                        if (result != null) {
                          // Get.snackbar("Returned", "$result");
                          _showProcessingDialog(context);
                        }
                        // Get.offAll(() => PaymentOtpVerificationScreen());
                        // Navigator.pop(context);
                        // _showProcessingDialog(context);
                        // showSuccessDialog(context);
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
                ),
              ],
            ),

            SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
            Center(
              child: Text('Payments By', style: ConstStyle.cardTextStyle1),
            ),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
            Container(
              height: 94,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    'assets/banner/Rectangle Payment Image.png',
                  ),
                  fit: BoxFit.cover,
                ),
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(0),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/banner/Payment Banner Image.png',
                    height: SizeConfig.getProportionateScreenHeight(65),
                    width: SizeConfig.getProportionateScreenWidth(65),
                  ),
                  // const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),

                      Text(
                        'Ebiz Card payments',
                        style: ConstStyle.cardTextStyle,
                      ),
                      Text(
                        'Payment - Credit Card',
                        style: ConstStyle.homeHeading1,
                      ),
                      const SizedBox(width: 19),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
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

  ///Payment Processing Dialog
  void _showProcessingDialog(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: "PaymentProcessing",
      barrierColor: Colors.black.withOpacity(0.2),
      pageBuilder: (_, __, ___) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6.0, sigmaY: 6.0),
        child: Center(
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
                  padding: const EdgeInsets.only(left: 57, right: 74),
                  child: Text(
                    "Payment Processing",
                    textAlign: TextAlign.center,
                    style: ConstStyle.cardPageText,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    // Dismiss dialog after 3 seconds (simulated)
    Future.delayed(Duration(seconds: 3), () {
      if (Get.isDialogOpen ?? false) {
        Get.back(); // Close processing dialog
      }
      showSuccessDialog(context);
    });
  }

  /// Payment at Successful

  void showSuccessDialog(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: "PaymentSuccessful",
      barrierColor: Colors.black.withOpacity(0.2),
      pageBuilder: (_, __, ___) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6.0, sigmaY: 6.0),
        child: Center(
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
                      Get.offAll(() => HomePage());

                      // Navigator.pop(context);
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
      ),
    );
    // Auto-close success dialog after 2 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      Get.offAll(() => PaymentSuccessInvoiceScreen());
    });
  }
}
