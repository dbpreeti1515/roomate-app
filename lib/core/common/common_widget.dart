import 'package:flutter/cupertino.dart' as cupertino;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../theme/theme_helper.dart';
import '../components/text/my_textfont.dart';
import '../constant/app_colors.dart';

class CW {
  ///For Full Size Use In Column Not In ROW
  static Widget commonElevatedButton({
    double? height,
    double? width,
    EdgeInsetsGeometry? buttonMargin,
    EdgeInsetsGeometry? contentPadding,
    double? borderRadius,
    Color? splashColor,
    bool wantContentSizeButton = true,
    Color? buttonColor,
    double? elevation,
    required VoidCallback onPressed,
    required Widget child,
  }) {
    return Container(
      height: wantContentSizeButton ? height : 54,
      width: wantContentSizeButton ? width : double.infinity,
      margin: buttonMargin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius ?? 10),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: elevation ?? 0,
          padding: contentPadding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 10),
          ),
          backgroundColor: buttonColor ?? theme.primaryColor,
          foregroundColor: splashColor ?? Colors.white12,
          shadowColor: Colors.transparent,
        ),
        child: child,
      ),
    );
  }

  static Widget commonTextField({
    bool? obscureText,
    double? elevation,
    String? hintText,
    String? lableText,
    String? prefixText,
    TextAlign? textAlign,
    EdgeInsetsGeometry? contentPadding,
    TextEditingController? controller,
    int? maxLines,
    int? maxLength,
    double? cursorHeight,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool wantBorder = true,
    Color? borderColor,
    ValueChanged<String>? onChanged,
    FormFieldValidator<String>? validator,
    Color? fillColor,
    Color? initialBorderColor,
    double? initialBorderWidth,
    TextInputType? keyboardType,
    double? borderRadius,
    double? maxHeight,
    TextStyle? hintStyle,
    TextStyle? lableStyle,
    TextStyle? style,
    GestureTapCallback? onTap,
    List<TextInputFormatter>? inputFormatters,
    TextCapitalization textCapitalization = TextCapitalization.none,
    bool autofocus = false,
    bool readOnly = false,
    FocusNode? focusNode,
    BuildContext?  context ,
  }) {
    return TextFormField(
      onTap: onTap,
      focusNode: focusNode,
      controller: controller,
      onChanged: onChanged ??
          (value) {
            value = value.trim();
            if (value.isEmpty || value.replaceAll(" ", "").isEmpty) {
              controller?.text = "";
            }
          },
      validator: validator,
      maxLength: maxLength,
      maxLines: maxLines,
      textAlign: textAlign ?? TextAlign.start,
      obscureText: obscureText ?? false,
      keyboardType: keyboardType ?? TextInputType.streetAddress,
      readOnly: readOnly,
      autofocus: autofocus,
      inputFormatters: inputFormatters,
      textCapitalization: textCapitalization,
      style: style ?? theme.textTheme.bodyMedium!.copyWith(color: Colors.black),
      decoration: InputDecoration(
        hintText: hintText,
        fillColor: fillColor ?? Colors.white,
        alignLabelWithHint: true,
        filled: true,
        prefixIcon: prefixIcon,
        prefixText: prefixText,
        suffixIcon: suffixIcon,
        labelText: lableText,

        labelStyle: lableStyle ??
            theme.textTheme.bodyMedium!.copyWith(color: Colors.black),
        contentPadding:
            contentPadding ?? const EdgeInsets.symmetric(horizontal: 10),
        hintStyle: hintStyle ??
            theme
                .textTheme
                .bodyMedium
                ?.copyWith(color: Colors.black),
        focusedBorder: OutlineInputBorder(
            borderSide: wantBorder
                ? BorderSide(color: borderColor??Colors.black26, width: 2)
                : BorderSide.none,
            borderRadius: BorderRadius.circular(borderRadius ?? 12)),
        disabledBorder: OutlineInputBorder(
            borderSide: wantBorder
                ? BorderSide(color: borderColor??theme.primaryColor, width: 2)
                : BorderSide.none,
            borderRadius: BorderRadius.circular(borderRadius ?? 5)),
        border: OutlineInputBorder(
            borderSide: wantBorder
                ? BorderSide(color: borderColor??AppColor.grey, width: 2)
                : BorderSide.none,
            borderRadius: BorderRadius.circular(borderRadius ?? 5)),
        enabledBorder: OutlineInputBorder(
            borderSide: wantBorder
                ? BorderSide(
                    color: initialBorderColor ?? theme.primaryColor,
                    width: initialBorderWidth ?? 1)
                : BorderSide.none,
            borderRadius: BorderRadius.circular(borderRadius ?? 5)),
        errorBorder: OutlineInputBorder(
            borderSide: wantBorder
                ? BorderSide(color: Colors.red, width: 2)
                : BorderSide.none,
            borderRadius: BorderRadius.circular(borderRadius ?? 5)),
      ),
    );
  }

  static Widget commonTextFieldPassword({
    bool? obscureText,
    double? elevation,
    String? hintText,
    String? lableText,
    TextAlign? textAlign,
    EdgeInsetsGeometry? contentPadding,
    TextEditingController? controller,
    int? maxLength,
    double? cursorHeight,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool wantBorder = true,
    ValueChanged<String>? onChanged,
    FormFieldValidator<String>? validator,
    Color? fillColor,
    Color? initialBorderColor,
    double? initialBorderWidth,
    TextInputType? keyboardType,
    double? borderRadius,
    double? maxHeight,
    TextStyle? hintStyle,
    TextStyle? lableStyle,
    TextStyle? style,
    GestureTapCallback? onTap,
    List<TextInputFormatter>? inputFormatters,
    TextCapitalization textCapitalization = TextCapitalization.none,
    bool autofocus = false,
    bool readOnly = false,
    FocusNode? focusNode,
  }) {
    return TextFormField(
      focusNode: focusNode,
      cursorHeight: cursorHeight,
      onTap: onTap,
      controller: controller,
      onChanged: onChanged ??
          (value) {
            value = value.trim();
            if (value.isEmpty || value.replaceAll(" ", "").isEmpty) {
              controller?.text = "";
            }
          },
      validator: validator,
      maxLength: maxLength,
      textAlign: textAlign ?? TextAlign.start,
      obscureText: obscureText ?? false,
      keyboardType: keyboardType ?? TextInputType.streetAddress,
      readOnly: readOnly,
      autofocus: autofocus,
      inputFormatters: inputFormatters,
      textCapitalization: textCapitalization,
      style: style ?? theme.textTheme.bodyMedium!.copyWith(color: Colors.black),
      decoration: InputDecoration(
        hintText: hintText,
        fillColor: fillColor ?? Colors.white,
        alignLabelWithHint: true,
        filled: true,
        prefix: prefixIcon,
        suffixIcon: suffixIcon,
        labelText: lableText,
        labelStyle: lableStyle ??
            theme.textTheme.bodyMedium!.copyWith(color: theme.primaryColor),
        contentPadding:
            contentPadding ?? const EdgeInsets.symmetric(horizontal: 20),
        hintStyle: hintStyle ??
            theme
                .textTheme
                .bodyMedium
                ?.copyWith(color: Colors.black),
        focusedBorder: OutlineInputBorder(
            borderSide: wantBorder
                ? BorderSide(color: theme.primaryColor, width: 2)
                : BorderSide.none,
            borderRadius: BorderRadius.circular(borderRadius ?? 5)),
        disabledBorder: OutlineInputBorder(
            borderSide: wantBorder
                ? BorderSide(color: theme.primaryColor, width: 2)
                : BorderSide.none,
            borderRadius: BorderRadius.circular(borderRadius ?? 5)),
        border: OutlineInputBorder(
            borderSide: wantBorder
                ? BorderSide(color: theme.primaryColor, width: 2)
                : BorderSide.none,
            borderRadius: BorderRadius.circular(borderRadius ?? 5)),
        enabledBorder: OutlineInputBorder(
            borderSide: wantBorder
                ? BorderSide(
                    color: initialBorderColor ?? theme.primaryColor,
                    width: initialBorderWidth ?? 1)
                : BorderSide.none,
            borderRadius: BorderRadius.circular(borderRadius ?? 5)),
        errorBorder: OutlineInputBorder(
            borderSide: wantBorder
                ? BorderSide(color: Colors.red, width: 2)
                : BorderSide.none,
            borderRadius: BorderRadius.circular(borderRadius ?? 5)),
      ),
    );
  }

  static Widget commonSwitchView(
          {required bool changeValue,
          required ValueChanged<bool>? onChanged}) =>
      cupertino.CupertinoSwitch(
        value: changeValue,
        onChanged: onChanged,
        activeColor: theme.primaryColor,
        thumbColor: changeValue ? Colors.black : Colors.white,
        trackColor: Colors.grey,
      );



  // Helper method to build radio button sections
  static Widget buildRadioSection({
    required BuildContext context,
    required String title,
    required List<String> options,
    required RxString selectedValue, // Pass RxString for reactivity
    required Function(String) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title
        Text(title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),),
        SizedBox(height: 8),

        // Horizontal scrolling for radio buttons
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Column(
            children: options.map((option) {
              return Padding(
                padding: const EdgeInsets.only(
                    right: 1.0), // Add some spacing between item
                child: Obx(
                      () => SizedBox(
                    width: 200, // Set a fixed width for each RadioListTile
                    child: RadioListTile<String>(
                      value: option,
                      groupValue: selectedValue.value, // Use the reactive value
                      title: Text(option,
                        style:
                        theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),), // Display the option
                      onChanged: (value) {
                        onChanged(value!);
                      },
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  // Helper method to build checkbox sections
  static Widget buildCheckboxSection({
    required BuildContext context,
    required String title,
    required List<String> options,
    required RxList<String> selectedValues,
    required Function(String) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
        SizedBox(height: 8),
        // Constrain the Row or List to avoid infinite width
        SizedBox(
          width: double.infinity,
          child: Wrap(
            alignment: WrapAlignment.start,
            children: options.map((option) {
              return Obx(() => SizedBox(
                width: MediaQuery.of(context).size.width * 0.3,
                child: CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  controlAffinity: ListTileControlAffinity.leading, // Align the checkbox next to the text
                  title: Text(option, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),),
                  value: selectedValues.contains(option),
                  checkColor: Colors.white,
                  onChanged: (bool? value) {
                    if (value == true) {
                      onChanged(option);
                    } else {
                      selectedValues.remove(option);
                    }
                  },
                ),
              ));
            }).toList(),
          ),
        ),
      ],
    );
  }

// Helper method to build the age range section
  static Widget buildAgeRangeSection(BuildContext context, {
    required String title,
    TextEditingController? minAgeController,
    TextEditingController? maxAgeController,
    int? maxLines,
    int? maxLength,
    double? cursorHeight,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool wantBorder = true,
    Color? borderColor,
    ValueChanged<String>? onChanged,
    FormFieldValidator<String>? validator,
    Color? fillColor,
    Color? initialBorderColor,
    double? initialBorderWidth,
    TextInputType? keyboardType,
  }) {

    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 8),

        Row(
          crossAxisAlignment: cupertino.CrossAxisAlignment.center,
          mainAxisAlignment: cupertino.MainAxisAlignment.center,
          children: [
            // TextFormField for minimum age
            Container(
              width: width*0.11, // Set a fixed width to make it small
              height: height*0.0451, // Set a fixed width to make it small

              // child: TextFormField(
              //   keyboardType: TextInputType.number,
              //   onChanged: onChanged ??
              //           (value) {
              //         value = value.trim();
              //         if (value.isEmpty || value.replaceAll(" ", "").isEmpty) {
              //           minAgeController?.text = "";
              //         }
              //       },
              //   validator: validator,
              //   maxLength: maxLength,
              //   controller : minAgeController,
              //   maxLines: maxLines,
              //   decoration: InputDecoration(
              //     hintText: '20',
              //     hintStyle: theme.textTheme.bodyLarge?.copyWith(
              //         color: Colors.grey,
              //         fontWeight: FontWeight.w500
              //     ),
              //     contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              //     border: OutlineInputBorder(),
              //   ),
              // ),
              child:   Container(
                width: width * 0.24,
                height: height * 0.0451,
                padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width * 0.03),
                  border: Border.all(
                    color: Colors.grey,
                  ),
                ),
                child: TextFormField(
                  controller: minAgeController,
                  keyboardType: TextInputType.number,

                  decoration: InputDecoration(
                    hintText: '20',
                    border: InputBorder.none,
                    counterStyle: const TextStyle(height: double.minPositive),
                    counterText: "",
                    hintStyle: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                    contentPadding: EdgeInsets.only(
                        top: width * 0.01, bottom: width * 0.026, left: width * 0.012),
                  ),
                  onChanged: onChanged ??
                          (value) {
                        value = value.trim();
                        if (value.isEmpty || value.replaceAll(" ", "").isEmpty) {
                          minAgeController?.text = "";
                        }
                      },
                  validator: validator,
                  maxLength: 2,
             //     maxLines: 1,
                ),
              ),
            ),
            SizedBox(width: 8),

            // 'Years' text
            Text('Years', style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500
            )
            ),

            SizedBox(width: 8),

            // 'to' text
            Text('to', style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500
            )
            ),

            SizedBox(width: 8),

            // TextFormField for maximum age
            Container(
              width: width * 0.13,
              height: height * 0.0451,
              padding: EdgeInsets.symmetric(horizontal: width * 0.01),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(width * 0.03),
                border: Border.all(
                  color: Colors.grey,
                ),
              ),
              child: TextFormField(
                keyboardType: TextInputType.number,
                controller : maxAgeController,
                maxLength: 2,
                textAlign: TextAlign.center,
                decoration:  InputDecoration(
                 hintText: '45',
                 border: InputBorder.none,
                 counterStyle: const TextStyle(height: double.minPositive),
                 counterText: "",
                 hintStyle: theme.textTheme.bodyLarge?.copyWith(
                 color: Colors.grey,
                 fontWeight: FontWeight.w500,
                    ),
                    // contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                ),
                  onChanged: onChanged ??
                          (value) {
                        value = value.trim();
                        if (value.isEmpty || value.replaceAll(" ", "").isEmpty) {
                          maxAgeController?.text = "";
                        }
                      }
              ),
            ),

            SizedBox(width: 8),

            // 'Years' text after the second TextFormField
            Text('Years', style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500
            )),
          ],
        ),

      ],
    );

  }

}

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  double? horizontalPadding;
  double? verticalPadding;
  Color? colour;
  Color? textColour;
  bool transparent;
  CustomButton({super.key, required this.text, required this.onPressed, this.horizontalPadding,   this.verticalPadding,
    this.colour,
    this.textColour,
    this.transparent = false});
  @override
  Widget build(BuildContext context) {
    final heights = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return ElevatedButton(

        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: transparent?Colors.transparent:colour ??  AppChatColor.purple,
          elevation: 0, // Remove elevation to avoid shadow
          shadowColor: Colors.transparent, // Remove shadow color// Background color
          // foregroundColor: Colors.white, // Text color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(width * 0.1),
            side: BorderSide(color: colour??AppChatColor.appColorPink, width: 2.0),
          ),
          padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding ?? width * 0.1,
              vertical:verticalPadding?? heights * 0.036), // Padding inside the button
        ),
        // child: Text(
        //   text,
        //   style: theme.textTheme.titleMedium!.copyWith(
        //       color: transparent?AppChatColor.appColorPink:textColour??Colors.white,
        //     fontWeight: FontWeight.w600,
        //       ),
        // )
        child:  MySubHeadingText(
          text: text,
          fontSize: width * 0.035,
          color: transparent?AppChatColor.appColorPink:textColour??Colors.white,
          fontWeight: FontWeight.w600,
        )
    );
  }
}
