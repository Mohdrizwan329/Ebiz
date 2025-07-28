import 'package:ebiz/core/const_colors.dart';
import 'package:ebiz/core/const_style.dart';
import 'package:ebiz/core/utils/size_config.dart';
import 'package:ebiz/presentation/widgets/custom_bottom_nav.dart';
import 'package:flutter/material.dart';

class SavedCardScreen extends StatefulWidget {
  const SavedCardScreen({super.key});

  @override
  State<SavedCardScreen> createState() => _SavedCardScreenState();
}

class _SavedCardScreenState extends State<SavedCardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      appBar: AppBar(
        backgroundColor: ConstColors.backgroundColorWhite,
        elevation: 0,
        leading: Icon(
          Icons.arrow_back_ios_new,
          color: ConstColors.textColor,
          size: 22,
        ),
        title: Text('Saved Cards', style: ConstStyle.otpPageText),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.getProportionateScreenWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: SizeConfig.getProportionateScreenHeight(22),
                    ),
                    Text('Front Card', style: ConstStyle.cardPageText),
                    SizedBox(
                      height: SizeConfig.getProportionateScreenHeight(20),
                    ),

                    // Front Card Image (with aspect ratio)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Image.asset(
                          "assets/card/Save Card Front Image.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    SizedBox(
                      height: SizeConfig.getProportionateScreenHeight(20),
                    ),
                    Text('Back Card', style: ConstStyle.cardPageText),
                    SizedBox(
                      height: SizeConfig.getProportionateScreenHeight(20),
                    ),

                    // Back Card Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Image.asset(
                          "assets/card/Save Card Back Image.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Sticky footer text
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: SizeConfig.getProportionateScreenHeight(12),
              ),
              child: Text(
                'Verified on : 20 May 2025',
                style: ConstStyle.homeHeading1,
              ),
            ),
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
