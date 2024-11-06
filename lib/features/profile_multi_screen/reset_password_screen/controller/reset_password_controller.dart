import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordController extends GetxController {
  final codeControllers = List.generate(4, (index) => TextEditingController()).obs;
  final focusNodes = List.generate(4, (index) => FocusNode()).obs;

  @override
  void onInit() {
    super.onInit();
    focusNodes[0].requestFocus(); // Initial focus on the first text field
  }

  void onInputChange(int index, String value) {
    if (value.isNotEmpty) {
      // Move to the next focus node if the current box is not empty
      if (index < 3) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus(); // Unfocus if it's the last box
      }
    } else if (index > 0) {
      // Move back to the previous focus node if the current box is empty
      focusNodes[index - 1].requestFocus();
    }
  }

  void verifyCode() {
    String code = codeControllers.map((controller) => controller.text).join();
    if (code.length == 4) {
      // Verify the code logic here
      Get.snackbar('Verification', 'Code verified successfully!');
    } else {
      Get.snackbar('Error', 'Please enter the complete 4-digit code.');
    }
  }

  void resendCode() {
    // Logic to resend the code
    // Get.snackbar('Code Sent', 'A new verification code has been sent.');

  }
}
