import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../controller/flat_personal_profile_controller.dart';

class FlatDetailsFP extends StatelessWidget {
  final FlatPersonalProfileController controller;
  final double screenWidth;

  FlatDetailsFP({required this.controller, required this.screenWidth});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "2 BHK Flat",
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontSize: screenWidth * 0.049,
            fontWeight: FontWeight.w500,
          ),
        ),
        Obx(() {
          return Text(
            "Spacious 1BHK with a bright living area, modern kitchen, and private balcony. Located in a secure building with gym access, high-speed internet, and other amenities. Perfect for small families and professionals."
                .substring(0, controller.isExpanded.value ? null : 70) +
                (controller.isExpanded.value ? "" : "..."),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: screenWidth * 0.036, color: Colors.black54),
          );
        }),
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
