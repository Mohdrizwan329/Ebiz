import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';
import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:ebiz/presentation/screens/home/home_page.dart';

import 'package:ebiz/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:ebiz/core/utils/size_config.dart';

class SharedCardScreen extends StatefulWidget {
  const SharedCardScreen({super.key});

  @override
  State<SharedCardScreen> createState() => _SharedCardScreenState();
}

class _SharedCardScreenState extends State<SharedCardScreen> {
  final GlobalKey _globalKey = GlobalKey();
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    final double screenWidth = SizeConfig.screenWidth;
    final double screenHeight = SizeConfig.screenHeight;
    final double cardAspectRatio = 16 / 9;
    final double cardImageHeight = (screenWidth / cardAspectRatio).clamp(
      0,
      screenHeight * 0.4,
    );

    return Scaffold(
      backgroundColor: ConstColors.backgroundColorWhite,
      appBar: AppBar(
        backgroundColor: ConstColors.backgroundColorWhite,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Get.offAll(() => HomeScreen());
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: ConstColors.textColor,
            size: 22,
          ),
        ),
        title: Text('Shared Cards', style: ConstStyle.otpPageText),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.getProportionateScreenWidth(13),
          ),
          child: Column(
            children: [
              SizedBox(height: SizeConfig.getProportionateScreenHeight(44)),

              // CARD IMAGE WITH GLOBALKEY FOR SHARING
              RepaintBoundary(
                key: _globalKey,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    SizeConfig.getProportionateScreenWidth(8),
                  ),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.asset(
                      "assets/card/Save Card Front Image.png",
                      width: double.infinity,
                      height: cardImageHeight,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              SizedBox(height: SizeConfig.getProportionateScreenHeight(50)),

              // BUTTONS
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.getProportionateScreenWidth(12),
                ),
                child: Row(
                  children: [
                    _actionButton(Icons.qr_code, "Scan QR Code", _scanQr),
                    _actionButton(Icons.download, "Download", _downloadCard),
                    _actionButton(Icons.share, "Share", _shareCard),
                  ],
                ),
              ),

              const Spacer(),

              // VERIFIED TEXT
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: SizeConfig.getProportionateScreenHeight(8),
                ),
                child: Text(
                  "Verified on : 24 May 2025",
                  style: ConstStyle.homeHeading1,
                ),
              ),
            ],
          ),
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

  // ACTION BUTTON
  Widget _actionButton(IconData icon, String label, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: SizeConfig.getProportionateScreenWidth(110),
          height: SizeConfig.getProportionateScreenHeight(95),
          margin: EdgeInsets.symmetric(
            horizontal: SizeConfig.getProportionateScreenWidth(8),
          ),
          padding: EdgeInsets.symmetric(
            vertical: SizeConfig.getProportionateScreenHeight(13),
          ),
          decoration: BoxDecoration(
            color: ConstColors.cardBorderColor,
            borderRadius: BorderRadius.circular(
              SizeConfig.getProportionateScreenWidth(8),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: ConstColors.textColor),
              SizedBox(height: SizeConfig.getProportionateScreenHeight(6)),
              Text(
                label,
                textAlign: TextAlign.center,
                style: ConstStyle.cardPageText1,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // DOWNLOAD CARD
  Future<void> _downloadCard() async {
    try {
      if (Platform.isAndroid) {
        final status = await Permission.storage.request();
        if (!status.isGranted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Storage permission denied')),
          );
          return;
        }
      }

      RenderRepaintBoundary boundary =
          _globalKey.currentContext!.findRenderObject()
              as RenderRepaintBoundary;
      var image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData = await image.toByteData(format: ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      final directory = Platform.isAndroid
          ? Directory('/storage/emulated/0/Download')
          : await getApplicationDocumentsDirectory();

      final filePath =
          '${directory.path}/saved_card_${DateTime.now().millisecondsSinceEpoch}.png';
      final file = File(filePath);
      await file.writeAsBytes(pngBytes);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('✅ Card downloaded to: $filePath')),
      );
    } catch (e) {
      print("Download error: $e");
    }
  }

  // SHARE CARD
  Future<void> _shareCard() async {
    try {
      RenderRepaintBoundary boundary =
          _globalKey.currentContext!.findRenderObject()
              as RenderRepaintBoundary;
      var image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData = await image.toByteData(format: ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      final directory = await getTemporaryDirectory();
      final filePath = '${directory.path}/shared_card.png';
      final file = File(filePath);
      await file.writeAsBytes(pngBytes);

      await Share.shareXFiles([XFile(file.path)], text: 'Check out my card!');
    } catch (e) {
      print("Share error: $e");
    }
  }

  // OPEN QR SCANNER
  void _scanQr() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const Placeholder()),
    );
  }
}
