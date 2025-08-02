import 'dart:async';
import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/controllers/login%20controller/register_controller.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:ebiz/presentation/widgets/custom_button.dart';
import 'package:ebiz/presentation/widgets/custom_dropdown_form_field.dart';
import 'package:ebiz/presentation/widgets/custom_rounded_button.dart';
import 'package:ebiz/presentation/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rounded_loading_button_plus/rounded_loading_button.dart';

class AddDetailsPage extends StatefulWidget {
  const AddDetailsPage({super.key});

  @override
  State<AddDetailsPage> createState() => _AddDetailsPageState();
}

class _AddDetailsPageState extends State<AddDetailsPage> {
  int _selectedIndex = 0;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? selectedValue;
  String? selectedValue1;

  final RegisterController controller = Get.put(RegisterController());
  final RoundedLoadingButtonController _loginController =
      RoundedLoadingButtonController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController companyController = TextEditingController();
  final TextEditingController aadharController = TextEditingController();
  final TextEditingController panController = TextEditingController();

  void _onButtonPressed(
    RoundedLoadingButtonController controller, {
    bool shouldFail = false,
  }) {
    Timer(const Duration(seconds: 2), () {
      if (shouldFail) {
        controller.error();
      } else {
        controller.success();
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _loginController.stateStream.listen((state) {
      debugPrint("Login Button State: $state");
    });
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // important for responsive UI

    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      appBar: AppBar(
        backgroundColor: ConstColors.backgroundColorWhite,
        elevation: 0,
        leading: const BackButton(color: ConstColors.textColor),
        title: Text("Add Details", style: ConstStyle.otpPageText),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(SizeConfig.getProportionateScreenWidth(13)),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: SizeConfig.getProportionateScreenWidth(50),
                  backgroundImage: const AssetImage(
                    "assets/images/Profile Image.png",
                  ),
                ),
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                  padding: EdgeInsets.all(
                    SizeConfig.getProportionateScreenWidth(4),
                  ),
                  child: Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                    size: SizeConfig.getProportionateScreenWidth(20),
                  ),
                ),
              ],
            ),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),

            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Name", style: ConstStyle.textFieldDetails),
                  SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
                  SizedBox(
                    height: SizeConfig.getProportionateScreenHeight(47),
                    child: CustomTextFormField(
                      keyboardType: TextInputType.text,
                      controller: nameController,
                      hintText: "Abhay Singh",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Name cannot be empty';
                        } else if (value.length < 6) {
                          return 'Name must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: SizeConfig.getProportionateScreenHeight(12)),

                  Text("Company Name", style: ConstStyle.textFieldDetails),
                  SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
                  SizedBox(
                    height: SizeConfig.getProportionateScreenHeight(47),
                    child: CustomTextFormField(
                      keyboardType: TextInputType.text,
                      controller: companyController,
                      hintText: "Deloitte",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Company cannot be empty';
                        } else if (value.length < 6) {
                          return 'Company must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: SizeConfig.getProportionateScreenHeight(12)),

                  Text("Select Card", style: ConstStyle.textFieldDetails),
                  SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
                  SizedBox(
                    height: SizeConfig.getProportionateScreenHeight(47),
                    child: CustomDropdownFormField(
                      value: selectedValue,
                      items: ['Personal', 'Business', 'Other'],
                      hintText: "Elite Pro",
                      onChanged: (value) {
                        setState(() => selectedValue = value);
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please select an option";
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: SizeConfig.getProportionateScreenHeight(12)),

                  Text("Card Type", style: ConstStyle.textFieldDetails),
                  SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
                  SizedBox(
                    height: SizeConfig.getProportionateScreenHeight(47),
                    child: CustomDropdownFormField(
                      value: selectedValue1,
                      items: ['Personal', 'Business', 'Other'],
                      hintText: "Platinum",
                      onChanged: (value) {
                        setState(() => selectedValue1 = value);
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please select an option";
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: SizeConfig.getProportionateScreenHeight(12)),

                  Text("Aadhar Card", style: ConstStyle.textFieldDetails),
                  SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
                  SizedBox(
                    height: SizeConfig.getProportionateScreenHeight(47),
                    child: CustomTextFormField(
                      keyboardType: TextInputType.number,
                      controller: aadharController,
                      hintText: "1234 5678 1234 1234",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Aadhar cannot be empty';
                        } else if (value.length < 16) {
                          return 'Aadhar must be at least 16 characters';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: SizeConfig.getProportionateScreenHeight(12)),

                  Text("Pan Card", style: ConstStyle.textFieldDetails),
                  SizedBox(height: SizeConfig.getProportionateScreenHeight(10)),
                  SizedBox(
                    height: SizeConfig.getProportionateScreenHeight(47),
                    child: CustomTextFormField(
                      keyboardType: TextInputType.text,
                      controller: panController,
                      hintText: "DEY24242665",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'PAN cannot be empty';
                        } else if (value.length < 6) {
                          return 'PAN must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: SizeConfig.getProportionateScreenHeight(30)),

                  Center(
                    child: SizedBox(
                      height: SizeConfig.getProportionateScreenHeight(40),
                      width: SizeConfig.getProportionateScreenWidth(178),
                      child: CustomElevatedButton(
                        text: 'Submit',
                        onPressed: () {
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

                  SizedBox(height: SizeConfig.getProportionateScreenHeight(20)),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }
}
