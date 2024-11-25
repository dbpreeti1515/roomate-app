import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/features/explore/widget/filter_explore_widget.dart';
import 'package:roomate/features/explore/widget/profile_card.dart';
import 'package:swipe_cards/swipe_cards.dart';
import '../../../../data/models/overrall_model.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/explore_controller.dart';
import '../../widget/custom_bottom_bar.dart';

class ExploreScreen extends StatelessWidget {
  final ExploreController controller = Get.put(ExploreController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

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
              child: Text(
                textAlign: TextAlign.start,
                "Hi, ${controller.firstName.value}",
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.05, vertical: height * 0.02),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                    text: "Let's find your ideal ",
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
                    children: [
                      TextSpan(
                        text: "Roomie",
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.primaryColor,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.041),
                  child: InkWell(
                    onTap: () {
                      FilterExploreScreen().showFilterExploreScreen(context);
                      ;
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

          Expanded(
              child: SwipeCards(
                matchEngine: controller.matchEngine,
                itemBuilder: (BuildContext context, int index) {
                  final user = controller.swipeItems[index].content as OverallModel;
                  return ProfileCard(user: user,
                    onLike: () {
                      controller.matchEngine.currentItem?.like();
                    },
                    onNope: () {
                      controller.matchEngine.currentItem?.nope();
                    },
                  ); // Pass the user to ProfileCard
                },
                onStackFinished: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Stack Finished")),
                  );
                },
                upSwipeAllowed: true,
                fillSpace: true,
              ),
            )

        ],
      ),
    );
  }
}

