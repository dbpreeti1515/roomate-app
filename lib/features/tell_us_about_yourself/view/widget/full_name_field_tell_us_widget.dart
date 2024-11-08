import 'package:flutter/cupertino.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/text_form_field.dart';

import '../../../../theme/theme_helper.dart';

class FullNameFieldTellUsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 16),
        TextFormFieldWithContainer.buildTextField(
          label: "Full Name : ",
          hintText: "Full Name",
          context: context,
          style: theme.textTheme.bodyLarge,
        ),
      ],
    );
  }
}
