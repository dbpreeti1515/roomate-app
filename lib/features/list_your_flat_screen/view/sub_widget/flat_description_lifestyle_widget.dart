import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';
import '../../../tell_us_about_yourself/view/widget/text_form_field.dart';
import '../../controller/list_your_flat_controller.dart';

class FlatDescriptionSection extends StatelessWidget {
  final ListYourFlatController controller;
  double sectionSpacing = 16.0;
  double smallSpacing = 8.0;
  double largeSpacing = 24.0;
  FlatDescriptionSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final TextEditingController descriptionController =
    TextEditingController(text: controller.flatDescription.value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Flat Description', style: theme.textTheme.bodyLarge),
        SizedBox(height: smallSpacing),
        Text(
          'Briefly describe your flat in 300 characters.',
          style: theme.textTheme.bodyMedium,
        ),
        SizedBox(height: smallSpacing),
        TextFormFieldWithContainer.buildTextFieldDescription(
          maxLine: 5,
          hintText: 'Write a short description about your flat...',
          context: context,
          controller: descriptionController,
          onChanged: (value) {
            controller.updateFlatDescription(value);
            controller.updateIsReadyToSubmit();
          },
        ),
      ],
    );
  }
}
