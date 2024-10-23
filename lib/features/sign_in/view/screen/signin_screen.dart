import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/common/common_widget.dart';
import 'package:roomate/core/components/buttons/app_button.dart';
import 'package:roomate/core/components/buttons/sideOutlineButton.dart';
import '../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../theme/theme_helper.dart';

class SigninScreen extends GetView {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(

        appBar: PreferredSize(
          preferredSize: Size.fromHeight(height * 0.08),
          child: InnerAppBar(
            isBack: true,
            title: 'Sign In',
            arrowColor: AppColor.black,
            onTap: () => context.go('/home?index=4'),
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
                  SizedBox(height: height * 0.035),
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
                  SizedBox(
                    height: height * 0.039,
                  ),
                  CW.commonTextField(
                    lableText: 'Email Address / Contact Number',
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(width * 0.03),
                      child: SizedBox(
                        width: width * 0.075,
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              AppSvg.email_black,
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
                  ),
                  SizedBox(
                    height: height * 0.039,
                  ),
                  AppButton(
                      title: "Sign In",
                      onTap: () {
                        // context
                        //     .pushNamed(RouteConstants.tell_us_about_ur_screen);
                        GoRouter.of(context).goNamed(RouteConstants.tell_us_about_ur_screen);
                      }),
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
                        recognizer: TapGestureRecognizer()..onTap = () {},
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
                  SideOutlineButton(
                    title: "Continue With Gmail",
                    iconpath: AppSvg.email,
                    buttonWidth: width * 0.23,
                    buttonHeight: height * 0.035,
                  ),
                  SizedBox(height: height * 0.025),
                  SideOutlineButton(
                    title: "Continue With Apple",
                    iconpath: AppSvg.apple,
                    buttonWidth: width * 0.23,
                    buttonHeight: height * 0.035,
                  ),
                ],
              ),
            ),
          ),
        ));

  }
}
