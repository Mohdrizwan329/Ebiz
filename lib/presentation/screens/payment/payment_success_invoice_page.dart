import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/presentation/controllers/payment%20controller/payment_success_controller.dart';
import 'package:ebiz/presentation/screens/home/home_page.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentSuccessInvoiceScreen extends StatelessWidget {
  PaymentSuccessInvoiceScreen({super.key});

  final controller = Get.put(PaymentSuccessController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.offAll(() => HomePage());

            // Get.offAll(() => HomePage());
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: ConstColors.textColor,
            size: 22,
          ),
        ),
        backgroundColor: ConstColors.backgroundColorWhite,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Image.asset(
            'assets/images/Payment Success Invoice Image.png',
            height: 160,
            width: 160,
          ),
          const SizedBox(height: 36),
          Text("Payment Success!", style: ConstStyle.paymentSuccessTextStyle),
          const SizedBox(height: 4),
          Obx(
            () => Text(
              "Rs. ${controller.amount}",
              style: ConstStyle.paymentSuccessTextStyle1,
            ),
          ),
          const SizedBox(height: 35),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InfoRow(
                    label: "Ref Number",
                    value: controller.refNumber.value,
                  ),
                  const SizedBox(height: 12),
                  InfoRow(
                    label: "Payment Time",
                    value: controller.paymentTime.value,
                  ),
                  const SizedBox(height: 12),
                  InfoRow(
                    label: "Payment Method",
                    value: controller.paymentMethod.value,
                  ),
                  const SizedBox(height: 12),
                  InfoRow(
                    label: "Sender Name",
                    value: controller.senderName.value,
                  ),
                  const SizedBox(height: 12),
                  InfoRow(label: "Amount", value: "Rs. ${controller.amount}"),
                ],
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar: CustomBottomNavigationBar(
      //   currentIndex: 0,
      //   onTap: (index) {
      //     // Handle nav action if needed
      //   },
      // ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const InfoRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: ConstStyle.heading3),
        Text(value, style: ConstStyle.cardTextStyle),
      ],
    );
  }
}
