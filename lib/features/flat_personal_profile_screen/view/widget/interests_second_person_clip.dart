import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:roomate/core/constant/app_colors.dart';
import 'package:roomate/data/models/overrall_model.dart';
import 'package:roomate/features/flat_personal_profile_screen/controller/flat_personal_profile_controller.dart';
import 'package:roomate/features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';

import '../../../../core/constant/app_images.dart';
import '../../../../theme/theme_helper.dart';

class InterestsSecondPersonClip {

  static List<Widget> buildServiceList(OverallModel overallModel , List<Map<String, dynamic>> serviceList, BuildContext context) {
    List<Map<String, dynamic>> services = [
      {'title': 'Skin Care', 'icon': AppImage.skin_care},
      {'title': 'Drawing', 'icon': AppImage.drawing},
      {'title': 'Gardening', 'icon': AppImage.gardening},
      {'title': 'Movie/Web Series', 'icon': AppImage.movie_and_web},
      {'title': 'Photography', 'icon': AppImage.photography},
      {'title': 'Traveling', 'icon': AppImage.traveling},
      {'title': 'Camping', 'icon': AppImage.camping},
      {'title': 'Gym', 'icon': AppImage.gym},
      {'title': 'Writing', 'icon': AppImage.reading_video_game},
      {'title': 'Reading', 'icon': AppImage.reading_video_game},
      {'title': 'Cooking', 'icon': AppImage.cooking},
      {'title': 'Video Game', 'icon': AppImage.reading_video_game},
      {'title': 'Trading', 'icon': AppImage.trading},
      {'title': 'Card Game', 'icon': AppImage.card_game },
      {'title': 'Music', 'icon': AppImage.music},
      {'title': 'Socializing', 'icon': AppImage.socializing},
      {'title': 'Shopping', 'icon': AppImage.shoping},
      {'title': 'Dancing', 'icon': AppImage.dancing},
      {'title': 'Board Game', 'icon': AppImage.board_game},
      {'title': 'Long Drive', 'icon': AppImage.long_drive},
      {'title': 'Riding', 'icon': AppImage.riding},
      {'title': 'Fashion', 'icon': AppImage.fashion},
    ].obs;
   List<String> interestsList =  overallModel.tellUsAboutYourself.selectedServiceTypes;

    List<Map<String, dynamic>> matchingServices = services.where((service) {
      return interestsList.contains(service['title']);
      }).toList();

    return matchingServices.map((service) {
      return Container(
        padding:  EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        decoration: BoxDecoration(
          color:  AppColor.select_text_box_color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
              color:AppColor.select_text_box_color.withOpacity(0.8)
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
                      color: Colors.black
                  ), // Smaller font to fit more items
                ),
              ],
            ),
          ],
        ),
      );
    }).toList();
  }
}