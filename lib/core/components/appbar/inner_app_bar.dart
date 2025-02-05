import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/components/text/my_text_poppins.dart';

import '../../../theme/theme_helper.dart';
import '../../constant/app_colors.dart';
import '../../constant/app_sizer.dart';
import '../text/my_text.dart';

class InnerAppBar extends StatelessWidget {
  InnerAppBar(
      {super.key,
      required this.title,
      this.onTap,
      this.arrowColor,
      this.isBack,
        this.textColor,
      this.centerTitle,
      this.heightPadding,
      this.widthPadding
      });
  final String title;
  GestureTapCallback? onTap;
  Color? arrowColor;
  bool? isBack;
  bool? centerTitle;
  double? heightPadding;
  double? widthPadding;
  Color?  textColor;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(

      padding: EdgeInsets.only(top: heightPadding ?? height * 0.02,),
      decoration: BoxDecoration(
        color: AppColor.white,
        // boxShadow: [
        //   BoxShadow(
        //     color: AppColor.black.withOpacity(0.1),
        //     spreadRadius: 1,
        //     blurRadius: 15,
        //     offset: const Offset(0, 3),
        //   ),
        // ],
      ),
      child: AppBar(

        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        foregroundColor: Colors.white,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.white,

        titleSpacing: 0,
        leadingWidth: isBack == false ? width * 0.05 : width * 0.12,
        leading: isBack == false
            ? SizedBox()
            : IconButton(
                icon: Icon(
                  Icons.arrow_back_ios,
                  color: arrowColor ?? theme.primaryColor,
                  size: height * 0.03,
                ),
                onPressed: onTap ??
                    () {
                      GoRouter.of(context).pop();
                    }),
        centerTitle: centerTitle ?? false,
        title:  MyTextPoppins(
          text : title,
          color: textColor ?? Colors.black ,
          fontWeight: FontWeight.w600,
          // style: theme.textTheme.headlineMedium!.copyWith(
          //   color: textColor ?? Colors.black ,
          //   fontWeight: FontWeight.w500,
          // ),
          maxLines: 2,
          fontSize: AppSizer.fontSize22,
          // overflow: TextOverflow.visible,
        )
      ),
    );
  }
}

class InnerSortFilterAppBar extends StatelessWidget {
  InnerSortFilterAppBar(
      {super.key,
        required this.title,
        this.onTap,
        this.arrowColor,
        this.isBack});
  final String title;
  GestureTapCallback? onTap;
  Color? arrowColor;
  bool? isBack;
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
            color: AppColor.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 15,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: AppBar(
        titleSpacing: 0,
        leadingWidth: isBack == false ? width * 0.05 : width * 0.12,
        backgroundColor: theme.colorScheme.background,
        elevation: 0,
        leading: isBack == false
            ? SizedBox()
            : IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: arrowColor ?? theme.primaryColor,
              size: height * 0.02,
            ),
            onPressed: onTap ??  () {
                  GoRouter.of(context).pop();
            }),
        centerTitle: false,
        title: Text(
          title,
          style: theme.textTheme.headlineMedium!
             .copyWith(color: Colors.black, fontWeight: FontWeight.w600),
        ),

      ),
    );
  }
}



class InnerAppBar2Liner extends StatelessWidget {
  InnerAppBar2Liner({
    super.key,
    required this.title,
    this.onTap,
    this.arrowColor,
    this.isBack,
    this.centerTitle,
    this.heightPadding,
    required this.widthPadding,
  });

  final String title;
  final GestureTapCallback? onTap;
  final Color? arrowColor;
  final bool? isBack;
  final bool? centerTitle;
  final double? heightPadding;
  final double widthPadding;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.only(top: heightPadding ?? height * 0.02, right: width*0.08),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isBack ?? true)
            IconButton(
              icon: Icon(
                Icons.arrow_back_ios,
                color: arrowColor ?? theme.primaryColor,
                size: height * 0.03,
              ),
              onPressed: onTap ??
                      () {
                    GoRouter.of(context).pop();
                  },
            ),
            Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: widthPadding,),
              child: Text(
                title,
                style: theme.textTheme.headlineMedium!.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2, // Allows the text to wrap up to two lines
                overflow: TextOverflow.ellipsis, // Adds ellipsis if text overflows after two lines
                textAlign: centerTitle == true ? TextAlign.center : TextAlign.start,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
