import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../core/routes/route_constant.dart';
import '../../../theme/theme_helper.dart';
import '../controller/onboarding_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(OnboardingController());
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        color: Colors.white,
        padding: EdgeInsets.only(top: height * 0.1),
        margin: EdgeInsets.only(left: 20, right: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
                height: height * 0.7,
                child: PageView.builder(
                  pageSnapping: true,
                  allowImplicitScrolling: true,
                  // scrollBehavior:  ScrollBehavior(),
                  dragStartBehavior: DragStartBehavior.start,
                  controller: controller.pageController.value,
                  itemCount: controller.pages,
                  physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  //      padEnds: true,
                  itemBuilder: (_, index) {
                    return Column(
                      children: [
                        // SizedBox(height: height * 0.01),
                        SvgPicture.asset(
                          controller.imageInfoList[index].imageText,
                          alignment: Alignment.topCenter,
                          height: height * 0.33,
                          width: width * 0.45,
                        ),

                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: height * 0.07),
                                Text(
                                  controller.imageInfoList[index].headingText,
                                  style:
                                      theme.textTheme.headlineLarge!.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1C2541),
                                    fontSize: width * 0.075,
                                    height: 1.5,
                                  ),
                                  textAlign: TextAlign.left,
                                ),
                                SizedBox(height: height * 0.02),
                                Padding(
                                  padding: const EdgeInsets.only(right: 15.0),
                                  child: Text(
                                    controller
                                        .imageInfoList[index].subHeadingText,
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black.withOpacity(0.4),
                                        fontSize: width * 0.041,
                                        // height: 1.5,
                                        ),
                                    textAlign: TextAlign.left,
                                  ),
                                ),
                                // Text('data', style: TextStyle(fontSize: 18,color : Colors.black),)
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                )),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => Padding(
          padding: EdgeInsets.only(
            bottom: height * 0.070,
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
                overlayColor: WidgetStateProperty.all(Colors.transparent),
                onTap: () {
                  controller.pageController.value.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.linearToEaseOut,
                  );

                  if (controller.currentPage.value == 2) {
                    // Get.offNamed(AppRoutes.signup);
                    completeOnboarding(context);
                    context.goNamed(RouteConstants.signup);

                    // context.pushNamed(RouteConstants.custom_bottom_bar);
                  }
                },
                child: Padding(
                  padding: EdgeInsets.only(right: width * 0.09),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(

                        height: height * 0.043,
                        width: controller.currentPage.value != 2
                            ? height * 0.08
                            : height * 0.18,
                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          color: theme.colorScheme.primary,
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                        ),
                        child: controller.currentPage.value != 2
                            ? Icon(
                                Icons.arrow_right_alt,
                                color: Colors.white,
                                size: height * 0.03,
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    " Get Started",
                                    style: theme.textTheme.titleSmall!.copyWith(
                                      fontSize: 14,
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



  void completeOnboarding(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_complete', true); // Save flag

    // Navigate to the signup screen
    context.goNamed(RouteConstants.signup);
  }

}
