import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/components/text/my_text_decoration.dart';
import '../../../../core/components/text/my_textfont.dart';

class TextFormFieldWithContainer{


  static Widget buildTextField({
    required String label,
    required String hintText,
    required BuildContext context,
    Color? colorHeading,
    Color? colorHint,
    String? warningText,
    bool? isKeyboardNum,
    TextEditingController? controller,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final double text1size = screenWidth * 0.035;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyHeadingTextRoboto(
          text: label,
          fontWeight: FontWeight.bold,
          fontSize: text1size,
          textAlign: TextAlign.start,
          color: colorHeading ?? Colors.black,
        ),

        SizedBox(height: MediaQuery.of(context).size.height * 0.01),

        SizedBox(
          child: TextFormField(
            validator: (value) {
              if (value!.isEmpty) {
                return 'Please enter some text';
              }
              if(warningText != null && value.length < 6){
                return warningText;
              }
              return null;
            },
            controller: controller ?? TextEditingController(),
            cursorHeight: screenWidth * 0.046,
            textAlign: TextAlign.start,
            keyboardType: isKeyboardNum ?? false
                ? TextInputType.number
                : TextInputType.text,
            enabled: true,
            decoration: TextFieldDecoration.textFieldWhiteFillWithoutBorder(
                hintText, context,
                colorHint: colorHint ?? Colors.black45),
          ),
        ),
      ],
    );
  }
}