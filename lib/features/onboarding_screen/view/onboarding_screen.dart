import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../core/constant/app_sizer.dart';
import '../../../core/constant/app_text.dart';
import '../../../core/routes/route_constant.dart';
import '../../../core/utils/size_utils.dart';
import '../../../theme/theme_helper.dart';
import '../controller/onboarding_controller.dart';

class OnboardingScreen extends GetView {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(OnboardingController());
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        color: Colors.white,
        padding: EdgeInsets.only(top:100),
        margin:
            EdgeInsets.only(left: 20, right: width * 0.00),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: mediaQueryData.size.height * 0.73,
              child: Obx(() => PageView.builder(
                    pageSnapping: true,
                    allowImplicitScrolling: true,
                    scrollBehavior: const ScrollBehavior(),
                    dragStartBehavior: DragStartBehavior.start,
                    controller: controller.pageController.value,
                    itemCount: controller.pages,
                    physics: const BouncingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    padEnds: true,
                    itemBuilder: (_, index) {
                      return Column(
                        children: [
                          SizedBox(height: height * 0.02),
                          SvgPicture.asset(
                            controller.imageInfoList[index].imageText,
                            alignment: Alignment.topCenter,
                            height: height * 0.28,
                            width: width * 0.4,
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 5),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: height * 0.07),
                                  if (index == 0) ...{

                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          AppText.welcomeTo,
                                          style: theme.textTheme.headlineLarge,
                                          textAlign: TextAlign.left,
                                        ),
                                      ],
                                    ),
                                  } else ...{
                                    Text(
                                      controller
                                          .imageInfoList[index].HeadingText,
                                      style: theme.textTheme.headlineMedium,
                                      textAlign: TextAlign.left,
                                    ),
                                  },
                                  SizedBox(height: 10),
                                  Text(
                                    controller
                                        .imageInfoList[index].HeadingText,
                                    style: theme.textTheme.titleLarge!.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF1C2541),
                                      height: 1.5,
                                    ),
                                    textAlign: TextAlign.left,
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  if (index == 1)
                                    Text(
                                      AppText.onboardingExtra.capitalize!,
                                      style: theme.textTheme.titleSmall,
                                    )
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  )),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => Padding(
          padding: EdgeInsets.only(
            bottom: 15,
            right: 23,
            left: 23,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SmoothPageIndicator(
                controller: controller.pageController.value,
                count: controller.pages,
                effect: ExpandingDotsEffect(
                  activeDotColor: theme.primaryColor,
                  dotColor: theme.colorScheme.secondary,
                  radius: 10,
                  spacing: 5,
                  dotHeight: 9,
                  expansionFactor: 3,
                  dotWidth: 20,
                  strokeWidth: 2,
                ),
              ),
              InkWell(
                splashColor: Colors.transparent,
                overlayColor: MaterialStateProperty.all(Colors.transparent),
                onTap: () {
                  controller.pageController.value.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.linearToEaseOut,
                  );
                  if (controller.currentPage.value == 2) {
                    // Get.offNamed(AppRoutes.signup);
                  }
                },
                child: Padding(
                  padding: EdgeInsets.only(right: 17),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        height: height * 0.043,
                        width: height * 0.11,
                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                        child: const Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
