import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool isBorder;
  final Color borderColor;
  final Color fillColor;

  const MyTextField({
    Key? key,
    required this.controller,
    required this.hintText,
    this.isBorder = false,
    this.borderColor = Colors.grey,
    this.fillColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: fillColor,
        border: isBorder
            ? OutlineInputBorder(
          borderSide: BorderSide(color: borderColor),
          borderRadius: BorderRadius.circular(8.0),
        )
            : InputBorder.none,
        enabledBorder: isBorder
            ? OutlineInputBorder(
          borderSide: BorderSide(color: borderColor),
          borderRadius: BorderRadius.circular(8.0),
        )
            : InputBorder.none,
        focusedBorder: isBorder
            ? OutlineInputBorder(
          borderSide: BorderSide(color: borderColor, width: 2.0),
          borderRadius: BorderRadius.circular(8.0),
        )
            : InputBorder.none,
      ),
    );
  }
}
