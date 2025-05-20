import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/components/appbar/inner_app_bar.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/features/chat/controllers/chat_controller.dart';

import '../../../../theme/theme_helper.dart';
import '../../../flat_personal_profile_screen/controller/block_user_controller.dart';
import '../../controllers/chat_controller.dart';

class BlockedSuccessfullyChat extends StatelessWidget {
  const BlockedSuccessfullyChat({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.08),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "User Blocked Successfully !",
            style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: screenWidth * 0.051,
                color: Colors.black,
                fontWeight: FontWeight.w500
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: screenHeight * 0.03),
          SvgPicture.asset(AppSvg.verified, width: 100,height: 100,),
          SizedBox(height: screenHeight * 0.02),
          Text(
            "You have successfully blocked this user. They will no longer be able to view your profile or contact you. If you change your mind, you can unblock them from your settings.",
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: screenWidth * 0.036,
              color: Colors.black,
            ),
            textAlign: TextAlign.start,
          ),
          SizedBox(height: screenHeight * 0.03),
          ElevatedButton(
            onPressed: () {
              Get.delete<ChatController>();
              Get.delete<BlockUserController>();
              context.goNamed(RouteConstants.custom_bottom_bar); // Dismiss the bottom sheet

            },
            style: ElevatedButton.styleFrom(
              minimumSize: Size(screenWidth * 0.81, screenHeight * 0.07),
              backgroundColor: Theme.of(context).primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              "Okay",
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: screenWidth * 0.04,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );


  }
}