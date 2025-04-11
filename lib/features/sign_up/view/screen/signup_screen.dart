import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/components/buttons/sideOutlineButton.dart';
import 'package:roomate/core/components/text/my_text_poppins.dart';
import 'package:roomate/core/constant/app_sizer.dart';
import 'package:roomate/core/routes/route_constant.dart';
import '../../../../core/common/common_method.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../data/repositories/auth_repository.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/signup_controller.dart';

class SignupScreen extends GetView {
  // RxBool isLoading = false.obs;
  final SignupController signupController = Get.put(SignupController());

  SignupScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter.of(context);
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        // print("objectnnnnnnnnnS");
      },
      child: Scaffold(
          body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: height * 0.05),
              Text(
                'Sign Up',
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
              SizedBox(height: height * 0.025),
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
              SizedBox(height: height * 0.025),
              SideOutlineButton(
                title: "Continue with Contact Number",
                iconpath: AppSvg.phone,
                // buttonWidth: width * 0.15,
                // buttonHeight: height * 0.035,
                onPressed: () {
                  context.pushNamed(RouteConstants.signup_contact);
                },
              ),
              SizedBox(height: height * 0.025),
              Obx(
                () => signupController.isLoading.value
                    ? SideOutlineButtonWithProgressBar(
                        buttonHeight: height * 0.035,
                      )
                    : SideOutlineButton(
                        title: "Continue with Gmail",
                        iconpath: AppSvg.email,
                        // buttonWidth: width * 0.229,
                        // buttonHeight: height * 0.035,
                        onPressed: () {
                          clickOnGoogleSignIn(router, context);
                        },
                      ),
              ),
              SizedBox(height: height * 0.025),
              Obx(
                () => signupController.isAppleLoading.value
                    ? CircularProgressIndicator()
                    :
                // SideOutlineButtonForApple(
                //         title: "Continue with Apple",
                //         iconpath: AppSvg.apple,
                //         buttonWidth: width * 0.235,
                //         buttonHeight: height * 0.035,
                //         onPressed: () {
                //           appleSignin(context);
                //         },
                //       ),
                AppleSignUpButton(onPressed: ()=>appleSignin(context),),
              ),

              SizedBox(height: height * 0.035),

              RichText(
                  text: TextSpan(
                text: 'Already a member? ',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                ),
                children: [
                  TextSpan(
                    text: 'Log In',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        // Add your onTap action here
                        context.pushNamed(RouteConstants.signin_screen);
                      },
                  ),
                ],
              )),
              SizedBox(height: height * 0.09),
              Padding(
                  padding: EdgeInsets.all(width * 0.01),
                  child: InkWell(
                    onTap: () {
                      // context.pushNamed(RouteConstants.onboarding);
                    },
                    child: Text(
                      "By signing up, you agree to our Terms & Conditions and Privacy Policy",
                      style: theme.textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  )),
            ],
          ),
        ),
      )),
    );
  }

  void appleSignin(BuildContext context) async {
    try {
      signupController.isAppleLoading.value = true;
      await Get.put(AuthRepository()).signInWIthApple(context);
    } catch (e, s) {
      signupController.isAppleLoading.value = false;
      print("------------------------ ${e.toString()} $s ");
    }
    finally{
      signupController.isAppleLoading.value = false;
    }
  }

  void clickOnGoogleSignIn(GoRouter router, BuildContext context) async {
    try {
      signupController.isLoading.value = true;

      // final isConnected = await NetworkManager.instance.isConnected();
      // if (!isConnected) {
      //   // CM.showSnackBar(
      //   //   message: AppText.noInternetMessage, context: context,
      //   // );
      //   // Remove Loader
      //
      //   isLoading.value = false;
      //   return;
      // }

      var sign = await Get.put(AuthRepository())
          .signInWIthGoogleUserExistOrNot(context);
      print('${sign?.user} and ${sign?.credential}');

      signupController.isLoading.value = false;

      // if (context.mounted) {
      //   CM.showSnackBar(
      //       message: 'Account Created Successfully...',
      //       duration: Duration(seconds: 4),
      //       context: context);
      // }

    } catch (e, s) {
      signupController.isLoading.value = false;
      // CM.showSnackBar(context:context,message: e.toString());
      print("------------------------ ${e.toString()} $s ");
    }
  }
}
