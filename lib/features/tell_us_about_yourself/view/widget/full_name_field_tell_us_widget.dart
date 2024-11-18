// full_name_field_tell_us_widget.dart - Widget for full name input
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/text_form_field.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/tell_us_about_ur_controller.dart';

class FullNameFieldTellUsWidget extends StatelessWidget {
  final TellMeAboutUrController controller = Get.put(TellMeAboutUrController());

  FullNameFieldTellUsWidget();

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
          controller: controller.fullNameController,
          onChanged: controller.updateFullName,
        ),
      ],
    );
  }
 }