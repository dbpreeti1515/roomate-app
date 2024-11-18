import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:roomate/features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/text_form_field.dart';

import '../../../../theme/theme_helper.dart';

class BioFieldTellUsWidget extends StatelessWidget {
  final double width;

  BioFieldTellUsWidget({required this.width});
  TellMeAboutUrController controller = Get.put(TellMeAboutUrController());
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          'Add Your Bio : ',
          style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: width*0.041
          )),
        SizedBox(height: 8),
        Text(
          'Describe yourself in a few words to let others know who you are!',
          style: theme.textTheme.bodySmall,
        ),
        SizedBox(height: 8),
        TextFormFieldWithContainer.buildTextFieldDescription(
          hintText: "Write a short description about yourself...",
          context: context,
          onChanged: controller.updateFullName,
          screenSize: width * 0.12,
          style: theme.textTheme.bodyLarge,
        ),
      ],
    );
  }
}
