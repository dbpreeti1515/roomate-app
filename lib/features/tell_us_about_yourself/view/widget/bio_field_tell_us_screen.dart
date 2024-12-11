import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../profile_multi_screen/profile_details/controller/profile_detail_controller.dart';
import '../../controller/tell_us_about_ur_controller.dart';
import 'text_form_field.dart';
import '../../../../theme/theme_helper.dart';

class BioFieldTellUsWidget extends StatelessWidget {
  final double width;

  BioFieldTellUsWidget({required this.width});

  final TellMeAboutUrController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final TextEditingController bioController =
    TextEditingController(text: controller.bio.value);

    // Keep controller and bio in sync
    bioController.addListener(() {
      controller.updateBio(bioController.text);
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          'Add Your Bio : ',
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: width * 0.041,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Describe yourself in a few words to let others know who you are!',
          style: theme.textTheme.bodySmall,
        ),
        SizedBox(height: 8),
        TextFormFieldWithContainer.buildTextFieldDescription(
          hintText: "Write a short description about yourself...",
          context: context,
          onChanged: (value) {
            controller.updateBio(value);
          },
          controller: bioController,
          screenSize: width * 0.12,
          style: theme.textTheme.bodyLarge,
          validator: (value) {
            // Validate full name field
            if (controller.bio.value.trim().isEmpty) {
              return 'Describe Yourself';
            }
            return null;
          },
        ),
        Obx(() {
          return controller.bioError.value.isNotEmpty
              ? Align(
            alignment: Alignment.topLeft,
            child: Text(controller.bioError.value,
                textAlign: TextAlign.start,
                style: const TextStyle(color: Colors.red)),
          )
              : const SizedBox.shrink();
        }),
      ],
    );
  }
  
}

class BioFieldProfileWidget extends StatelessWidget {
  final double width;

  BioFieldProfileWidget({required this.width});

  final ProfileDetailController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final TextEditingController bioController =
    TextEditingController(text: controller.bio.value);

    // Keep controller and bio in sync
    bioController.addListener(() {
      controller.updateBio(bioController.text);
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          'Add Your Bio : ',
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: width * 0.041,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Describe yourself in a few words to let others know who you are!',
          style: theme.textTheme.bodySmall,
        ),
        SizedBox(height: 8),
        TextFormFieldWithContainer.buildTextFieldDescription(
          hintText: "Write a short description about yourself...",
          context: context,
          onChanged: (value) {
            controller.updateBio(value);
          },
          controller: bioController,
          screenSize: width * 0.12,
          style: theme.textTheme.bodyLarge,
          validator: (value) {
            // Validate full name field
            if (controller.bio.value.trim().isEmpty) {
              return 'Describe Yourself';
            }
            return null;
          },
        ),
        Obx(() {
          return controller.bioError.value.isNotEmpty
              ? Align(
            alignment: Alignment.topLeft,
            child: Text(controller.bioError.value,
                textAlign: TextAlign.start,
                style: const TextStyle(color: Colors.red)),
          )
              : const SizedBox.shrink();
        }),
      ],
    );
  }

}
