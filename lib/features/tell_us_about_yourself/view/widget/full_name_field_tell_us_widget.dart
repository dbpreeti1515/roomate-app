// full_name_field_tell_us_widget.dart - Widget for full name input
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/text_form_field.dart';
import '../../../../theme/theme_helper.dart';
import '../../../profile_multi_screen/profile_details/controller/profile_detail_controller.dart';
import '../../controller/tell_us_about_ur_controller.dart';

class FullNameFieldTellUsWidget extends StatelessWidget {
  final TellMeAboutUrController controller = Get.put(TellMeAboutUrController());

  FullNameFieldTellUsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 16),//
        TextFormFieldWithContainer.buildTextField(
          label: "Full Name : ",
          hintText: "Full Name",
          description: "(We require your full name to personalize your experience, address you properly.)",
          context: context,
          style: theme.textTheme.bodyLarge,
          controller: controller.fullNameController,
          onChanged: controller.updateFullName,
          onFieldSubmitted: (_) {
            FocusScope.of(context).unfocus();
          },
          validator: (value) {
            // Validate full name field
            if (controller.fullName.value.trim().isEmpty) {
              return 'Full name is required';
            } else if (controller.fullName.value.trim().length < 3) {
              return 'Full name must be at least 3 characters long';
            }
            return null;
          },
        ),
        Obx(() {
          return controller.fullNameError.value.isNotEmpty
              ? Align(
                alignment: Alignment.topLeft,
                child: Text(controller.fullNameError.value,
                    textAlign: TextAlign.start,
                    style: const TextStyle(color: Colors.red)),
              )
              : const SizedBox.shrink();
        }),
      ],
    );
  }
}

class FullNameFieldProfileWidget extends StatelessWidget {
  final ProfileDetailController controller = Get.put(ProfileDetailController());

  FullNameFieldProfileWidget();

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
          onEditingComplete: (){
            controller.validateFullName();
          },
          validator: (value) {
            // Validate full name field
            if (controller.fullNameController.text.trim().isEmpty) {
              return 'Full name is required';
            } else if (controller.fullNameController.text.trim().length < 3) {
              return 'Full name must be at least 3 characters long';
            }
            return null;
          },
        ),
        Obx(() {
          return controller.fullNameError.value.isNotEmpty
              ? Align(
            alignment: Alignment.topLeft,
            child: Text(controller.fullNameError.value,
                textAlign: TextAlign.start,
                style: const TextStyle(color: Colors.red)),
          )
              : const SizedBox.shrink();
        }),
      ],
    );
  }
}
