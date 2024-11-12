import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/common/common_widget.dart';
import '../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../core/components/buttons/app_button.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/signup_contact_controller.dart';

class SignupContactScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final SignupContactController controller = Get.put(SignupContactController());

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.08),
        child: InnerAppBar(
          isBack: true,
          title: 'Sign Up',
          arrowColor: AppColor.black,
          onTap: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: height * 0.042),
                SvgPicture.asset(
                  AppSvg.app_icon,
                  height: height * 0.1,
                  width: width * 0.1,
                ),
                SizedBox(height: height * 0.059),
                CW.commonTextField(
                  controller: controller.contactController,
                  lableText: 'Contact Number',
                  keyboardType: TextInputType.phone,
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(width * 0.03),
                    child: SizedBox(
                      width: width * 0.075,
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            AppSvg.contact,
                            height: height * 0.03,
                          ),
                          SizedBox(width: width * 0.01),
                          Container(
                            width: width * 0.001,
                            height: height * 0.04,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.059),
                AppButton(
                  title: "Send OTP",
                  onTap: () async {
                    await controller.sendOtp();
                    if (controller.verificationId.isNotEmpty) {
                      showOtpBottomSheet(context, controller);
                    }
                  },
                ),
                SizedBox(height: height * 0.015),
                RichText(
                  text: TextSpan(
                    text: 'Already a member? ',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
                    children: [
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context.pushNamed(RouteConstants.signin_screen);
                          },
                        text: 'Sign In',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.09),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Method to show OTP input bottom sheet
  void showOtpBottomSheet(BuildContext context, SignupContactController controller) {
    final width = MediaQuery.of(context).size.width;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.all(width * 0.05),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Enter OTP',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: controller.otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter 6-digit OTP',
                  counterText: '',
                ),
              ),
              SizedBox(height: 20),
              AppButton(
                title: 'Verify OTP',
                onTap: () async {
                  await controller.verifyOtpAndSignUp(context: context);
                  if (!controller.isLoading.value) {
                    Navigator.pop(context); // Close the bottom sheet
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

}
