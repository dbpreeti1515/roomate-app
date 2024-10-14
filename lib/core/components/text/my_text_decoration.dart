import 'package:flutter/material.dart';
import 'package:get/get_common/get_reset.dart';
import 'package:roomate/theme/theme_helper.dart';

import '../../constant/app_colors.dart';

class TextFieldDecoration {


  static InputDecoration textFieldWhiteFillWithoutBorder(
      String hintText, BuildContext context,
      {Color? colorHint}) {
    final screenWidth = MediaQuery.of(context).size.width;
    return InputDecoration(
      contentPadding: const EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 10,
      ),
      hintText: hintText,
      fillColor: Colors.white,
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.grey),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.grey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.grey.withOpacity(0.5)),
      ),
      hintStyle: TextStyle(
          fontSize: screenWidth * 0.040,
          color: colorHint ?? Colors.grey,
          fontWeight: FontWeight.w400,
      ),
    );
  }

  static InputDecoration textFieldDecorationSmall(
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
        borderRadius: BorderRadius.circular(5),
        borderSide: BorderSide(color: Colors.grey),

      ),
      hintStyle: TextStyle(
        fontSize: screenWidth * 0.041,
        color: colorHint ?? Colors.grey,
        fontWeight: FontWeight.w500,

      ),
    );
  }

}
