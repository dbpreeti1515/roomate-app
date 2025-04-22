import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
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
  const SignupContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final SignupContactController controller =
        Get.put(SignupContactController());

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        print("objectnnnnnnnnnS");
      },
      child: Scaffold(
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
                        width: width * 0.080,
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
                    prefixText: '+91 ',
                    maxLength: 10,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                          RegExp(r'^[+91\d]*$')), // Allow only numbers and "+91"
                      LengthLimitingTextInputFormatter(
                          10), // Ensure length does not exceed +91 + 10 digits
                    ],
                    onChanged: (value) {
                      print("User entered: $value");
                      // // Automatically validate and ensure +91 prefix
                      // if (!value.startsWith('+91')) {
                      //   controller.contactController.text = '+91';
                      //   controller.contactController.selection =
                      //       TextSelection.fromPosition(
                      //     TextPosition(
                      //         offset: controller.contactController.text.length),
                      //   );
                      // }
                      controller.mobileNo.value = controller.contactController.text;
                      controller.validateContactNumber();
                    },
                  ),
                  Obx(
                        () => controller.contactError.value.isNotEmpty
                        ? Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        controller.contactError.value,
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    )
                        : SizedBox(),
                  ),
                  SizedBox(height: height * 0.023),
                  Obx(
                    () => controller.isLoading.value &&
                            controller.contactError.value == ''
                        ? CircularProgressIndicator()
                        : AppButton(
                            title: "Send OTP",
                            onTap: () async {
                              if(controller.mobileNo.value.length != 10) return;
                              await controller.sendOtp(context: context);
                              // Wait until verificationId is set

                              while (controller.verificationId.isEmpty) {
                                await Future.delayed(Duration(milliseconds: 100));
                              }
                              if (controller.verificationId.isNotEmpty) {
                                context.pushNamed(RouteConstants.otp_screen);
                              }
                              print(
                                  " ==========================  ${controller.verificationId}  ========================== ");
                            },
                               color: controller.mobileNo.value.length  == 10 && controller.contactError.value.isEmpty ? theme.primaryColor :  Colors.grey,

                    ),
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
      ),
    );
  }
}
