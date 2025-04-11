import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../profile_multi_screen/profile_details/controller/profile_detail_controller.dart';
import '../../controller/tell_us_about_ur_controller.dart';
import '../../../../theme/theme_helper.dart';

class GenderSelectionTellUsWidget extends StatelessWidget {
  final TellMeAboutUrController controller;

  const GenderSelectionTellUsWidget({required this.controller});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height*0.02,),
        Text('Gender:', style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
          fontSize: width*0.041
        )),
        SizedBox(height: 8),
        Text('(Gender is required to help others find you based on gender preferences. You can update your gender at any time within the app.)', style: theme.textTheme.bodySmall?.copyWith(
          fontSize: 10
        )),
        SizedBox(height: 8),
        Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildGenderOption('Male', controller),
            SizedBox(width: 16),
            _buildGenderOption('Female', controller),
            SizedBox(width: 16),
            _buildGenderOption('Non-Binary', controller),
          ],
        )),
      ],
    );
  }

  Widget _buildGenderOption(String gender, TellMeAboutUrController controller) {
    return Row(
      children: [
        Radio<String>(
          value: gender,
          groupValue: controller.gender.value,
          onChanged: (value) => controller.updateGender(value!),
        ),
        Text(gender, style: theme.textTheme.bodyLarge),
      ],
    );
  }
}

class GenderSelectionProfileWidget extends StatelessWidget {
  final ProfileDetailController controller;

  const GenderSelectionProfileWidget({required this.controller});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height*0.02,),
        Text('Gender:', style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
          fontSize: width*0.041
        )),
        SizedBox(height: 8),
        Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildGenderOption('Male', controller),
            SizedBox(width: 16),
            _buildGenderOption('Female', controller),
            SizedBox(width: 16),
            _buildGenderOption('Non-Binary', controller),
          ],
        )),
      ],
    );
  }

  Widget _buildGenderOption(String gender, ProfileDetailController controller) {
    return Row(
      children: [
        Radio<String>(
          value: gender,
          groupValue: controller.gender.value,
          onChanged: (value) => controller.updateGender(value!),
        ),
        Text(gender, style: theme.textTheme.bodyLarge),
      ],
    );
  }
}
