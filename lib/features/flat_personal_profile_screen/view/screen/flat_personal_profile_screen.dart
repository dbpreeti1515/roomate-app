import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/features/profile_multi_screen/profile_details/view/widget/my_choice_clip_profile_detail.dart';
import 'package:roomate/features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/my_choice_clip.dart';
import '../../../../core/constant/app_images.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../list_your_flat_screen/view/screen/list_your_flat_screen.dart';
import '../../controller/flat_personal_profile_controller.dart';
import '../widget/ammenities_section.dart';
import '../widget/bottom_action_bar_profile.dart';
import '../widget/flat_details.dart';
import '../widget/interests_second_person_clip.dart';
import '../widget/lifestyle_fp.dart';
import '../widget/personal_details_fp.dart';
import '../widget/profile_app_bar.dart';
import '../widget/profile_carousel.dart';
import '../widget/rent_and_flat_type.dart';
import '../widget/toggle_details.dart';

class FlatPersonalProfileScreen extends StatelessWidget {
  final FlatPersonalProfileController controller = Get.put(FlatPersonalProfileController());
  final TellMeAboutUrController tellMeAboutUrController = Get.put(TellMeAboutUrController());
  final ListYourFlatScreen listyourFlatScreen = ListYourFlatScreen();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: ProfileAppBar(),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
               ProfileCarousel(),
              SizedBox(height: 20),
              ToggleDetails(controller: controller),
              SizedBox(height: 20),
              Obx ( ()=> controller.showFlatDetails.value ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    FlatDetailsFP(controller: controller, screenWidth: screenWidth),
                    SizedBox(height: 20),
                    RentAndFlatType(screenWidth: screenWidth),
                    SizedBox(height: 20),
                    AmenitiesSection(listyourFlatScreen: listyourFlatScreen),
                  ],
                ) : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PersonalDetailsFP(controller: controller, screenWidth: screenWidth),
                  SizedBox(height: 20),

                  LifeStyleFP(),
                  SizedBox(height: 20),

                  Text(
                    "Interests :",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  Wrap(
                    spacing: 6, // Adjusted for more filters per row
                    runSpacing: 6, // Vertical space between rows
                    children: [
                      ...InterestsSecondPersonClip.buildServiceList(tellMeAboutUrController.services, context),
                    ],
                  )
                ],
              ),  )
            ],
          ),
        ),
      ),

    bottomNavigationBar: BottomActionBarProfile(screenWidth: screenWidth, screenHeight: screenHeight),

    );
  }
}
