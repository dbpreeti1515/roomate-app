// full_name_field_tell_us_widget.dart - Widget for full name input
import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
        TextFormField(
          controller: controller.fullNameController,
          onChanged: controller.updateFullName,
          decoration: InputDecoration(
            labelText: "Full Name :",
            hintText: "Full Name",
            border: OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your full name';
            }
            return null;
          },
        ),
      ],
    );
  }
}