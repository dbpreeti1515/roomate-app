import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:roomate/core/common/common_method.dart';
import 'package:roomate/features/sign_in/view/controller/signin_controller.dart';

import '../../../signup_contact/controller/signup_contact_controller.dart';

class OtpUserExistController extends GetxController {

  final codeControllers =
      List.generate(6, (index) => TextEditingController()).obs;
  final focusNodes = List.generate(6, (index) => FocusNode()).obs;

  var isLoading = false.obs;
  RxBool isResendCode = false.obs;
  RxBool showResendButton = false.obs;
  var isVerifing = false.obs;
  var remainingTime = 30.obs; // Set countdown time (e.g., 30 seconds)
  Timer? _timer;
  SigninController signinController = Get.put(SigninController());

  @override
  void onInit() {
    super.onInit();

    focusNodes[0].requestFocus(); // Initial focus on the first text field
    startTimer(); // Start countdown when the screen loads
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

  void startTimer() {
    remainingTime.value = 120; // Reset the timer
    _timer?.cancel(); // Cancel any existing timer
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingTime.value > 0) {
        remainingTime.value--;
      } else {
        timer.cancel();
      }
    });
  }

  Future<void> resendCode({required BuildContext context}) async {
    if (remainingTime.value > 0) return; // Prevent resending before countdown ends

    isResendCode.value = true;
    final signupController = Get.put(SignupContactController());
    try {
      await signupController.sendOtpFromLogin(context: context, skipUserCheck: true);
      CM.showSnackBar(message: 'A new verification code has been sent.', context: context);
      startTimer(); // Restart the timer after resending
    } catch (e) {
      CM.showSnackBar(message: 'Failed to resend code. Please try again.', context: context);
    } finally {
      isResendCode.value = false;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    codeControllers.forEach((controller) => controller.dispose());
    focusNodes.forEach((node) => node.dispose());
    super.dispose();
  }

}
