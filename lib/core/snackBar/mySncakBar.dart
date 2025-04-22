import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:get/get.dart';

import '../components/text/my_textfont.dart';
import '../constant/app_colors.dart';
import '../constant/app_sizer.dart';
import 'AppDebouncer.dart';

class MySnackBar {
  static AppDebouncer _debouncer = AppDebouncer(milliseconds: 1000);

  static void showSuccess({
    String title = 'Action Completed',
    required String message,
    int durationInSeconds = 3                                                                                ,
    required BuildContext context,
  }) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          bottom: height * 0.1, // Position near the top
          left: width * 0.05,
          right: width * 0.05,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: height * 0.02, horizontal: width * 0.05),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(width * 0.04),
                border: Border.all(color: Colors.green),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.3),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        color: Colors.green,
                        size: width * 0.08,
                      ),
                      SizedBox(width: width * 0.03),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                                fontSize: width * 0.04,
                              ),
                            ),
                            SizedBox(height: height * 0.005),
                            Text(
                              message,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: width * 0.035,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: IconButton(
                      onPressed: () {
                        if (overlayEntry.mounted) {
                          overlayEntry.remove();
                        }
                      },
                      icon: Icon(Icons.close, color: Colors.black),
                      iconSize: width * 0.05,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    // Insert the snackbar into the overlay
    overlay?.insert(overlayEntry);

    // Automatically remove the snackbar after the duration
    Future.delayed(Duration(seconds: durationInSeconds), () {
      if (overlayEntry.mounted) {
        overlayEntry.remove();
      }
    });

  }


  static void showError({
    String title = 'Action Failed',
    required String message,
    int durationInSeconds = 3,
    required BuildContext context,
  }) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          bottom: height*0.1,// Position near the top
          left: width * 0.05,
          right: width * 0.05,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: height * 0.02, horizontal: width * 0.05),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(width * 0.04),
                border: Border.all(color: Colors.red),
                boxShadow: [
                  BoxShadow(
                    color: Colors.red.withOpacity(0.3),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: width * 0.08,
                      ),
                      SizedBox(width: width * 0.03),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: width * 0.04,
                              ),
                            ),
                            SizedBox(height: height * 0.005),
                            Text(
                              message,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: width * 0.035,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: IconButton(
                      onPressed: () {
                        if (overlayEntry.mounted) {
                          overlayEntry.remove();
                        }
                      },
                      icon: Icon(Icons.close, color: Colors.black),
                      iconSize: width * 0.05,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    // Insert the snackbar into the overlay
    overlay?.insert(overlayEntry);

    // Automatically remove the snackbar after the duration
    Future.delayed(Duration(seconds: durationInSeconds), () {
      if (overlayEntry.mounted) {
        overlayEntry.remove();
      }
    });
  }



  static void showWarning(
      {String title = 'Check Your Input',
        required String message,
        int durationInSeconds = 5,
        required BuildContext context}) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    _debouncer.run(() {
      Get.rawSnackbar(
        messageText: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(width * 0.04),
            border: Border.all(color: AppChatColor.appColorDartPink),
            boxShadow: [
              BoxShadow(
                color: AppChatColor.appColorDartPink.withOpacity(0.3),
                spreadRadius: 1,
                blurRadius: 2,
                offset: const Offset(0, 2), // changes position of shadow
              ),
            ],
          ),
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.05, vertical: height * 0.018),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/bottombarIcons/warningSnackBarIcon.svg',
                      width: width * 0.11,
                    ),
                    SizedBox(
                      width: width * 0.03,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MySubHeadingText(
                              text: title,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: height * 0.005,
                        ),
                        SizedBox(
                          width: width * 0.65,
                          child: MySubHeadingText(
                            text: message,
                            fontWeight: FontWeight.w400,
                            fontSize: width * 0.03,
                            maxLines: 2,
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                    onPressed: () {
                      Get.closeCurrentSnackbar();
                    },
                    icon: Icon(Icons.clear,
                        color: AppChatColor.appColorDartPink,
                        size: width * 0.052)),
              )
            ],
          ),
        ),
        backgroundColor: Colors.white,
        duration: Duration(seconds: durationInSeconds),
        snackPosition: SnackPosition.TOP,
      );
    });
  }


  static void showToast(
      {String message = 'Some thing went wrong. Please try again later.'} ) {
    _debouncer.run(() {
      Fluttertoast.showToast(
          msg: message,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 2,
          backgroundColor: Colors.grey.shade900,
          textColor: Colors.white,
          fontSize: AppRes.width*0.041);
    });
  }
}
