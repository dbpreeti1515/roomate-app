import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../data/models/overrall_model.dart';
import '../../controller/flat_personal_profile_controller.dart';

class PersonalDetailsFP extends StatelessWidget {
  final FlatPersonalProfileController controller;
  final double screenWidth;
  final name;
  final description;
  final OverallModel likedProfileData;

  PersonalDetailsFP(
      {required this.controller,
      required this.screenWidth,
      required this.name,
        required this.likedProfileData,
      required this.description});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name ?? 'Unknown',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontSize: screenWidth * 0.049,
                fontWeight: FontWeight.w500,
              ),
        ),

        // Text( description ??
        //       'description not available'
        //               .substring(0, controller.isExpanded.value ? null : 70) +
        //           (controller.isExpanded.value ? "" : "..."),
        //   style: Theme.of(context)
        //       .textTheme
        //       .bodyMedium
        //       ?.copyWith(fontSize: screenWidth * 0.036, color: Colors.black54),
        // ),
        // Obx(() {
        //   return GestureDetector(
        //     onTap: controller.toggleExpanded,
        //     child: Text(
        //       controller.isExpanded.value ? "Read Less" : "Read More",
        //       style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        //             fontSize: screenWidth * 0.036,
        //             color: Theme.of(context).primaryColor,
        //           ),
        //     ),
        //   );
        // }),

        Obx(() {
          return Text(
            // Only show Read More/Read Less if description is longer than 70 characters
            controller.showFlatDetails.value
                ? likedProfileData.tellUsAboutYourself.bio
                .substring(0, controller.isExpanded.value ? null : 70) +
                (controller.isExpanded.value ? "" : "...")
                : likedProfileData.tellUsAboutYourself.bio,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: screenWidth * 0.036,
              color: Colors.black54,
            ),
          );
        }),

        // "Read More" / "Read Less" button
        Obx(() {
          return controller.showFlatDetails.value
              ? GestureDetector(
            onTap: controller.toggleExpanded,
            child: Text(
              controller.isExpanded.value ? "Read Less" : "Read More",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: screenWidth * 0.036,
                color: Theme.of(context).primaryColor,
              ),
            ),
          )
              : SizedBox();
        }),

      ],
    );
  }
}
