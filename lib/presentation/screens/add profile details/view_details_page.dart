import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';

class ViewDetailsScreen extends StatefulWidget {
  const ViewDetailsScreen({super.key});

  @override
  State<ViewDetailsScreen> createState() => _ViewDetailsScreenState();
}

class _ViewDetailsScreenState extends State<ViewDetailsScreen> {
  int _selectedIndex = 0;

  // Toggle this to true to hide the lock icon
  final bool isPlatinumAccount = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      appBar: AppBar(
        leading: const BackButton(color: ConstColors.textColor),
        title: Text('View Details', style: ConstStyle.otpPageText),
        centerTitle: true,
        backgroundColor: ConstColors.textColorWhit,
        foregroundColor: ConstColors.textColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(SizeConfig.getProportionateScreenWidth(13)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            Row(
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage(
                    "assets/images/Profile Image.png",
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Abhishek Singh', style: ConstStyle.otpPageText),
                    Row(
                      children: [
                        Text('Company- ', style: ConstStyle.profilebutton),
                        Text('Deloitte', style: ConstStyle.homeHeading1),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(30)),

            const RowLabelValue(label: 'Select Card', value: 'Elite Pro'),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(20)),

            const RowLabelValue(label: 'Card Type', value: 'Platinum'),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(20)),
            const RowLabelValue(
              label: 'Aadhar Card',
              value: '1234 5678 1234 1234',
            ),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(20)),
            const RowLabelValue(label: 'Pan Card', value: 'DEY24242665'),
            SizedBox(height: SizeConfig.getProportionateScreenHeight(38)),

            // Card Preview with Lock Icon
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "assets/card/Save Card Front Image.png",
                    height: 238,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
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
            const SizedBox(height: 16),

            Center(child: Text('Platinum', style: ConstStyle.cardPageText)),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}

class RowLabelValue extends StatelessWidget {
  final String label;
  final String value;

  const RowLabelValue({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: ConstStyle.homeHeading2),
        Text(value, style: ConstStyle.textFieldDetails),
      ],
    );
  }
}
