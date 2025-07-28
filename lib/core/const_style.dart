import 'package:flutter/material.dart';
import 'const_colors.dart';

class ConstStyle {
  // Headings
  static const TextStyle heading1 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: ConstColors.textColorDark,
  );
  static const TextStyle heading2 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: ConstColors.textColor,
  );
  // otp page text
  static const TextStyle otpPageText = TextStyle(
    fontSize: 23,
    fontWeight: FontWeight.w500,
    color: ConstColors.textColor,
  );

  // Small text
  static const TextStyle smallText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,

    color: ConstColors.textFieldBorderColor,
  );
  static const TextStyle smallText1 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,

    color: ConstColors.textColor,
  );
  static const TextStyle smallText2 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,

    color: ConstColors.buttonBorderColor,
  );

  // Link or clickable text
  static const TextStyle linkText = TextStyle(
    fontSize: 14,
    color: ConstColors.primaryBlue,
    fontWeight: FontWeight.w600,
  );

  // Buttons
  static const TextStyle buttonStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: ConstColors.buttonTextColor,
  );
  // home page

  static const TextStyle cardTextStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: ConstColors.textColor,
  );
  static const TextStyle homeHeading1 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: ConstColors.textFieldBorderColor,
  );
  static const TextStyle homeHeading2 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: ConstColors.textColor,
  );
  // card screen
  static const TextStyle cardPageText = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w500,
    color: ConstColors.textColor,
  );
  static const TextStyle cardPageText1 = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: ConstColors.textColor,
  );
  // Error
  static const TextStyle errorText = TextStyle(
    fontSize: 13,
    color: ConstColors.errorColor,
  );
}
