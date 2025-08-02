import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/screens/home/home_page.dart';
import 'package:ebiz/presentation/screens/payment/payment_method_page.dart';
import 'package:ebiz/presentation/screens/payment/payment_otp_verification_page.dart';
import 'package:ebiz/presentation/screens/payment/payment_page.dart';
import 'package:ebiz/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class BuyCardScreen extends StatefulWidget {
  @override
  State<BuyCardScreen> createState() => _BuyCardScreenState();
}

class _BuyCardScreenState extends State<BuyCardScreen> {
  String selectedType = 'Silver';
  String selectedCardDropdowns = 'Platinum';
  bool isCustomDesign = false;
  final bool isPlatinumAccount = false;

  final List<String> cardTypes = ['Silver', 'Gold', 'Platinum'];

  final Map<String, List<String>> cardImages = {
    'Silver': List.filled(5, 'assets/card/Save Card Back Image.png'),
    'Gold': List.filled(5, 'assets/card/Save Card Back Image.png'),
    'Platinum': List.filled(5, 'assets/card/Save Card Back Image.png'),
  };
  String? selectedCardDropdown;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      appBar: AppBar(
        title: Text('Choose Your Card', style: ConstStyle.otpPageText),
        centerTitle: true,
        backgroundColor: ConstColors.backgroundColorWhite,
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
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),

          /// Type Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: cardTypes.map((type) {
              final isSelected = selectedType == type;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0), // Radius 2
                    ),
                    backgroundColor: isSelected
                        ? ConstColors.buttonColor
                        : ConstColors.dividerColor,
                    foregroundColor: isSelected
                        ? ConstColors.textColorWhit
                        : ConstColors.backgroundColorBlack,
                  ),
                  onPressed: () {
                    setState(() {
                      selectedType = type;
                    });
                  },
                  child: Text(type),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),

          /// Dropdown & Radio
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              children: [
                Text("Select card type:", style: ConstStyle.profileText),
                const SizedBox(width: 8),

                // Dropdown
                Expanded(
                  flex: 2,
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      focusColor: ConstColors.textColorWhit,
                      value: selectedCardDropdown,
                      isExpanded: true,
                      icon: const SizedBox.shrink(), // Hide default icon
                      hint: const Icon(
                        Icons.arrow_drop_down,
                      ), // Show only icon before selection
                      items: cardTypes.map((type) {
                        return DropdownMenuItem<String>(
                          value: type,
                          child: Text(type, overflow: TextOverflow.ellipsis),
                        );
                      }).toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedCardDropdown = val;
                        });
                      },
                      selectedItemBuilder: (context) {
                        return cardTypes.map((type) {
                          if (selectedCardDropdown == null) {
                            return const Icon(Icons.arrow_drop_down);
                          }
                          return Row(
                            children: [
                              Text(
                                type,
                                overflow: TextOverflow.ellipsis,
                                style: ConstStyle.profileText,
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.arrow_drop_down,
                                color: ConstColors.textColor,
                              ),
                            ],
                          );
                        }).toList();
                      },
                    ),
                  ),
                ),

                // const SizedBox(width: ),

                // Radio + Label
                Expanded(
                  flex: 3,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Radio(
                        value: true,
                        groupValue: isCustomDesign,
                        onChanged: (val) {
                          setState(() {
                            isCustomDesign = val as bool;
                          });
                        },
                      ),
                      const Flexible(
                        child: Text(
                          "Custom Design Card",
                          style: ConstStyle.profileText,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          /// Card Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              itemCount: 5,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.2,
              ),
              itemBuilder: (context, index) {
                final imagePath = cardImages[selectedType]![index];
                return Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 110,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                              image: AssetImage(imagePath),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        // Lock icon overlay
                        if (!isPlatinumAccount)
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.lock,
                                  color: ConstColors.textColorWhit,
                                  size: 40,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 8),
                    Text(
                      '$selectedType Card ${index + 1}',
                      style: ConstStyle.homeHeading2,
                    ),
                  ],
                );
              },
            ),
          ),
          // Price & Buy Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: SizeConfig.getProportionateScreenWidth(150),

                  child: CustomElevatedButton(
                    text: '₹ 9999',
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
                  // Container(
                  //   padding: const EdgeInsets.symmetric(
                  //     vertical: 12,
                  //     // horizontal: 24,
                  //   ),
                  //   decoration: BoxDecoration(
                  //     // color: Colors.green[50],
                  //     borderRadius: BorderRadius.circular(8),
                  //     border: Border.all(color: Colors.green),
                  //   ),
                  //   child: Text(
                  //     "₹ 9999",
                  //     textAlign: TextAlign.center,
                  //     style: TextStyle(color: Colors.green[900], fontSize: 16),
                  //   ),
                  // ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(13.0),
                child: SizedBox(
                  width: SizeConfig.getProportionateScreenWidth(150),
                  child: CustomElevatedButton(
                    text: 'Buy Now',
                    onPressed: () {
                      Get.offAll(() => PaymentMethodScreen());
                    },
                    backgroundColor: ConstColors.buttoncolors,
                    borderColor: ConstColors.buttoncolors,
                    borderWidth: 1,
                    borderRadius: 5,

                    textStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
