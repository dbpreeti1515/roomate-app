import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/data/models/flat_overall_model.dart';
import 'package:roomate/features/explore/controller/profile_card_controller.dart';
import 'package:roomate/features/explore/repo/explore_repository.dart';
import 'package:roomate/features/explore/widget/filter_explore_widget.dart';
import 'package:roomate/features/explore/widget/profile_card.dart';
import 'package:swipe_cards/swipe_cards.dart';
import '../../../../core/components/text/my_textfont.dart';
import '../../../../core/utils/calculate_age.dart';
import '../../../../core/utils/filter_user.dart';
import '../../../../data/models/overrall_model.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/explore_controller.dart';
import '../../widget/filter_explore_flat_widget.dart';
import '../../widget/flat_card.dart';

class ExploreScreen extends StatefulWidget {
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
    currentUserController.fetchUserDataUid(context);

    controller.fetchCurrentUser(context);
    controller.isRoomie.value
        ? controller.fetchUserData(context)
        : controller.fetchUserDataForFlat(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ExploreRepository exploreRepository = ExploreRepository();
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    ProfileCardController profileCardController =
        Get.put(ProfileCardController());

    return Scaffold(
      body: Column(
        // mainAxisAlignment: MainAxisAlignment.start,
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: height * 0.02,
          ),
          Padding(
            padding: EdgeInsets.only(left: 18.0, top: 30),
            child: Container(
              width: double.infinity,
              child: Obx(
                () => controller.isUserFetched.value
                    ? Text(
                        textAlign: TextAlign.start,
                        "Hi, ${controller.currentUser?.displayName}",
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w400,
                        ),
                      )
                    : SizedBox(
                        width: width * 0.01,
                        height: height * 0.01,
                        child: Text('...')),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.05, vertical: height * 0.02),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() => GestureDetector(
                      onTap: () async {
                        String? selectedValue = await showMenu<String>(
                          context: context,
                          position: RelativeRect.fromLTRB(100, 100, 100, 100),
                          items: [
                            PopupMenuItem(
                              value: "Roomie",
                              child: Text(
                                "Roomie",
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: controller.isRoomie.value
                                      ? theme.primaryColor
                                      : Colors.black45,
                                  fontWeight: FontWeight.w400,
                                  decoration: TextDecoration
                                      .underline, // Underline added
                                ),
                              ),
                            ),
                            PopupMenuItem(
                              value: "Flat",
                              child: Text(
                                "Flat",
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: !controller.isRoomie.value
                                      ? theme.primaryColor
                                      : Colors.black45,
                                  fontWeight: FontWeight.w400,
                                  decoration: TextDecoration
                                      .underline, // Underline added
                                ),
                              ),
                            ),
                          ],
                        );

                        // Update the controller value based on selection
                        if (selectedValue != null) {
                          controller.isRoomie.value =
                              (selectedValue == "Roomie");
                          setState(() {});
                        }
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          RichText(
                            text: TextSpan(
                              text: "Let's find your ideal  ",
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                              children: [
                                TextSpan(
                                  text: controller.isRoomie.value
                                      ? "Roomie"
                                      : "Flat",
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    color: theme.primaryColor,
                                    fontWeight: FontWeight.w400,
                                    decoration: TextDecoration
                                        .underline, // Underline added
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.arrow_drop_down,
                            color: theme.primaryColor,
                          ),
                        ],
                      ),
                    )),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.041),
                  child: InkWell(
                    onTap: () {
                      // // FilterExploreScreen().showFilterExploreScreen(context);
                      // controller.isRoomie.value
                      //     ? FilterExploreScreen()
                      //     : FilterExploreFlatScreen()
                      //         .showFilterExploreScreen(context);

                      /// ---- updated
                      print('isRoomie: ${controller.isRoomie.value}');
                      if (controller.isRoomie.value) {
                        FilterExploreScreen().showFilterExploreScreen(context);
                      } else {
                        FilterExploreFlatScreen().showFilterExploreScreen(context);
                      }
                    },
                    child: Row(
                      children: [
                        Text(
                          'Filter',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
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
          controller.isRoomie.value
              ? Obx(
                  () => controller.stackFinished.value ||
                          controller.swipeItems.isEmpty
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: height * 0.3,
                            ),
                            Center(
                              child: SvgPicture.asset(
                                'assets/svg/icons/empty-box.svg',
                                width: width * 0.3,
                              ),
                            ),
                            MySubHeadingText(
                              text: controller.swipeItems== null
                                  ? 'Unknown Error'
                                  : (controller.stackFinished.value)
                                      ? 'No Profile available'
                                      : 'No more Profile available',
                              fontSize: width * 0.036,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ],
                        )
                      : Expanded(
                          child: SwipeCards(
                            matchEngine: controller.matchEngine,
                            itemBuilder: (BuildContext context, int index) {
                              final user = controller.swipeItems[index].content
                                  as OverallModel;
                              return ProfileCard(
                                user: user,
                                onLike: () async {
                                  profileCardController.showHeart.value = true;
                                  Future.delayed(
                                      Duration(milliseconds: 1000), () {});
                                  Future.delayed(Duration(milliseconds: 1000),
                                      () {
                                    profileCardController.showHeart.value =
                                        false;
                                    controller.matchEngine.currentItem?.like();
                                  });
                                  // await exploreRepository.addToLikedProfiles(likedUserId: user.userData.userId, context: context);
                                },
                                onNope: () async {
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
                                  viewedUserId: controller
                                      .swipeItems[i].content.userData.userId,
                                  context: context);
                              print(i);
                            },
                          ),
                        ),
                ) : Obx(
                  () => controller.stackFlatFinished.value ||
                          controller.swipeItemsFlat.isEmpty
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: height * 0.3,
                            ),
                            Center(
                              child: SvgPicture.asset(
                                'assets/svg/icons/empty-box.svg',
                                width: width * 0.3,
                              ),
                            ),
                            MySubHeadingText(
                              text: controller.stackFlatFinished.value ? 'No more Profile available' : 'No  Profile available',
                              fontSize: width * 0.036,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ],
                        )
                      : Expanded(
                          child: SwipeCards(
                            matchEngine: controller.matchEngineFlat,
                            itemBuilder: (BuildContext context, int index) {
                              FlatOverallModel user =
                                  controller.swipeItemsFlat[index].content;

                              return FlatCard(
                                user: user.overrallModel,
                                flatData: user.listYourFlat,
                                onLike: () async {
                                  log("--------------------liked -- ${user.listYourFlat.flatType}");
                                  profileCardController.showHeart.value = true;
                                  Future.delayed(
                                      Duration(milliseconds: 1000), () {});
                                  Future.delayed(Duration(milliseconds: 1000),
                                      () {
                                    profileCardController.showHeart.value =
                                        false;
                                    controller.matchEngineFlat.currentItem
                                        ?.like();
                                  });
                                  // await exploreRepository.addToLikedProfiles(likedUserId: user.userData.userId, context: context);
                                },
                                onNope: () async {
                                  controller.matchEngineFlat.currentItem
                                      ?.nope();
                                  // await exploreRepository.addToDislikedProfiles(dislikedUserId: user.userData.userId, context: context);
                                },
                              ); // Pass the user to ProfileCard
                            },
                            onStackFinished: () {
                              // controller.fetchUserData(context);
                              controller.stackFlatFinished.value = true;
                            },
                            upSwipeAllowed: false,
                            fillSpace: true,
                            itemChanged: (swipItem, i) {
                              // exploreRepository.addToViewedProfiles(
                              //     viewedUserId: controller
                              //         .swipeItemsFlat[i].content.userData.userId,
                              //     context: context);
                              // print(i);
                            },
                          ),
                        ),
                )
        ],
      ),
    );
  }
}
