import 'package:flutter/cupertino.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/text_form_field.dart';

import '../../../../theme/theme_helper.dart';

class DobTellUsWidget extends StatelessWidget {
  final double width;
  DobTellUsWidget({required this.width});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          'Date Of Birth : ',
          style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 8),
        Row(
          children: [
            TextFormFieldWithContainer.buildTextFieldDayMonthYear(
              label: "Day",
              hintText: "DD",
              isKeyboardNum: true,
              context: context,
              screenSize: width * 0.125,
              style: theme.textTheme.bodyLarge,
            ),
            SizedBox(width: width * 0.02),
            TextFormFieldWithContainer.buildTextFieldDayMonthYear(
              label: "Month",
              hintText: "MM",
              isKeyboardNum: true,
              context: context,
              screenSize: width * 0.125,
              style: theme.textTheme.bodyLarge,
            ),
            SizedBox(width: width * 0.02),
            TextFormFieldWithContainer.buildTextFieldDayMonthYear(
              label: "Year",
              hintText: "YYYY",
              isKeyboardNum: true,
              context: context,
              screenSize: width * 0.165,
              style: theme.textTheme.bodyLarge,
            ),
          ],
        ),
      ],
    );
  }
}
