import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../controller/flat_personal_profile_controller.dart';

class ToggleDetails extends StatelessWidget {
  final FlatPersonalProfileController controller;

  const ToggleDetails({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => controller.showFlatDetails.value = true ,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: screenWidth * 0.08),
              decoration: BoxDecoration(
                color: controller.showFlatDetails.value ? Theme.of(context).primaryColor : Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(2), bottomLeft: Radius.circular(2)),
                border: Border.all(color: Theme.of(context).primaryColor),
              ),
              child: Text(
                "Flat Details",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: screenWidth * 0.041,
                  color: controller.showFlatDetails.value ? Colors.white : Theme.of(context).primaryColor,
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () => controller.showFlatDetails.value = false,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: screenWidth * 0.08),
              decoration: BoxDecoration(
                color: controller.showFlatDetails.value ? Colors.white : Theme.of(context).primaryColor,
                borderRadius: BorderRadius.only(topRight: Radius.circular(2), bottomRight: Radius.circular(2)),
                border: Border.all(color: Theme.of(context).primaryColor),
              ),
              child: Text(
                "Personal Details",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: screenWidth * 0.041,
                  color: controller.showFlatDetails.value ? Theme.of(context).primaryColor : Colors.white,
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
