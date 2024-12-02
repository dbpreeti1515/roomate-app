import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';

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
   var likeProfileData ;
  FlatPersonalProfileScreen({required this.likeProfileData});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    var user_data = likeProfileData["user_data"];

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
                    AmenitiesSection2(listyourFlatScreen: listyourFlatScreen),
                  ],
                ) : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PersonalDetailsFP(controller: controller, screenWidth: screenWidth, name: user_data['name'] ?? '' , description: user_data['description'] ?? '',),
                  SizedBox(height: 20),

                  LifeStyleFP(lifeFitData : likeProfileData['lifestyle_fit']),
                  const SizedBox(height: 20),

                    const Text(
                      "Interests :",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),

                  const SizedBox(height: 10),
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
