import 'package:ebiz/core/utils/const_style.dart';
import 'package:flutter/material.dart';

class CustomOtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode? nextFocus;
  final ValueChanged<String>? onChanged;
  final bool isError;

  const CustomOtpBox({
    Key? key,
    required this.controller,
    required this.focusNode,
    this.nextFocus,
    this.onChanged,
    this.isError = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 45,
      height: 45,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        maxLength: 1,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        textAlignVertical: TextAlignVertical.center,
        style: ConstStyle.otpTextStyle,
        onChanged: (value) {
          if (value.isNotEmpty) {
            // Move to next only if current has a value
            if (nextFocus != null) {
              FocusScope.of(context).requestFocus(nextFocus);
            } else {
              focusNode.unfocus();
            }
            onChanged?.call(value);
          }
        },
        decoration: InputDecoration(
          counterText: "",
          contentPadding: EdgeInsets.zero,
          filled: true,
          fillColor: Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: isError ? Colors.red : const Color(0xFF737373),
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: isError ? Colors.red : Colors.blue,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
