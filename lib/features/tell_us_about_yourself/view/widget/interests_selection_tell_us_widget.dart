import 'package:flutter/cupertino.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../theme/theme_helper.dart';
import '../../../profile_multi_screen/profile_details/controller/profile_detail_controller.dart';
import '../../controller/tell_us_about_ur_controller.dart';
import 'my_choice_clip.dart';

class InterestsSelectionTellUsWidget extends StatelessWidget {
  final TellMeAboutUrController controller;

  InterestsSelectionTellUsWidget({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          'Select Your Interests:',
          style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 16),
        Obx(() => Wrap(
          spacing: 6,
          runSpacing: 6,
          children: MyChoiceClip.buildServiceList(controller.services, context),
        )),
      ],
    );
  }
}

class InterestsSelectionProfileWidget extends StatelessWidget {
  final ProfileDetailController controller;

  InterestsSelectionProfileWidget({required this.controller});

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          'Select Your Interests:',
          style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 16),
        Obx(() => Wrap(
          spacing: 6,
          runSpacing: 6,
          children: MyChoiceClip.buildServiceListForProfile(controller.services, context),
        )),
      ],
    );
  }
}

