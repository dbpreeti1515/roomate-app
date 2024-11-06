import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SetNewPasswordController extends GetxController {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  var isNewPasswordVisible = false.obs;
  var isConfirmPasswordVisible = false.obs;
  var isPasswordMismatch = false.obs;
  var isConfirmPasswordFocused = false.obs;
  var isSaveEnabled = false.obs;

  void toggleNewPasswordVisibility() {
    isNewPasswordVisible.value = !isNewPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  void validatePasswordMatch(String value) {
    isPasswordMismatch.value = newPasswordController.text != confirmPasswordController.text;
    isSaveEnabled.value = !isPasswordMismatch.value && newPasswordController.text.isNotEmpty && confirmPasswordController.text.isNotEmpty;
  }

  void savePassword() {
    // Add password save logic here
    Get.snackbar('Success', 'Password has been updated successfully.');
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
