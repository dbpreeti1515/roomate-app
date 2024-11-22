import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For restricting input to numbers
import 'package:roomate/core/constant/app_colors.dart';
import '../../../../theme/theme_helper.dart';

class RentPerPerson extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  ValueChanged<String> onChanged ;

  RentPerPerson({super.key, this.hintText, this.controller , required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 1.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey), // Add border similar to the image
      ),
      child: Row(
        children: [
          // Icon (Currency symbol)
          Icon(
            Icons.currency_rupee, // You can change to any other currency symbol or icon
            size: screenWidth * 0.06,
            color: Colors.black,
          ),
          SizedBox(width: 8),

          // TextFormField to take integer input
          SizedBox(
            width: 200,
            child: TextFormField(
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly, // Allow only numbers
              ],
              controller: controller ?? TextEditingController(),
              cursorHeight: screenWidth * 0.046,
              textAlign: TextAlign.start,
              style: theme.textTheme.bodyLarge,
              decoration: InputDecoration(
                hintText: hintText ?? "Rent", // Placeholder hintText
                border: InputBorder.none, 
                hintStyle: theme.textTheme.bodyMedium?.copyWith(color: AppColor.grey.withOpacity(0.5))// Remove default border
              ),
              onChanged:onChanged ?? (value){

              },
            ),
          )
          // SizedBox(width: 8),
          // // Static Text "/ month per person"
          // Text(
          //   "/ month per person",
          //   style: theme.textTheme.bodyMedium,
          // ),
        ],
      ),
    );
  }

}
