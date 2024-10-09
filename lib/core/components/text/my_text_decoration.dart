import 'package:flutter/material.dart';

class TextFieldDecoration {
  static InputDecoration textFieldWhiteFillWithBorder(
      String hintText, BuildContext context,
      {bool isDense = false}) {
    final screenWidth = MediaQuery.of(context).size.width;
    return InputDecoration(
//isDense: isDense,
      contentPadding: const EdgeInsets.symmetric(
        vertical: 0,
        horizontal: 10,
      ),
      hintText: hintText,
      fillColor: const Color(0xFFF8FAFC),
      filled: true,
      //errorText: null,
      errorStyle: const TextStyle(fontSize: 0),
      hintStyle: TextStyle(
        fontSize: screenWidth * 0.033,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(screenWidth * 0.01),
        borderSide: BorderSide(color: Color(0xff262262)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(screenWidth * 0.01),
        borderSide: BorderSide(color: Color(0xff262262)),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(screenWidth * 0.01),
        borderSide: BorderSide(color: Colors.red),
      ),focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(screenWidth * 0.01),
      borderSide: BorderSide(color: Colors.redAccent
        ,),
    ),


      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(screenWidth * 0.01),
        borderSide: BorderSide(color: Color(0xff2e22ff)),
      ),
    );
  }

  static InputDecoration textFieldWhiteFillWithoutBorder(
      String hintText, BuildContext context,
      {Color? colorHint}) {
    final screenWidth = MediaQuery.of(context).size.width;
    return InputDecoration(
      contentPadding: const EdgeInsets.symmetric(
        vertical: 0,
        horizontal: 10,
      ),
      hintText: hintText,
      fillColor: Colors.white,
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5)
      ),
      hintStyle: TextStyle(
          fontSize: screenWidth * 0.035, color: colorHint ?? Colors.black54),
    );
  }
}
