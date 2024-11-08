import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/components/appbar/inner_app_bar.dart';
import 'package:roomate/core/components/buttons/sideOutlineButton.dart';
import 'package:roomate/core/routes/app_routes.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/features/sign_in/view/screen/signin_screen.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';

class SignupScreen extends GetView {

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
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
                fontWeight: FontWeight.w500,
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
            RichText(
                text: TextSpan(
              text: 'Welcome to ',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
              children: [
                TextSpan(
                  text: 'RoomEase',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: theme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            )),
            SizedBox(height: height * 0.025),
            SideOutlineButton(
              title: "Continue With Contact Number",
              iconpath: AppSvg.phone,
              buttonWidth: width * 0.15,
              buttonHeight: height * 0.035,
              onPressed: () {
                context.pushNamed(RouteConstants.signup_contact);
              },
            ),
            SizedBox(height: height * 0.025),
            SideOutlineButton(
              title: "Continue With Gmail",
              iconpath: AppSvg.email,
              buttonWidth: width * 0.229,
              buttonHeight: height * 0.035,
            ),
            SizedBox(height: height * 0.025),
            SideOutlineButton(
              title: "Continue With Apple",
              iconpath: AppSvg.apple,
              buttonWidth: width * 0.235,
              buttonHeight: height * 0.035,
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
              padding:  EdgeInsets.all(width*0.01),
              child: InkWell(
                onTap: (){
                  context.pushNamed(RouteConstants.onboarding);
                },
                child: Text(
                 "By signing up, you agree to our Terms & Conditions and Privacy Policy",
                  style: theme.textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              )
            ),
          ],
        ),
      ),
    ));

  }


}
