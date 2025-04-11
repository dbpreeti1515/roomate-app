import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:roomate/theme/theme_helper.dart';

import '../../../../core/components/text/my_text_decoration.dart';
import '../../../../core/components/text/my_textfont.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_svg.dart';

class TextFormFieldWithContainer{


  static Widget buildTextField({
    required String label,
     String ? description,
     TextStyle? style,
    required String hintText,
    required BuildContext context,
    Color? colorHeading,
    Color? colorHint,
    String? warningText,
    bool? isKeyboardNum,
    bool? textFormEnabled,
    String? Function(String?)? validator,
    int? maxLine,
    required ValueChanged<String>? onChanged,
     VoidCallback? onEditingComplete,

    TextEditingController? controller,
    ValueChanged<String>? onFieldSubmitted,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final double text1size = screenWidth * 0.041;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        MyHeadingTextRoboto(
          text: label,
          fontWeight: FontWeight.w400,
          fontSize: text1size,
          textAlign: TextAlign.start,
          color: colorHeading ?? Colors.black,
          headingStyle: style,
        ),

        SizedBox(height: MediaQuery.of(context).size.height * 0.01),

        description != null ? MyHeadingTextRoboto(
          text: description,
          fontSize: 12,
          textAlign: TextAlign.start,
          color: Colors.black,
          headingStyle: style,
        )  : SizedBox(),

        SizedBox(height: MediaQuery.of(context).size.height * 0.01),

        SizedBox(
          child: TextFormField(
            validator: validator ?? (value) {
              if (value!.isEmpty) {
                return 'Please enter some text';
              }
              if(warningText != null && value.length < 6){
                return warningText;
              }
              return null;
            },
            onChanged: onChanged ?? (value){},
            controller: controller ?? TextEditingController(),
            cursorHeight: screenWidth * 0.046,
            textAlign: TextAlign.start,
            onEditingComplete: onEditingComplete ?? (){},
            onFieldSubmitted: onFieldSubmitted ?? (_) {
              FocusScope.of(context).unfocus(); // Default behavior to close the keyboard
            },
            keyboardType: isKeyboardNum ?? false
                ? TextInputType.number
                : TextInputType.text,
            enabled: textFormEnabled ?? true,
            decoration: TextFieldDecoration.textFieldWhiteFillWithoutBorder(
                hintText, context,
                colorHint: colorHint ?? Colors.black45),
          ),
        ),
      ],
    );
  }

  // static Widget buildTextFieldDayMonthYear({
  //   required String label,
  //   required String hintText,
  //   required BuildContext context,
  //   required TextEditingController controller,
  //   required FocusNode focusNode,
  //   required double screenSize,
  //   required int maxLength,
  //   required ValueChanged<String>? onChanged,
  //   TextStyle? style,
  //   Color? colorHeading,
  //   Color? colorHint,
  //   String? warningText,
  //   bool? isKeyboardNum,
  // }) {
  //   final screenWidth = MediaQuery.of(context).size.width;
  //   final double text1size = screenWidth * 0.035;
  //
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.center,
  //     children: [
  //       MyHeadingTextRoboto(
  //         text: label,
  //         fontWeight: FontWeight.w500,
  //         fontSize: text1size,
  //         textAlign: TextAlign.start,
  //         color: colorHeading ?? Colors.black,
  //         headingStyle: style,
  //       ),
  //       SizedBox(height: MediaQuery.of(context).size.height * 0.01),
  //       SizedBox(
  //         width: screenSize,
  //         height: screenWidth * 0.09,
  //         child: TextFormField(
  //           controller: controller,
  //           focusNode: focusNode,
  //           cursorHeight: screenWidth * 0.046,
  //           onChanged: onChanged ?? (value){},
  //           textAlign: TextAlign.start,
  //           keyboardType: isKeyboardNum ?? false
  //               ? TextInputType.number
  //               : TextInputType.text,
  //           maxLength: maxLength,
  //           validator: (value) {
  //             if (value!.isEmpty) {
  //               return 'Please enter some text';
  //             }
  //             if (warningText != null && value.length < maxLength) {
  //               return warningText;
  //             }
  //             return null;
  //           },
  //           decoration: TextFieldDecoration.textFieldWhiteFillWithoutBorder(
  //             hintText,
  //             context,
  //             colorHint: colorHint ?? Colors.black45,
  //           ).copyWith(counterText: ""), // Hide counter text
  //         ),
  //       ),
  //     ],
  //   );
  // }

  static Widget buildTextFieldDayMonthYear({
    required String label,
    required String hintText,
    required BuildContext context,
    required TextEditingController controller,
    required FocusNode focusNode,
    required double screenSize,
    required int maxLength,
    String? Function(String?)? validator,
    required ValueChanged<String>? onChanged,
    TextStyle? style,
    Color? colorHeading,

    Color? colorHint,
    String? warningText,
    bool? isKeyboardNum,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final double text1size = screenWidth * 0.035;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        MyHeadingTextRoboto(
          text: label,
          fontWeight: FontWeight.w500,
          fontSize: text1size,
          textAlign: TextAlign.start,
          color: colorHeading ?? Colors.black,
          headingStyle: style,
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.01),
        SizedBox(
          width: screenSize,
          height: screenWidth * 0.09,
          child: TextFormField(
            controller: controller,
            focusNode: focusNode,
            cursorHeight: screenWidth * 0.046,
            onChanged: onChanged,

            validator: validator ?? (value) {
              if (value!.isEmpty) {
                return 'Please enter Valid Number';
              }
              if(warningText != null){
                return warningText;
              }
              return null;
            },

            textAlign: TextAlign.start,
            keyboardType: isKeyboardNum ?? false ? TextInputType.number : TextInputType.text,
            maxLength: maxLength,
            inputFormatters: [ // Optional: Limit input to numeric values only
              FilteringTextInputFormatter.digitsOnly,
            ],

            decoration: TextFieldDecoration.textFieldWhiteFillWithoutBorder(
              hintText,
              context,
              colorHint: colorHint ?? Colors.black45,
            ).copyWith(counterText: ""), // Hide counter text
          ),
        ),
      ],
    );
  }



  static Widget buildTextFieldDescription({
    TextStyle? style,
    double? screenSize,
    int? maxLine,
    required String hintText,
    required BuildContext context,
    Color? colorHeading,
    Color? colorHint,
    String? warningText,
    bool? isKeyboardNum,
    String? Function(String?)? validator,

    required ValueChanged<String>? onChanged,
    required TextEditingController controller, // Now required
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final double text1size = screenWidth * 0.035;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextFormField(
          maxLines: maxLine ?? 3,
          validator: validator ?? (value) {
            if (value!.isEmpty) {
              return 'Please enter some text';
            }
            if (warningText != null && value.length < 6) {
              return warningText;
            }
            return null;
          },
          controller: controller,
          onChanged: onChanged,
          cursorHeight: screenWidth * 0.046,
          textAlign: TextAlign.start,
          keyboardType: isKeyboardNum ?? false
              ? TextInputType.number
              : TextInputType.text,
          enabled: true,
          style: style ?? theme.textTheme.bodyLarge,
          decoration: TextFieldDecoration.textFieldWhiteFillWithoutBorder(
            hintText,
            context,
            colorHint: colorHint ?? Colors.black45,
          ),
        ),
      ],
    );
  }


  static Widget buildTextFieldWithPrefix({
    TextStyle? style,
    required String hintText,
    required BuildContext context,
    Color? colorHeading,
    Color? colorHint,
    String? warningText,
    bool? isKeyboardNum,
    String? svgIcon,
    TextEditingController? controller,
  }) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return TextField(
      readOnly:  false,
      autocorrect: true,
      autofocus: false,
      onChanged: (value) {

      },
      decoration: InputDecoration(
        isDense: true, // Reduces the height of the input box
        contentPadding: EdgeInsets.symmetric(
          horizontal: width * 0.02,
          vertical: height * 0.001, // Decrease this value to further reduce height
        ),
        hintText: hintText,
        hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColor.grey),
        prefixIcon: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.01,
            vertical: height * 0.009,
          ),
          child: Padding(
            padding:  EdgeInsets.all(width*0.01),
            child: SvgPicture.asset(
              svgIcon!,
              width: 10,
              height: 10,
            ),
          ),
        ),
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
      ),
    );
  }

}