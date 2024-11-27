import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../controller/flat_personal_profile_controller.dart';

class PersonalDetailsFP extends StatelessWidget {
  final FlatPersonalProfileController controller;
  final double screenWidth;
  final name;
  final description;

  PersonalDetailsFP(
      {required this.controller,
      required this.screenWidth,
      required this.name,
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
        Text(
          // "Hi, I’m Annanya! A 28-year-old marketing professional based in Mumbai. I love spending my weekends exploring new coffee shops, binge-watching documentaries, and practicing yoga. I’m an easygoing, tidy, and respectful flatmate, always up for a good conversation or a quiet evening. Looking for a cozy space to share with someone who values mutual respect and a relaxed atmosphere. Non-smoker, social drinker, and a big fan of home-cooked meals. Let's connect and make this a comfortable living experience!"
          description ??
              'description not available'
                      .substring(0, controller.isExpanded.value ? null : 70) +
                  (controller.isExpanded.value ? "" : "..."),
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontSize: screenWidth * 0.036, color: Colors.black54),
        ),
        Obx(() {
          return GestureDetector(
            onTap: controller.toggleExpanded,
            child: Text(
              controller.isExpanded.value ? "Read Less" : "Read More",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: screenWidth * 0.036,
                    color: Theme.of(context).primaryColor,
                  ),
            ),
          );
        }),
      ],
    );
  }
}
