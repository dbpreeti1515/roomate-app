import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/components/text/my_text_poppins.dart';
import 'package:roomate/core/constant/app_colors.dart';
import 'package:roomate/core/constant/app_sizer.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:roomate/data/models/flat_overall_model.dart';
import 'package:roomate/features/explore/controller/profile_card_controller.dart';
import 'package:roomate/features/explore/repo/explore_repository.dart';
import 'package:roomate/features/explore/widget/filter_explore_widget.dart';
import 'package:roomate/features/explore/widget/profile_card.dart';
import 'package:swipe_cards/swipe_cards.dart';
import '../../../../core/components/text/my_textfont.dart';
import '../../../../data/models/overrall_model.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/explore_controller.dart';
import '../../widget/filter_explore_flat_widget.dart';
import '../../widget/flat_card.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late CurrentUserController currentUserController;
  late FilterExploreController filterController;
  late ExploreController controller;

  @override
  void initState() {
    currentUserController = Get.put(CurrentUserController());
    filterController = Get.put(FilterExploreController());
    controller = Get.put(ExploreController());

    // controller.fetchCurrentUser(context);
    controller.fetchUserData(context);
    super.initState();
  }
  // @override
  // void initState() {
  //   super.initState();
  //
  //   // Ensure actions run after the first frame
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     currentUserController = Get.put(CurrentUserController());
  //     filterController = Get.put(FilterExploreController());
  //     controller = Get.put(ExploreController());
  //     currentUserController.fetchUserDataUid(context);
  //     controller.fetchUserData(context);
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    log("-----------------------------dsd-${currentUserController.currentUserData.value?.tellUsAboutYourself.fullName ?? 'Unknown User'} "); ////

    // String name = currentUserController.currentUserData.value?.tellUsAboutYourself.fullName ?? "User";
    ExploreRepository exploreRepository = ExploreRepository();
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Obx(
        (){
          return !currentUserController.isCurrentUserNull.value && controller.isUserFetched.value ? Column(
          // mainAxisAlignment: MainAxisAlignment.start,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: height * 0.02,
            ),
            Padding(
              padding: EdgeInsets.only(left: 18.0, top: 40),

              // child: Container(
              //   width: double.infinity,
              //   child: Obx(
              //     () => controller.isUserFetched.value
              //         ? MyTextPoppins(
              //             textAlign: TextAlign.start,
              //             text:
              //                 "Hi, ${currentUserController.currentUserData.value!.tellUsAboutYourself.fullName.split(' ').first.isEmpty ? currentUserController.currentUserData.value!.tellUsAboutYourself.fullName : currentUserController.currentUserData.value!.tellUsAboutYourself.fullName.split(' ').first}",
              //             fontWeight: FontWeight.w600,
              //             fontSize: AppSizer.fontSize22,
              //           )
              //         : SizedBox(
              //             width: width * 0.01,
              //             height: height * 0.01,
              //             child: Text('...')),
              //   ),
              // ),

              child: Container(
                width: double.infinity,
                child: Obx(
                      () => controller.isUserFetched.value
                      ? Row(
                    children: [
                      // Name display
                      MyTextPoppins(
                        textAlign: TextAlign.start,
                        text:
                        "Hi, ${currentUserController.currentUserData.value!.tellUsAboutYourself.fullName.split(' ').first.isEmpty ? currentUserController.currentUserData.value!.tellUsAboutYourself.fullName : currentUserController.currentUserData.value!.tellUsAboutYourself.fullName.split(' ').first}",
                        fontWeight: FontWeight.w600,
                        fontSize: AppSizer.fontSize22,
                      ),

                      // If the first name is "Unknown", show the "i" button
                      if (currentUserController.currentUserData.value!.tellUsAboutYourself.fullName.split(' ').first == 'Unknown')
                        IconButton(
                          icon: Icon(Icons.info_outline), // The "i" button
                          onPressed: () {
                            context.pushNamed(RouteConstants.profile_detail_screen);
                          },
                        ),
                    ],
                  )
                      : SizedBox(
                    width: width * 0.01,
                    height: height * 0.01,
                    child: Text('...'),
                  ),
                ),
              ),

            ),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05, vertical: height * 0.01),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      RichText(
                        text: TextSpan(
                          text: "Let's find your ideal  ",
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                            fontSize: width * 0.041,
                          ),
                          children: [
                            TextSpan(
                              text: "Roomie!",
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: theme.primaryColor,
                                fontWeight: FontWeight.w400,
                                fontSize: width * 0.041,
                                // Underline added
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.041),
                    child: InkWell(
                      onTap: () async {
                        // // FilterExploreScreen().showFilterExploreScreen(context);
                        // controller.isRoomie.value
                        //     ? FilterExploreScreen()
                        //     : FilterExploreFlatScreen()
                        //         .showFilterExploreScreen(context);
                        /// ---- updated
                        print('isRoomie: ${controller.isRoomie.value}');
                        await FilterExploreScreen(xContext: context,)
                            .showFilterExploreScreen(context);

                        // log("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%");
                        // setState(() {
                        //   controller.initilisation(context);
                        // });
                      },
                      child: Row(
                        children: [
                          Text(
                            'Filter',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: width * 0.041,
                            ),
                          ),
                          SizedBox(width: 4),
                          SvgPicture.asset(
                            AppSvg.filter,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.02),
            // ProfileCard(),
            Obx(() {
              return controller.isUserFetched.value
                  ? Obx(() {
                      // log("%%%%%%%%%% ${controller.stackFinished.value}");
                      return controller.stackFinished.value ||
                              controller.swipeItems.isEmpty
                          ? Padding(
                              padding:
                                  EdgeInsets.symmetric(horizontal: width * 0.08),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: height * 0.20,
                                  ),
                                  Center(
                                    child: SvgPicture.asset(
                                      'assets/svg/icons/empty-box.svg',
                                      width: width * 0.3,
                                    ),
                                  ),
                                  SizedBox(
                                    height: height * 0.034,
                                  ),
                                  MySubHeadingText(
                                    text: (controller.stackFinished.value)
                                        ? 'No Profile Available'
                                        : 'No More Profile Available',
                                    fontSize: width * 0.048,
                                    fontWeight: FontWeight.w600,
                                    color: AppColor.primaryColor,
                                  ),
                                  SizedBox(
                                    height: height * 0.008,
                                  ),

                                  // MySubHeadingText(
                                  //   text: (controller.stackFinished.value)
                                  //       ? 'We could not find profile in ${((10*currentUserController.rangeFactor.value)/2).toInt()} KM of range. Click below to expand the search.'
                                  //       : 'in ${10*currentUserController.rangeFactor.value}KM of Range',
                                  //   fontSize: width * 0.037,
                                  //   fontWeight: FontWeight.w500,
                                  //   color: Colors.black.withOpacity(0.8),
                                  // ),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      MyTextPoppins(
                                        text: 'We could not find profiles in ',
                                        fontSize: width * 0.037,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black.withOpacity(0.8),
                                      ),
                                      MyTextPoppins(
                                        text:
                                           filterController.isFilterRequired.value ?'${filterController.locationMinController.text}-${filterController.locationMaxController.text} KM'  : '${((10 * currentUserController.rangeFactor.value) / 2).toInt()} KM',

                                        fontSize: width * 0.037,
                                        fontWeight: FontWeight.w600,
                                        color: AppColor
                                            .primaryColor, // Applying primary color here
                                      ),
                                    ],
                                  ),
                                  MyTextPoppins(
                                    text:
                                        ' of range. Click below to expand the search.',
                                    fontSize: width * 0.037,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black.withOpacity(0.8),
                                  ),
                                  SizedBox(
                                    height: height * 0.03,
                                  ),
                                  InkWell(
                                    onTap: () async {
                                      if((10*currentUserController.rangeFactor.value <= 200 )){
                                        controller.isUserFetched.value = false;
                                        filterController.isFilterRequired.value =
                                        false;
                                        currentUserController
                                            .isFullDataFetchRqd.value = true;
                                        controller.swipeItems.value = [];
                                        // await currentUserController.fetchUserDataUid(context); //To Refresh the current user
                                        await controller.fetchUserData(context); //
                                        //setState((){});////
                                      }else{
                                      MySnackBar.showToast(message: "You exceed the search range!");
                                      currentUserController.rangeFactor.value =2;
                                      }

                                    },
                                    child: MySubHeadingText(
                                      text:  "View More Profiles",
                                      fontSize: width * 0.045,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.blueAccent,
                                      textDecoration: TextDecoration
                                          .underline, // Add underline here
                                    ),

                                  ),
                                ],
                              ),
                            )
                          : Expanded(
                              child: SwipeCards(
                                matchEngine: controller.matchEngine,
                                itemBuilder: (BuildContext contextt, int index) {
                                  final user = controller.swipeItems.value[index]
                                      .content as OverallModel;
                                  return ProfileCard(
                                    user: user, //
                                    onLike: () async {
                                      controller.matchEngine.currentItem?.like();

                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Row(
                                            children: [
                                              Icon(Icons.favorite,
                                                  color:
                                                      Colors.white), // Heart icon
                                              SizedBox(width: 10),
                                              Text(
                                                  '${user?.tellUsAboutYourself.fullName} Liked!',
                                                  style: TextStyle(
                                                      color: Colors.white)),
                                            ],
                                          ),
                                          backgroundColor:
                                              Colors.green, // Green background
                                          behavior: SnackBarBehavior
                                              .floating, // Floating style Snackbar
                                          duration: Duration(
                                              seconds:
                                                  2), // Duration for visibility
                                        ),
                                      );

                                      // await exploreRepository.addToLikedProfiles(likedUserId: user.userData.userId, context: context);
                                    },
                                    onNope: () async {
                                      print(
                                          "--------------distlikedd ${user.tellUsAboutYourself.fullName}");
                                      // ScaffoldMessenger.of(context).showSnackBar(
                                      //   SnackBar(
                                      //     content: Row(
                                      //       children: [
                                      //         Icon(Icons.heart_broken, color: Colors.white), // Heart icon
                                      //         SizedBox(width: 10),
                                      //         Text('${user.tellUsAboutYourself.fullName} Disliked!', style: TextStyle(color: Colors.white)),
                                      //       ],
                                      //     ),
                                      //     backgroundColor: Colors.red,  // Green background
                                      //     behavior: SnackBarBehavior.floating, // Floating style Snackbar
                                      //     duration: Duration(seconds: 2), // Duration for visibility
                                      //   ),
                                      // );

                                      controller.matchEngine.currentItem?.nope();
                                      // await exploreRepository.addToDislikedProfiles(dislikedUserId: user.userData.userId, context: context);
                                    },
                                  ); // Pass the user to ProfileCard
                                },
                                onStackFinished: () {
                                  // controller.fetchUserData(context);
                                  controller.stackFinished.value = true;
                                },
                                upSwipeAllowed: false,
                                fillSpace: true,
                                itemChanged: (swipItem, i) {
                                  exploreRepository.addToViewedProfiles(
                                      viewedUserId: controller.swipeItems.value[i]
                                          .content.userData.userId,
                                      context: context);
                                  print(i);
                                },
                              ),
                            );
                    })
                  : SizedBox(
                      height: height * 0.7,
                      child: Center(child: CircularProgressIndicator()),
                    );
            }),

            // Obx(
            //         () => controller.stackFlatFinished.value ||
            //                 controller.swipeItems.valueFlat.isEmpty
            //             ? Column(
            //                 mainAxisAlignment: MainAxisAlignment.center,
            //                 crossAxisAlignment: CrossAxisAlignment.center,
            //                 children: [
            //                   SizedBox(
            //                     height: height * 0.3,
            //                   ),
            //                   Center(
            //                     child: SvgPicture.asset(
            //                       'assets/svg/icons/empty-box.svg',
            //                       width: width * 0.3,
            //                     ),
            //                   ),
            //                   MySubHeadingText(
            //                     text: controller.stackFlatFinished.value ? 'No more Profile available' : 'No  Profile available',
            //                     fontSize: width * 0.036,
            //                     fontWeight: FontWeight.w600,
            //                     color: Colors.black,
            //                   ),
            //                 ],
            //               )
            //             : Expanded(
            //                 child: SwipeCards(
            //                   matchEngine: controller.matchEngineFlat,
            //                   itemBuilder: (BuildContext context, int index) {
            //                     FlatOverallModel user =
            //                         controller.swipeItemsFlat[index].content;
            //
            //                     return FlatCard(
            //                       user: user.overrallModel,
            //                       flatData: user.listYourFlat,
            //                       onLike: () async {
            //                         log("--------------------liked -- ${user.listYourFlat.flatType}");
            //                         profileCardController.showHeart.value = true;
            //                         Future.delayed(
            //                             Duration(milliseconds: 1000), () {});
            //                         Future.delayed(Duration(milliseconds: 1000),
            //                             () {
            //                           profileCardController.showHeart.value =
            //                               false;
            //                           controller.matchEngineFlat.currentItem
            //                               ?.like();
            //                         });
            //                         // await exploreRepository.addToLikedProfiles(likedUserId: user.userData.userId, context: context);
            //                       },
            //                       onNope: () async {
            //                         controller.matchEngineFlat.currentItem
            //                             ?.nope();
            //                         // await exploreRepository.addToDislikedProfiles(dislikedUserId: user.userData.userId, context: context);
            //                       },
            //                     ); // Pass the user to ProfileCard
            //                   },
            //                   onStackFinished: () {
            //                     // controller.fetchUserData(context);
            //                     controller.stackFlatFinished.value = true;
            //                   },
            //                   upSwipeAllowed: false,
            //                   fillSpace: true,
            //                   itemChanged: (swipItem, i) {
            //                     // exploreRepository.addToViewedProfiles(
            //                     //     viewedUserId: controller
            //                     //         .swipeItemsFlat[i].content.userData.userId,
            //                     //     context: context);
            //                     // print(i);
            //                   },
            //                 ),
            //               ),
            //       )

          ],
        ) : Center(child: InkWell(
          onTap: (){
            context.go(RouteConstants.tell_us_about_ur_screen);
          },
          child: controller.isUserFetched.value  ? MySubHeadingText(
            text:  "Please Register Your Account",
            fontSize: width * 0.045,
            fontWeight: FontWeight.w600,
            color: Colors.blueAccent,
            textDecoration: TextDecoration
                .underline, // Add underline here
          ) : CircularProgressIndicator(color: AppColor.primaryColor,),
        ),);
  } ),
    );
  }
//
}
