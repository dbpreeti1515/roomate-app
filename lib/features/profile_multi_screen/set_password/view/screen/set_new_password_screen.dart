import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:roomate/core/common/my_popups/title_description_emoji_popup.dart';
import '../../../../../core/common/my_popups/show_password_update_dialog.dart';
import '../../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../../theme/theme_helper.dart';
import '../../controller/set_new_password_controller.dart';
import '../../../../../core/constant/app_svg.dart'; // Import AppSvg for the emoji icon

class SetNewPasswordScreen extends StatelessWidget {
  final SetNewPasswordController controller = Get.put(SetNewPasswordController());

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(screenHeight * 0.08),
        child: InnerAppBar(
          title: 'Set New Password',
          isBack: true,
          arrowColor: Colors.black,
          centerTitle: true,
          onTap: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.051),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: screenHeight * 0.25),
              Obx(
                    () => TextFieldContainer(
                  controller: controller.newPasswordController,
                  label: 'New Password',
                  isPassword: true,
                  isVisible: controller.isNewPasswordVisible.value,
                  onVisibilityToggle: controller.toggleNewPasswordVisibility,
                  onChanged: controller.validatePasswordMatch,
                ),
              ),
              SizedBox(height: screenHeight * 0.03),
              Obx(
                    () => TextFieldContainer(
                  controller: controller.confirmPasswordController,
                  label: 'Confirm Password',
                  isPassword: true,
                  isVisible: controller.isConfirmPasswordVisible.value,
                  onVisibilityToggle: controller.toggleConfirmPasswordVisibility,
                  onChanged: controller.validatePasswordMatch,
                  hasError: controller.isPasswordMismatch.value && controller.isConfirmPasswordFocused.value,
                ),
              ),
              Obx(
                    () => Visibility(
                  visible: controller.isPasswordMismatch.value && controller.isConfirmPasswordFocused.value,
                  child: const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(top: 8.0),
                      child: Text(
                        'Passwords do not match.',
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.05),
              Obx(
                    () => ElevatedButton(
                  onPressed: controller.isSaveEnabled.value
                      ? () {
                    controller.savePassword();
                    titleDescriptionEmojiPopup(context,title: 'Your password has been updated successfully!' , description : 'Your profile has been deactivated. We Hope to see you back soon !', emoji_path: AppSvg.sad_emoji, );
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: controller.isSaveEnabled.value ? theme.primaryColor : Colors.grey.shade300,
                    padding: EdgeInsets.symmetric(vertical: screenHeight * 0.032, horizontal: screenWidth * 0.34),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Save',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white,
                      fontSize: screenWidth * 0.041,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

  }



}

class TextFieldContainer extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool isPassword;
  final bool isVisible;
  final VoidCallback onVisibilityToggle;
  final ValueChanged<String>? onChanged;
  final bool hasError;

  const TextFieldContainer({
    Key? key,
    required this.controller,
    required this.label,
    required this.isPassword,
    required this.isVisible,
    required this.onVisibilityToggle,
    this.onChanged,
    this.hasError = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: hasError ? Colors.red : Colors.black),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Icon(Icons.lock_outline, color: Colors.black.withOpacity(0.5)),
          SizedBox(width: 12),
          Container(
            width: screenWidth * 0.0031,
            height: screenWidth * 0.07,
            color: Colors.black,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Focus(
              onFocusChange: (isFocused) {
                if (label == 'Confirm Password') {
                  Get.find<SetNewPasswordController>().isConfirmPasswordFocused.value = isFocused;
                }
              },
              child: TextField(
                controller: controller,
                obscureText: isPassword && !isVisible,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
                onChanged: onChanged,
                decoration: InputDecoration(
                  hintText: label,
                  border: InputBorder.none,
                  counterText: '',
                ),
              ),
            ),
          ),
          IconButton(
            icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off, color: Colors.grey),
            onPressed: onVisibilityToggle,
          ),
        ],
      ),
    );
  }
}