import 'package:flutter/cupertino.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/text_form_field.dart';

import '../../../../core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';

class LocationsFieldTellUsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          'Location : ',
          style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: width*0.041
          )     ),
        SizedBox(height: 8),
        TextFormFieldWithContainer.buildTextFieldWithPrefix(
          hintText: 'Location',
          context: context,
          svgIcon: AppSvg.location_circle,
        ),
      ],
    );
  }
}
