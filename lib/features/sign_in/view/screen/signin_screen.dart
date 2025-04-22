import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:roomate/core/common/common_widget.dart';
import 'package:roomate/core/components/buttons/app_button.dart';
import 'package:roomate/core/components/buttons/sideOutlineButton.dart';
import 'package:roomate/features/sign_in/view/controller/signin_controller.dart';
import '../../../../core/components/text/my_text_poppins.dart';
import '../../../../core/constant/app_sizer.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../data/repositories/auth_repository.dart';
import '../../../../theme/theme_helper.dart';

//2STAR
class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final SigninController controller = Get.put(SigninController());
    // final SignupController signupController =  Get.put(SignupController());
    // final OtpController otpControlller =  Get.put(OtpController());
    final GoRouter router = GoRouter.of(context);

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
          // appBar: PreferredSize(
          //   preferredSize: Size.fromHeight(height * 0.08),
          //   child: InnerAppBar(
          //       isBack: true,
          //       title: 'Sign In',
          //       arrowColor: AppColor.black,
          //       onTap: () => context.pushNamed(RouteConstants.signup)),
          // ),
          body: SingleChildScrollView(
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: height * 0.05),
                Text(
                  'Sign In',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: height * 0.02),
                SvgPicture.asset(
                  AppSvg.app_icon,
                  height: height * 0.1,
                  width: width * 0.1,
                ),
                SizedBox(height: height * 0.035),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MyTextPoppins(
                      text: 'Welcome to ',
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: AppSizer.fontSize22,
                    ),
                    MyTextPoppins(
                      text: 'RoomEase',
                      color: theme.primaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: AppSizer.fontSize22,
                    ),
                  ],
                ),
                SizedBox(
                  height: height * 0.039,
                ),

                CW.commonTextField(
                  lableText: 'Contact Number',
                  // hintText: 'Contact Number',
                  // hintStyle: theme.textTheme.bodyLarge
                  //     ?.copyWith(color: Colors.grey, fontWeight: FontWeight.w500),
                  maxLength: 10,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                        RegExp(r'^[+\d]*$')), // Allow only numbers and "+91"
                    LengthLimitingTextInputFormatter(
                        10), // Ensure length does not exceed +91 + 10 digits
                  ],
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
                          SizedBox(
                            width: width * 0.01,
                          ),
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
                  keyboardType: TextInputType.phone,
                  controller: controller.contactController,
                  onChanged: (value) {
                    print('Mobile number value: ${controller.mobileNo.value}');
                    print("----------- value : $value");
                    // Automatically validate and ensure +91 prefix
                    // if (!value.startsWith('+91')) {
                    //   controller.contactController.text = '+91';
                    //   controller.contactController.selection =
                    //       TextSelection.fromPosition(
                    //     TextPosition(
                    //         offset: controller.contactController.text.length),
                    //   );
                    // }
                    controller.mobileNo.value =  controller.contactController.text;
                    // controller.mobileNo.value = value;

                    controller.validateContactNumber();
                  },
                ),

                Align(
                  alignment: Alignment.topLeft,
                  child: Obx(
                    () => controller.contactError.value.isNotEmpty
                        ? Text(
                            controller.contactError.value,
                            textAlign: TextAlign.start,
                            style: TextStyle(color: Colors.red, fontSize: 12),
                          )
                        : SizedBox(),
                  ),
                ),

                SizedBox(height: height * 0.029),

                // Obx(
                //   () => controller.isLoadingContact.value
                //       ? CircularProgressIndicator()
                //       : AppButton(
                //           title: "Sign in",
                //           onTap: () async {
                //             controller.isLoadingContact.value = true;
                //             await signupContactController.sendOtp(
                //                 context: context);
                //             // Wait until verificationId is set
                //             while (signupContactController
                //                 .verificationId.isEmpty) {
                //               await Future.delayed(
                //                   Duration(milliseconds: 100));
                //             }
                //             if (signupContactController
                //                 .verificationId.isNotEmpty) {
                //               context.pushNamed(RouteConstants.otp_screen);
                //             }
                //             controller.isLoadingContact.value = false;
                //             print(
                //                 " ==========================  ${signupContactController.verificationId}  ========================== ");
                //           },
                //         ),
                // ),

                Obx(
                      () => controller.isLoadingContact.value
                      ? CircularProgressIndicator()
                      : AppButton(
                    title: "Sign in",
                    color: controller.mobileNo.value.length == 10 &&
                        controller.contactError.value.isEmpty
                        ? theme.primaryColor
                        : Colors.grey,
                    onTap: () async {
                      print('sign in button clicked');
                      if (controller.mobileNo.value.length != 10) return;

                      controller.isLoadingContact.value = true;
                      bool userExists = await controller.checkIfUserExists(
                          '+91${controller.contactController.text.trim()}');

                      if (userExists) {
                        // User exists, proceed with sending OTP

                        await controller.sendOtp(context: context);

                        while (controller.verificationId.isEmpty) {
                          await Future.delayed(Duration(milliseconds: 100));
                        }
                        if (controller.verificationId.isNotEmpty) {
                          context.pushNamed(
                              RouteConstants.otp_user_exist_screen);
                        }

                        // context.pushNamed(RouteConstants.otp_user_exist_screen);
                        // Wait until verificationId is set
                        // while (signupContactController.verificationId.isEmpty) {
                        //   await Future.delayed(Duration(milliseconds: 100));
                        // }
                        // if (signupContactController.verificationId.isNotEmpty) {
                        //   // OTP verification succeeded, navigate to explore screen
                        //   context.pushNamed(RouteConstants.explore_screen);
                        // }
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                'User not found. Please sign up first.'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                      controller.isLoadingContact.value = false;
                    },
                  ),
                ),
                // Obx(
                //   () => controller.isLoadingContact.value
                //       ? CircularProgressIndicator()
                //       : AppButton(
                //           title: "Sign in",
                //           color: controller.mobileNo.value.length == 10 &&
                //                   controller.contactError.value.isEmpty
                //               ? theme.primaryColor
                //               : Colors.grey,
                //           onTap: () async {
                //            controller.signinFuction(context: context);
                //           },
                //         ),
                // ),

                SizedBox(height: height * 0.015),
                RichText(
                    text: TextSpan(
                  text: 'New Member? ',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                  children: [
                    TextSpan(
                      text: 'Sign Up',
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          context.pushNamed(RouteConstants.signup);
                        },
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                )),
                SizedBox(height: height * 0.03),
                Row(
                  children: [
                    Container(
                      height: height * 0.001,
                      width: width * 0.4,
                      color: Colors.black26,
                    ),
                    Text("  or  "),
                    Container(
                      height: height * 0.001,
                      width: width * 0.4,
                      color: Colors.grey,
                    ),
                  ],
                ),
                SizedBox(height: height * 0.03),
                Obx(
                  () => controller.isLoadingGmail.value
                      ? SideOutlineButtonWithProgressBar(
                          // buttonWidth: width * 0.229,
                          buttonHeight: height * 0.035,
                          onPressed: () {},
                        )
                      : SideOutlineButton(
                          title: "Continue With Gmail",
                          iconpath: AppSvg.email,
                          // buttonWidth: width * 0.229,
                          // buttonHeight: height * 0.035,
                          onPressed: () {
                            clickOnGoogleSignIn(router, context);
                            controller.isLoadingGmail.value = true;
                          },
                        ),
                ),
                SizedBox(height: height * 0.025),
                Obx(
                  () => controller.isLoadingApple.value
                      ? CircularProgressIndicator()
                      : AppleSignInButton(onPressed: (){
                    appleSignin(context);
                  },),
                ),
                SizedBox(height: height * 0.025),

              ],
            ),
          ),
        ),
      )),
    );
  }

  void appleSignin(BuildContext context) async {
    final SigninController controller = Get.put(SigninController());
    try {
      controller.isLoadingApple.value = true;
      await Get.put(AuthRepository()).signInWIthApple(context);
    } catch (e, s) {
      controller.isLoadingApple.value = false;
      print("------------------------ ${e.toString()} $s ");
    }
  }

  void clickOnGoogleSignIn(GoRouter router, BuildContext context) async {
    final SigninController controller = Get.put(SigninController());
    try {
      controller.isLoadingGmail.value = true;

      var sign = await Get.put(AuthRepository())
          .signInWIthGoogleUserExistOrNot(context);
      print('${sign?.user} and ${sign?.credential}');
      controller.isLoadingGmail.value = false;
    } catch (e) {
      controller.isLoadingGmail.value = false;
      print(e.toString());
    }
  }
}
