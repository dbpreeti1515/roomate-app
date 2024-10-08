import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../constant/app_colors.dart';

import '../../constant/app_sizer.dart';
import '../../constant/app_svg.dart';
import '../text/my_text.dart';

class CommonAppBar extends StatelessWidget {
  const CommonAppBar({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      padding: EdgeInsets.only(top: height * 0.02),
      decoration: BoxDecoration(
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            color: AppColor.black.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 15,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: AppBar(
        leading: InkWell(
          onTap: () => Scaffold.of(context).openDrawer(),
          child: Padding(
            padding: EdgeInsets.only(left: width * 0.05),
         //   child: SvgPicture.asset(AppSvg.menu03),
          ),
        ),
        leadingWidth: width * 0.12,
        // title: AppTextRaleway(
        //   text: title,
        //   fontSize: AppSizer.fontSize20,
        //   fontWeight: FontWeight.bold,
        // ),
        centerTitle: true,
        actions: [
          InkWell(
           // onTap: () => Get.toNamed(AppRoutes.notification),
            child: Padding(
              padding: EdgeInsets.only(right: width * 0.025),
            //  child: SvgPicture.asset(AppSvg.notification),
            ),
          ),
          InkWell(
           /// onTap: () => Get.toNamed(AppRoutes.chatOverview),
            child: Padding(
              padding: EdgeInsets.only(right: width * 0.05),
            //  child: SvgPicture.asset(AppSvg.comment01),
            ),
          ),
        ],
      ),
    );
  }
}
