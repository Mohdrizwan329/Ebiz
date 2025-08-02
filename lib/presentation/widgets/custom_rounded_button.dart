import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:flutter/material.dart';
import 'package:rounded_loading_button_plus/rounded_loading_button.dart';

class CustomRoundedLoadingButton extends StatelessWidget {
  final RoundedLoadingButtonController controller;
  final String text;
  final VoidCallback onPressed;
  final Color color;
  final double borderRadius;

  const CustomRoundedLoadingButton({
    Key? key,
    required this.controller,
    required this.text,
    required this.onPressed,
    this.color = ConstColors.buttonColor,
    this.borderRadius = 12.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RoundedLoadingButton(
      controller: controller,
      color: color,
      borderRadius: borderRadius,
      child: Text(text, style: ConstStyle.buttonStyle),
      onPressed: onPressed,
    );
  }
}
