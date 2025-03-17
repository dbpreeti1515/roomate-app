
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/core/components/appbar/inner_app_bar.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/core/routes/route_constant.dart';

import '../../../flat_personal_profile_screen/controller/block_user_controller.dart';
import '../../../flat_personal_profile_screen/view/widget/confirm_block_report_bottomsheet.dart';
import 'confirm_block_report_chat.dart';


class BlockReportChat extends StatelessWidget {
   RxBool  isReport = false.obs;
  String userId = '';
  bool isChatRoomIdListCheckRequest = false;
  BlockReportChat(this.isReport , this.isChatRoomIdListCheckRequest,{super.key, required this.userId});
  final BlockUserController controller = Get.put(BlockUserController()); // Instantiate the controller

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Add listener to the reason controller to update button state
    controller.reasonController.addListener(() {
      // isButtonEnabled.value = controller.reasonController.text.isNotEmpty; // Enable button if text is not empty
    });

    return Padding(
      padding: EdgeInsets.only(
        left: screenWidth * 0.05,
        right: screenWidth * 0.05,
        top: screenWidth * 0.05,
        bottom: MediaQuery.of(context).viewInsets.bottom, // Adjust for keyboard
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
             isReport.value ? "Reason :" :"Reason (Optional) :",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: screenWidth * 0.04, // Responsive font size
              ),
            ),
            SizedBox(height: screenHeight * 0.02), // Responsive spacing
            TextField(
              controller: controller.reasonController,
              decoration: InputDecoration(
                hintText: "Please let us know the reason for block/report...",
                hintStyle: TextStyle(color: Colors.grey, fontSize: screenWidth * 0.035), // Responsive hint font size
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(color: Theme.of(context).primaryColor),
                ),
                contentPadding: EdgeInsets.symmetric(
                  vertical: screenHeight * 0.015,
                  horizontal: screenWidth * 0.04,
                ), // Responsive padding inside text field
              ),
              maxLines: 3,
            ),
            SizedBox(height: screenHeight * 0.03), // Responsive spacing

            // Obx to show loading or button
            Obx(() => controller.isLoading.value
                ? Center(child: CircularProgressIndicator()) // Show loading spinner
                : ElevatedButton(
              onPressed: true
                  ? () {
                // Handle the block/report action here
                controller.isOtherSelected.value =true;
                Navigator.pop(context);
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  builder: (context) => ConfirmBlockReportChat(isChatRoomIdListCheckRequest ,userId: userId,),
                );
              }  : null,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, screenHeight * 0.07), // Responsive button height
                backgroundColor:  Theme.of(context).primaryColor, // Primary color when button is enabled

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                "Block/Report",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: screenWidth * 0.04, // Responsive font size for button text
                ),
              ),

            )),

            SizedBox(height: screenHeight * 0.03),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import 'confirm_block_report_bottomsheet.dart';
//
// class BlockReportBottomSheet extends StatelessWidget {
//   final TextEditingController _reasonController = TextEditingController();
//   final RxBool isButtonEnabled = false.obs;
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     _reasonController.addListener(() {
//       isButtonEnabled.value = _reasonController.text.isNotEmpty;
//     });
//
//     return Padding(
//       padding: EdgeInsets.only(
//         left: screenWidth * 0.05,
//         right: screenWidth * 0.05,
//         top: screenWidth * 0.05,
//         bottom: MediaQuery.of(context).viewInsets.bottom, // Adjust for keyboard
//       ),
//       child: SingleChildScrollView(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Reason :",
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: screenWidth * 0.04, // Responsive font size
//               ),
//             ),
//             SizedBox(height: screenHeight * 0.02), // Responsive spacing
//             TextField(
//               controller: _reasonController,
//               decoration: InputDecoration(
//                 hintText: "Please let us know the reason for block/report...",
//                 hintStyle: TextStyle(color: Colors.grey, fontSize: screenWidth * 0.035), // Responsive hint font size
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: BorderSide(color: Colors.grey),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: BorderSide(color: Theme.of(context).primaryColor),
//                 ),
//                 contentPadding: EdgeInsets.symmetric(
//                   vertical: screenHeight * 0.015,
//                   horizontal: screenWidth * 0.04,
//                 ), // Responsive padding inside text field
//               ),
//               maxLines: 3,
//             ),
//             SizedBox(height: screenHeight * 0.03), // Responsive spacing
//             Obx(
//                   () => ElevatedButton(
//                 onPressed: isButtonEnabled.value
//                     ? () {
//                   // Handle the block/report action here
//                   Navigator.pop(context);
//                   showModalBottomSheet(
//                     context: context,
//                     isScrollControlled: true,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.only(
//                         topLeft: Radius.circular(20),
//                         topRight: Radius.circular(20),
//                       ),
//                     ),
//                     builder: (context) => ConfirmBlockReportBottomSheet(),
//                   );
//
//                 }
//                     : null,
//                 style: ElevatedButton.styleFrom(
//                   minimumSize: Size(double.infinity, screenHeight * 0.06), // Responsive button height
//                   backgroundColor: isButtonEnabled.value
//                       ? Theme.of(context).primaryColor
//                       : Colors.grey,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: Text(
//                   "Block/Report",
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                     fontSize: screenWidth * 0.04, // Responsive font size for button text
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//
//   }
// }
