import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/features/lifestyle_fit/view/widget/radio_section_lifestyle_widget.dart';
import 'package:roomate/features/lifestyle_fit/view/widget/spacer_widet.dart';
import 'package:roomate/theme/theme_helper.dart';
import '../../../../core/common/controller/current_user_controller.dart';
import '../../../../core/components/appbar/inner_app_bar.dart';
import '../controller/lifestyle_fit_update_controller.dart';

class LifestyleFitUpdate extends StatefulWidget {
  const LifestyleFitUpdate({super.key});

  @override
  State<LifestyleFitUpdate> createState() => _LifestyleFitUpdateState();
}

class _LifestyleFitUpdateState extends State<LifestyleFitUpdate> {
  final LifestyleFitUpdateController controller =
      Get.put(LifestyleFitUpdateController());
  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());

  @override
  void initState() {
    super.initState();
    // Delay the execution until after the build is complete
    try {
      var lifestyleFit =
          currentUserController.currentUserData.value?.lifestyleFit;

      if (lifestyleFit != null) {
        controller.drinking.value = lifestyleFit.drinking;
        controller.smoking.value = lifestyleFit.smoking;
        controller.diet.value = lifestyleFit.diet;
        controller.cleanliness.value = lifestyleFit.cleanliness;
        controller.outgoingness.value = lifestyleFit.outgoingness;
        controller.relationshipStatus.value = lifestyleFit.relationshipStatus;
        controller.musicLover.value = lifestyleFit.musicLover;
        controller.sleepingSchedule.value = lifestyleFit.sleepingSchedule;
        controller.spendingHabits.value = lifestyleFit.spendingHabits;
      } else {
        print("tellUsList is not initialized or is null");
      }
    } catch (e) {
    } finally {
      controller.isInitialised.value = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(
      () => Stack(children: [
        Scaffold(
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(height * 0.095),
            child: Column(
              children: [
                InnerAppBar(
                  arrowColor: Colors.black,
                  title: 'Lifestyle Fit',
                  isBack: true,
                  centerTitle: true,
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Let others know more about your lifestyle preferences.',
                  style:
                      theme.textTheme.bodyLarge?.copyWith(color: Colors.black87),
                  textAlign: TextAlign.center,
                ),
      
                SizedBox(
                  height: height * 0.02,
                ),
      
                // Drinking Section
                BuildRadioSectionWidget(
                  title: 'Drinking :',
                  options: ['Yes', 'Sometimes', 'No'],
                  selectedValue: controller.drinking, // Pass RxString directly
                  onChanged: controller.updateDrinking,
                ),
      
                SpacerDividerWidget(height),
      
                // Smoking Section
                BuildRadioSectionWidget(
                  title: 'Smoking :',
                  options: ['Yes', 'Sometimes', 'No'],
                  selectedValue: controller.smoking, // Pass RxString directly
                  onChanged: controller.updateSmoking,
                ),
      
                SpacerDividerWidget(height),
      
                // Diet Section
                BuildRadioSectionWidget(
                  title: 'Diet :',
                  options: ['Veg', 'Non-Veg', 'Both'],
                  selectedValue: controller.diet, // Pass RxString directly
                  onChanged: controller.updateDiet,
                ),
      
                SpacerDividerWidget(height),
      
                // Cleanliness Section
                BuildRadioSectionWidget(
                  title: 'Cleanliness :',
                  options: ['Super Tidy', 'Clean', 'Slob'],
                  selectedValue: controller.cleanliness, // Pass RxString directly
                  onChanged: controller.updateCleanliness,
                ),
      
                SpacerDividerWidget(height),
      
                // Outgoingness Section
                BuildRadioSectionWidget(
                  title: 'Outgoingness :',
                  options: ['Extrovert', 'Ambivert', 'Introvert'],
                  selectedValue:
                      controller.outgoingness, // Pass RxString directly
                  onChanged: controller.updateOutgoingness,
                ),
      
                SpacerDividerWidget(height),
      
                // Relationship Status Section
                BuildRadioSectionWidget(
                  title: 'Relationship Status :',
                  options: ['Single', 'Committed', 'Married'],
                  selectedValue:
                      controller.relationshipStatus, // Pass RxString directly
                  onChanged: controller.updateRelationshipStatus,
                ),
      
                SpacerDividerWidget(height),
      
                // Music Lover Section
                BuildRadioSectionWidget(
                  title: 'Music Lover :',
                  options: [
                    'Music Enthusiast',
                    'Casual Listener',
                    'Not Interested'
                  ],
                  selectedValue: controller.musicLover, // Pass RxString directly
                  onChanged: controller.updateMusicLover,
                ),
                SpacerDividerWidget(height),
      
                // Music Lover Section
                BuildRadioSectionWidget(
                  title: 'Sleeping Schedule :',
                  options: ['Night Owl', 'Morning Bird'],
                  selectedValue:
                      controller.sleepingSchedule, // Pass RxString directly
                  onChanged: controller.updatesleepingSchedule,
                ),
                SpacerDividerWidget(height),
      
                // Music Lover Section
                BuildRadioSectionWidget(
                  title: 'Spending Habits :',
                  options: ['High', 'On a Budget'],
                  selectedValue:
                      controller.spendingHabits, // Pass RxString directly
                  onChanged: controller.updatespendingHabits,
                ),
      
                SizedBox(
                  height: height * 0.01,
                ),
              ],
            ),
          ),
          // bottomNavigationBar: InkWell(
          //   onTap: () async {
          //     await controller.saveLifestyleData(context);
          //     context.pushNamed(RouteConstants.what_are_you_looking_for_screen);
          //   },
          //   child: Container(
          //     color: Colors.white,
          //     height: height * 0.1,
          //     child: Container(
          //       margin: EdgeInsets.only(right: width * 0.05, bottom: width * 0.06),
          //       child: Align(
          //         alignment: Alignment.bottomRight,
          //         child: CircleAvatar(
          //           backgroundColor: theme.primaryColor,
          //           radius: width * 0.06,
          //           child: Icon(
          //             Icons.arrow_forward_ios,
          //             color: Colors.white,
          //           ),
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
      
          // bottomNavigationBar: LifestyleFitBottomNav(),
          bottomNavigationBar: Obx(
            () => controller.isInitialised.value
                ? Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0), // Adjusts horizontal margin
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme
                            .primaryColor, // Replace with your preferred button color
                        padding: EdgeInsets.symmetric(
                            vertical: width * 0.07), // Adjusts vertical padding
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(8), // Rounded corners
                        ),
                      ),
                      onPressed: () async {
                        bool isFormComplete = controller.isFormComplete;
                        isFormComplete
                            ? await controller.saveLifestyleData(context)
                            : null;
                      },
                      child: controller.isSaved.value
                          ? CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 3,
                            )
                          : Text(
                              'Save Changes',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight
                                    .w400, // Optional, if you want bold text
                              ),
                            ),
                    ),
                  )
                : SizedBox(),
          ),
        ),
         if (controller.isSaved.value)
          Container(
            color: Colors.black.withOpacity(0.5),
          ),
      ]),
    );
  }
}
