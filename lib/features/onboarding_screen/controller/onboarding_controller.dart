import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/core/constant/app_svg.dart';
import '../../../core/constant/app_images.dart';
import '../../../core/constant/app_text.dart';
import '../model/text_image.dart';

class OnboardingController extends GetxController {
  var currentPage = 0.obs;
  int pages = 3;
  RxDouble progress = 0.25.obs;
  var controller;
  final pageController = PageController(
    viewportFraction: 1,
    keepPage: true,
    initialPage: 0,
  ).obs;

  List<ImageInfoModel> imageInfoList = [
    ImageInfoModel(
      AppSvg.imgOnboardng1,
      // AppImage.indian_girl,
      AppText.onboarding1HeadingText,
      AppText.onboarding1Content,
    ),
    ImageInfoModel(
      AppSvg.imgOnboardng2,
        // AppImage.indian_girl,
       "Personalize your profile",
        "Tell others about your routine, hobbies, and lifestyle to find roommates who vibe with your way of living."
    ),
    ImageInfoModel(
      AppSvg.imgOnboardng3,
      // AppImage.indian_girl,
      AppText.onboarding3HeadingText,
      AppText.onboarding3Content,
    ),
  ];

  @override
  void onInit() {
    controller = PageController(
      viewportFraction: 0.8,
    );
    super.onInit();
    pageController.value.addListener(() {
      handlePageChange(pageController.value.page!.round());
    });
  }

  void handlePageChange(int pageIndex) {
    if (pageIndex == 0) {
      progress.value = 0.25;
    } else if (pageIndex == 1) {
      progress.value = 0.50;
    } else if (pageIndex == 2) {
      progress.value = 0.75;
    } else {
      progress.value = 1.0;
    }

    currentPage.value = pageIndex;

  }
}


