import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/presentation/screens/card/buy_card_page.dart';
import 'package:ebiz/presentation/screens/menu/change_password_page.dart';
import 'package:ebiz/presentation/screens/payment/payment_method_page.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:ebiz/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'package:upi_pay/upi_pay.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Get.offAll(() => BuyCardScreen());

            // Get.offAll(() => HomePage());
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: ConstColors.textColor,
            size: 22,
          ),
        ),
        title: const Text(
          'Payment Method',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          _buildOptionTile(
            icon: Icons.credit_card,
            title: 'Credit Card',
            color: ConstColors.cardBorderColor,
            onTap: () {
              Get.offAll(() => PaymentOptionPage());
            },
          ),
          _buildOptionTile(
            icon: Icons.credit_score,
            title: 'Debit Card',
            color: ConstColors.cardBorderColor,
            onTap: () {
              Get.offAll(() => PaymentOptionPage());
            },
          ),
          _buildOptionTile(
            icon: Icons.account_balance_wallet,
            title: 'Other UPI App',
            color: ConstColors.cardBorderColor,
            onTap: () {
              // Get.offAll(() => UpiPaymentScreen());
            },
          ),
          _buildOptionTile(
            icon: Icons.add,
            title: 'Add another option',
            color: ConstColors.cardScreenColor,
            textColor: Colors.black87,
            onTap: () {
              Get.offAll(() => PaymentOptionPage());
            },
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: SizedBox(
              width: 190,
              child: CustomElevatedButton(
                text: 'Continue',
                onPressed: () {
                  Get.offAll(() => PaymentOptionPage());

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
          const SizedBox(height: 50),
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

  Widget _buildOptionTile({
    required IconData icon,
    required String title,
    required Color color,
    required onTap,

    Color textColor = Colors.black,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon, color: ConstColors.textColor),
            const SizedBox(width: 16),
            Text(title, style: ConstStyle.heading2),
          ],
        ),
      ),
    );
  }
}

class UpiPaymentScreen extends StatefulWidget {
  const UpiPaymentScreen({super.key});

  @override
  State<UpiPaymentScreen> createState() => _UpiPaymentScreenState();
}

class _UpiPaymentScreenState extends State<UpiPaymentScreen> {
  final upiPay = UpiPay(); // ✅ Create instance
  List<ApplicationMeta>? _apps;

  @override
  void initState() {
    super.initState();
    _discoverUpiApps();
  }

  Future<void> _discoverUpiApps() async {
    final apps = await upiPay.getInstalledUpiApplications(
      statusType: UpiApplicationDiscoveryAppStatusType.all,
    );
    setState(() => _apps = apps);
  }

  Future<void> _startTransaction(ApplicationMeta app) async {
    final txnRef = 'TID${DateTime.now().millisecondsSinceEpoch}';
    final res = await upiPay.initiateTransaction(
      amount: '1.00',
      app: app.upiApplication,
      receiverName: 'Receiver Name',
      receiverUpiAddress: 'receiver@upi',
      transactionRef: txnRef,
      transactionNote: 'Test Payment',
    );
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Status: ${res.status}')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select UPI App')),
      body: _apps == null
          ? const Center(child: CircularProgressIndicator())
          : _apps!.isEmpty
          ? const Center(child: Text('No UPI apps found'))
          : ListView.builder(
              itemCount: _apps!.length,
              itemBuilder: (ctx, i) {
                final app = _apps![i];
                return ListTile(
                  leading: app.iconImage(40),
                  title: Text(app.upiApplication.getAppName()),
                  onTap: () => _startTransaction(app),
                );
              },
            ),
    );
  }
}
