import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/features/flat_personal_profile_screen/controller/block_user_controller.dart';
import 'confirm_block_report_chat.dart';

// class ReportUserController extends GetxController {
//   RxString selectedReason = "Spam".obs;
//   RxBool isOtherSelected = false.obs;
//   TextEditingController reasonController = TextEditingController();
//   RxString reasonText = ''.obs;
// }

class ReportUserDropdown extends StatelessWidget {
  RxBool isReport = false.obs;
  String userId = '';
  bool isChatRoomIdListCheckRequest = false;
  ReportUserDropdown(this.isReport, this.isChatRoomIdListCheckRequest,
      {super.key, required this.userId});

  final BlockUserController reportController = Get.put(BlockUserController());

  final List<String> reportReasons = [
    "Spam",
    "Harassment",
    "Inappropriate Behaviour",
    "Other"
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.only(
        left: screenWidth * 0.05,
        right: screenWidth * 0.05,
        top: screenWidth * 0.05,
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Select Reason:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: screenWidth * 0.04,
              ),
            ),
            SizedBox(height: screenHeight * 0.02),
            Obx(
                  () => DropdownButtonFormField<String>(
                value: reportController.selectedReason.value.isEmpty
                    ? null
                    : reportController.selectedReason.value,
                items: reportReasons.map((String reason) {
                  return DropdownMenuItem<String>(
                    value: reason,
                    child: Text(reason),
                  );
                }).toList(),
                onChanged: (value) {
                  reportController.selectedReason.value = value ?? "";
                  reportController.isOtherSelected.value = (value == "Other");
                  print("------------------------${reportController.isOtherSelected.value}");
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: screenHeight * 0.015,
                    horizontal: screenWidth * 0.04,
                  ),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.02),
            Obx(
                  () => reportController.isOtherSelected.value
                  ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Reason (Optional):",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth * 0.04,
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  TextField(
                    controller: reportController.reasonController,
                    decoration: InputDecoration(
                      hintText:
                      "Please let us know the reason for block/report...",
                      hintStyle: TextStyle(
                          color: Colors.grey,
                          fontSize: screenWidth * 0.035),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        vertical: screenHeight * 0.015,
                        horizontal: screenWidth * 0.04,
                      ),
                    ),
                    onChanged: (value){
                      reportController.reasonText.value = value ;
                    },
                    maxLines: 3,
                  ),
                ],
              )
                  : Container(),
            ),
            SizedBox(height: screenHeight * 0.03),
            Obx(
                  () => ElevatedButton(
                onPressed:
                (reportController.selectedReason.value.isNotEmpty &&
                    (reportController.selectedReason.value != "Other" ||
                        reportController.reasonText.value.isNotEmpty)
                )? () {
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
                    builder: (context) => ConfirmBlockReportChat(
                      isChatRoomIdListCheckRequest,
                      userId: userId,
                    ),
                  );
                }//
                    : (){  reportController.reasonText.value.isNotEmpty;
                  // var bool = (reportController.selectedReason.value.isNotEmpty &&
                  //   (reportController.selectedReason.value != "Other" ||
                  //       reportController.reasonText.value.isNotEmpty));
                  //    print("___________________________ $bool");
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, screenHeight * 0.07),
                  backgroundColor: (reportController.selectedReason.value.isNotEmpty &&
                      (reportController.selectedReason.value != "Other" ||
                          reportController.reasonController.text.isNotEmpty))
                      ? Theme.of(context).primaryColor
                      : Colors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  "Report User",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: screenWidth * 0.04,
                  ),
                ),
              ),
            ),

            SizedBox(height: screenHeight * 0.03),
          ],
        ),
      ),
    );
  }
}