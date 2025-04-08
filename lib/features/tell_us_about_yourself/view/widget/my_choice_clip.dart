import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:roomate/core/constant/app_colors.dart';
import 'package:roomate/features/profile_multi_screen/profile_details/controller/profile_detail_controller.dart';
import 'package:roomate/features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';

import '../../../../theme/theme_helper.dart';

class MyChoiceClip {

  static List<Widget> buildServiceList(List<Map<String, dynamic>> serviceList, BuildContext context) {
    final controller = Get.find<TellMeAboutUrController>();
    final height = MediaQuery.of(context).size.height;
    return serviceList.map((service) {
        return Obx(() {

          RxBool isSelected = controller.selectedServiceTypes.contains(service['title']).obs;
          // print("----------------------------------${isSelected}");
          return GestureDetector(
            onTap: () {
              controller.isProfileComplete();
              controller.toggleServiceType(service['title']);
            },
            child: Container(
              padding:  EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              decoration: BoxDecoration(
                color: isSelected.value ? AppColor.select_text_box_color.withOpacity(0.05) : Colors.white,
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                  color:isSelected.value? AppColor.select_text_box_color.withOpacity(0.8) : Colors.black12,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min, // Ensure the Row takes minimum space
                    children: [
                      Image.asset(service['icon'],
                        width: 18,
                        height: 18,
                        // color: isSelected ? Colors.brown : Colors.black
                      ),
                      const SizedBox(width: 5), // Small space between icon and text
                      Text(
                        service['title'],
                        style: theme.textTheme.bodyLarge?.copyWith(
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w400,
                            color: isSelected.value?Colors.black:Colors.black

                        ), // Smaller font to fit more items
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        });
    }).toList();
  }

  static List<Widget> buildServiceListForProfile(List<Map<String, dynamic>> serviceList, BuildContext context) {
    final controller = Get.find<ProfileDetailController>();
    final height = MediaQuery.of(context).size.height;
    return serviceList.map((service) {
      return Obx(() {

        RxBool isSelected = controller.selectedServiceTypes.contains(service['title']).obs;
        // print("----------------------------------${isSelected}");
        return GestureDetector(
          onTap: () => controller.toggleServiceType(service['title']),
          child: Container(
            padding:  EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              color: isSelected.value ? AppColor.select_text_box_color.withOpacity(0.05) : Colors.white,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(
                color:isSelected.value? AppColor.select_text_box_color.withOpacity(0.8) : Colors.black12,
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min, // Ensure the Row takes minimum space
                  children: [
                    Image.asset(service['icon'],
                      width: 18,
                      height: 18,
                      // color: isSelected ? Colors.brown : Colors.black
                    ),
                    const SizedBox(width: 5), // Small space between icon and text
                    Text(
                      service['title'],
                      style: theme.textTheme.bodyLarge?.copyWith(
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w400,
                          color: isSelected.value?Colors.black:Colors.black

                      ), // Smaller font to fit more items
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      });
    }).toList();
  }
}