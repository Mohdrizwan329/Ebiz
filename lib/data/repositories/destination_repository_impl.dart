// // import 'package:ebiz/data/repositories/destination_repository.dart';
// // import 'package:ebiz/presentation/widgets/destination_data_source.dart';

// // import '../../domain/entities/destination.dart';

// // class DestinationRepositoryImpl implements DestinationRepository {
// //   final DestinationDataSource dataSource;

// //   DestinationRepositoryImpl(this.dataSource);

// //   @override
// //   Future<List<Destination>> getDestinations() async {
// //     return await dataSource.fetchDestinations();
// //   }
// // }

// import 'package:ebiz/core/const_colors.dart';
// import 'package:ebiz/presentation/controllers/register_controller.dart';
// import 'package:ebiz/presentation/screens/register_page.dart';
// import 'package:ebiz/presentation/widgets/custom_rounded_button.dart';
// import 'package:ebiz/presentation/widgets/custom_text_form_field.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:rounded_loading_button_plus/rounded_loading_button.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class ResetPasswordPage extends StatefulWidget {
//   @override
//   State<ResetPasswordPage> createState() => _ResetPasswordPageState();
// }

// class _ResetPasswordPageState extends State<ResetPasswordPage> {
//   final _formKey = GlobalKey<FormState>();
//   final RegisterController controller = Get.put(RegisterController());

//   final RoundedLoadingButtonController _loginController =
//       RoundedLoadingButtonController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: ConstColors.backgroundColorWhite,
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.all(13.w),
//           child: Column(
//             children: [
//               SizedBox(height: 62.h),
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 26.w),
//                 child: SizedBox(
//                   height: 250.h,
//                   width: double.infinity,
//                   child: Image.asset(
//                     "assets/images/Reset Password Image.png",
//                     fit: BoxFit.contain,
//                   ),
//                 ),
//               ),
//               SizedBox(height: 36.h),
//               Obx(
//                 () => Form(
//                   key: _formKey,
//                   child: Column(
//                     children: [
//                       SizedBox(
//                         height: 47.h,
//                         child: CustomTextFormField(
//                           controller: controller.passwordController,
//                           hintText: "Eibz ID/Number",
//                           obscureText: controller.isPasswordHidden.value,
//                           toggleVisibility: controller.togglePasswordVisibility,
//                           showSuffixIcon: true,
//                           validator: (value) {
//                             if (value == null || value.isEmpty) {
//                               return 'Eibz ID/Number cannot be empty';
//                             } else if (value.length < 6) {
//                               return 'Eibz ID/Number must be at least 6 characters';
//                             }
//                             return null;
//                           },
//                         ),
//                       ),
//                       SizedBox(height: 25.h),
//                       SizedBox(
//                         height: 47.h,
//                         child: CustomTextFormField(
//                           controller: controller.passwordController,
//                           hintText: "New Password",
//                           obscureText: controller.isPasswordHidden.value,
//                           toggleVisibility: controller.togglePasswordVisibility,
//                           showSuffixIcon: true,
//                           validator: (value) {
//                             if (value == null || value.isEmpty) {
//                               return 'New Password cannot be empty';
//                             } else if (value.length < 6) {
//                               return 'New Password must be at least 6 characters';
//                             }
//                             return null;
//                           },
//                         ),
//                       ),
//                       SizedBox(height: 25.h),
//                       SizedBox(
//                         height: 47.h,
//                         child: CustomTextFormField(
//                           controller: controller.passwordController,
//                           hintText: "Confirm Password",
//                           obscureText: controller.isPasswordHidden.value,
//                           toggleVisibility: controller.togglePasswordVisibility,
//                           showSuffixIcon: true,
//                           validator: (value) {
//                             if (value == null || value.isEmpty) {
//                               return 'Password cannot be empty';
//                             } else if (value.length < 6) {
//                               return 'Password must be at least 6 characters';
//                             }
//                             return null;
//                           },
//                         ),
//                       ),
//                       SizedBox(height: 91.h),
//                       SizedBox(
//                         height: 45.h,
//                         width: Get.width / 2.3,
//                         child: CustomRoundedLoadingButton(
//                           controller: _loginController,
//                           text: "Submit",
//                           onPressed: () {
//                             if (_formKey.currentState!.validate()) {
//                               _loginController.success();
//                               // Do Reset Logic
//                               Get.offAll(() => RegisterPage());
//                             }
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               SizedBox(height: 30.h),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
