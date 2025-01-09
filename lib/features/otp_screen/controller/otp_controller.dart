import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:roomate/core/common/common_method.dart';

import '../../sign_up/controller/signup_controller.dart';
import '../../signup_contact/controller/signup_contact_controller.dart';

class OtpController extends GetxController {
  final codeControllers =
      List.generate(6, (index) => TextEditingController()).obs;
  final focusNodes = List.generate(6, (index) => FocusNode()).obs;

  var isLoading = false.obs;
  RxBool isResendCode = false.obs;
  var isVerifing = false.obs;

  @override
  void onInit() {
    super.onInit();
    focusNodes[0].requestFocus(); // Initial focus on the first text field
  }

  void onInputChange(int index, String value) {
    if (value.isNotEmpty) {
      // Move to the next focus node if the current box is not empty
      if (index < 5) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus(); // Unfocus if it's the last box
      }
    } else if (index > 0) {
      // Move back to the previous focus node if the current box is empty
      focusNodes[index - 1].requestFocus();
    }
  }

  // Future<void> verifyCode() async {
  //   String code = codeControllers.map((controller) => controller.text).join();
  //   if (code.length == 6) {
  //     isLoading.value = true;
  //     try {
  //       // Verification logic here
  //       await Future.delayed(Duration(seconds: 2)); // Mock verification delay
  //       print('Code verified successfully!');
  //     } catch (e) {
  //       print( 'Verification failed. Please try again.');
  //     } finally {
  //       isLoading.value = false;
  //     }
  //   } else {
  //     print('Please enter the complete 6-digit code.');
  //   }
  // }
  //

  Future<void> resendCode({required BuildContext context}) async {
    isResendCode.value = true;
    final signupController = Get.put(SignupContactController());
    try {
      // Logic to resend the code
      await signupController.sendOtp(context: context, skipUserCheck: true);
      print('A new verification code has been sent.');
      CM.showSnackBar(
          message: 'A new verification code has been sent.', context: context);
    } catch (e) {
      CM.showSnackBar(
          message: 'Failed to resend code. Please try again.',
          context: context);
      print('Failed to resend code. Please try again.');
    } finally {
      isResendCode.value = false;
    }
  }

  @override
  void dispose() {
    codeControllers.forEach((controller) => controller.dispose());
    focusNodes.forEach((node) => node.dispose());
    super.dispose();
  }
}
