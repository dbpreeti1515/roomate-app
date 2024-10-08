import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:roomate/core/common/common_widget.dart';
import 'package:roomate/core/components/buttons/sideOutlineButton.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';

class SignupContactScreen extends GetView {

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
                SizedBox(height: height * 0.035),
                CW.commonTextField(
              lableText: 'Contact Number',
              prefixIcon: Padding(
                padding:  EdgeInsets.all(width * 0.02),
                child: SvgPicture.asset(AppSvg.phone),
              ),
            ),
                // SizedBox(height: height * 0.035),
                // RichText(
                //     text: TextSpan(
                //       text: 'Already a member? ',
                //       style: theme.textTheme.bodyMedium?.copyWith(
                //         color: Colors.black,
                //         fontWeight: FontWeight.w400,
                //       ),
                //       children: [
                //         TextSpan(
                //           text: 'Log In',
                //           style: theme.textTheme.bodyMedium?.copyWith(
                //             color: theme.primaryColor,
                //             fontWeight: FontWeight.w600,
                //           ),
                //         ),
                //       ],
                //     )),
                // SizedBox(height: height * 0.09),
              ],
            ),
          ),
        ));

  }


}
