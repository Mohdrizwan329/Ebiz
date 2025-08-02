import 'package:ebiz/core/themes/const_colors.dart';
import 'package:ebiz/core/utils/const_style.dart';
import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class CustomDropdownFormField extends StatelessWidget {
  final String? value;
  final List<String> items;
  final String hintText;
  final void Function(String?)? onChanged;
  final String? Function(String?)? validator;

  const CustomDropdownFormField({
    Key? key,
    required this.value,
    required this.items,
    required this.hintText,
    required this.onChanged,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField2<String>(
      isExpanded: true,
      value: value,
      validator: validator,
      decoration: InputDecoration(
        filled: true,
        fillColor: ConstColors.textColorWhit,
        hintText: hintText,
        hintStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
        contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 1),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(
            color: ConstColors.textFieldBorderColor,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(
            color: ConstColors.textFieldBorderColor,
            width: 1,
          ),
        ),
      ),
      buttonStyleData: const ButtonStyleData(
        padding: EdgeInsets.only(right: 5),
        height: 47,
      ),
      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
          color: ConstColors.textColorWhit,
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 0),
      ),
      items: items
          .map(
            (item) => DropdownMenuItem<String>(
              value: item,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(item, style: ConstStyle.smallText),
              ),
            ),
          )
          .toList(),
      selectedItemBuilder: (context) {
        return items.map((item) {
          return Align(
            alignment: Alignment.centerLeft,
            child: Text(item, style: ConstStyle.smallText),
          );
        }).toList();
      },
      onChanged: onChanged,
      hint: Align(
        alignment: Alignment.centerLeft,
        child: Text(hintText, style: ConstStyle.smallText),
      ),
    );
  }
}
