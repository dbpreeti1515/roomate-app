import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/components/appbar/inner_app_bar.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../core/routes/app_routes.dart';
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
                    scrollBehavior:  ScrollBehavior(),
                    dragStartBehavior: DragStartBehavior.start,
                    controller: controller.pageController.value,
                    itemCount: controller.pages,
                    physics:  BouncingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    padEnds: true,
                    itemBuilder: (_, index) {
                    return Column(
                        children: [
                          SizedBox(height: height * 0.01),
                          SvgPicture.asset(
                            controller.imageInfoList[index].imageText,
                            alignment: Alignment.topCenter,
                            height: height * 0.38,
                            width: width * 0.45,
                          ),
                          // Align(
                          //   alignment: Alignment.bottomCenter,
                          //   child: Padding(
                          //     padding:
                          //         const EdgeInsets.symmetric(horizontal: 5),
                          //     child: Column(
                          //       mainAxisAlignment: MainAxisAlignment.start,
                          //       crossAxisAlignment: CrossAxisAlignment.start,
                          //       children: [
                          //         SizedBox(height: height * 0.07),
                          //         Text(
                          //           controller
                          //               .imageInfoList[index].headingText,
                          //           style: theme.textTheme.headlineLarge!.copyWith(
                          //             fontWeight: FontWeight.w600,
                          //             color:  Color(0xFF1C2541),
                          //             fontSize: width*0.075,
                          //             height: 1.5,
                          //           ),
                          //           textAlign: TextAlign.left,
                          //         ),
                          //         SizedBox(height: height * 0.02),
                          //         Text(
                          //           controller
                          //               .imageInfoList[index].subHeadingText,
                          //           style: theme.textTheme.titleSmall!.copyWith(
                          //             fontWeight: FontWeight.w500,
                          //             color: Colors.black.withOpacity(0.4),
                          //             height: 1.5,
                          //           ),
                          //           textAlign: TextAlign.left,
                          //         ),
                          //       ],
                          //     ),
                          //   ),
                          // ),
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
          padding:  EdgeInsets.only(
            bottom: height * 0.1,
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
                    context.pushNamed(RouteConstants.signup);
                    // context.pushNamed(RouteConstants.explore_screen);
                  }

                },
                child: Padding(
                  padding: EdgeInsets.only(right: width * 0.09),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        height: height * 0.043,
                        width : controller.currentPage.value != 2 ?  height * 0.08 : height * 0.18,

                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          color: theme.colorScheme.primary,
                          borderRadius: const BorderRadius.all(Radius.circular(10)),
                        ),
                        child:controller.currentPage.value != 2 ? Icon(
                          Icons.arrow_right_alt,
                          color: Colors.white,
                          size: height * 0.03,
                        ) : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              " Get Started",
                              style: theme.textTheme.titleSmall!.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            Icon(
                              Icons.arrow_right_alt,
                              color: Colors.white,
                              size: height * 0.03,
                            ),
                          ],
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
