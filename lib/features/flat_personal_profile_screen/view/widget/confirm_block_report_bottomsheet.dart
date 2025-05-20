import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:roomate/features/flat_personal_profile_screen/view/widget/blocked_successfully_bottom_sheet.dart';

import '../../../../theme/theme_helper.dart';
import '../../../chat/controllers/chat_controller.dart';
import '../../../chateDetailScreen/controllers/chat_controller.dart';
import '../../controller/block_user_controller.dart';

class ConfirmBlockReportBottomSheet extends StatelessWidget {
  String userId;
  bool isChatRoomIdListCheckRequest = false;
  ConfirmBlockReportBottomSheet(
      this.isChatRoomIdListCheckRequest, {
        required this.userId,
      });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final BlockUserController controller =
    Get.put(BlockUserController()); // Instantiate the controller
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.08),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Want to block/report user?",
            style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: screenWidth * 0.041,
                color: Colors.black,
                fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: screenHeight * 0.02),
          Text(
            "By block/report, they will no longer be able to view or contact your profile. This action cannot be undone. Are you sure you want to continue?",
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: screenWidth * 0.036,
              color: Colors.black,
            ),
            textAlign: TextAlign.start,
          ),
          SizedBox(height: screenHeight * 0.03),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Dismiss the bottom sheet
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(screenWidth * 0.41, screenHeight * 0.07),
                  backgroundColor: Theme.of(context).primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  "Cancel",
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: screenWidth * 0.04,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  final timeStamp = DateTime.now().toIso8601String();
                  await controller.blockUser(
                      isChatRoomIdListCheckRequest,
                      userId,
                      controller.reasonController.text,
                      timeStamp,
                      context); // Example uid
                  // controller.isOtherSelected.value ? () async {
                  // await controller.blockUser(isChatRoomIdListCheckRequest , userId, controller.reasonController.text, timeStamp,context );
                  // print("--------------------------------445");
                  // }:() async {
                  // await controller.blockUser(isChatRoomIdListCheckRequest , userId, controller.selectedReason.value, timeStamp,context );
                  // print("--------------------------------115");

                  // print(
                  //     "$isChatRoomIdListCheckRequest --------------------------");

                  // Execute block/report action here
                  // showModalBottomSheet(
                  //   context: context,
                  //   isScrollControlled: true, // This allows the bottom sheet to adjust to the keyboard
                  //   shape: const RoundedRectangleBorder(
                  //     borderRadius: BorderRadius.only(
                  //       topLeft: Radius.circular(20),
                  //       topRight: Radius.circular(20),
                  //     ),
                  //   ),
                  //   builder: (context) => BlockedSuccessfullyBottomSheet(),
                  // );

                  Get.delete<BlockUserController>();
                  Get.delete<CurrentUserController>();
                  await Get.put(CurrentUserController()).fetchUserDataUid(context);
                  Get.put(ChatController(context));
                  //
                  // print("888888888888888888888888BLaCKKK");

                  Future.delayed(Duration(seconds: 1), () {
                    context.pushReplacement(AppRoutes.custom_bottom_bar);
                  });

                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(screenWidth * 0.41, screenHeight * 0.07),
                  backgroundColor: Colors.white,
                  side: BorderSide(color: Theme.of(context).primaryColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  "Block",
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: screenWidth * 0.041,
                    color: theme.primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}