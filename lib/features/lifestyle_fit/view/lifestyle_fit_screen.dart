import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/theme/theme_helper.dart';
import '../../../core/components/appbar/inner_app_bar.dart';
import '../../../core/routes/route_constant.dart';
import '../controller/lifestyle_fit_controller.dart';

class LifestyleFitScreen extends StatelessWidget {
  final LifestyleFitController controller = Get.put(LifestyleFitController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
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
              style: theme.textTheme.bodyLarge?.copyWith(color: Colors.black87),
              textAlign: TextAlign.center,
            ),


            SizedBox(height: height*0.02,),

            // Drinking Section
            buildRadioSection(
              title: 'Drinking :',
              options: ['Yes', 'Sometimes', 'No'],
              selectedValue: controller.drinking, // Pass RxString directly
              onChanged: controller.updateDrinking,
            ),

            spacerDivider(height),

            // Smoking Section
            buildRadioSection(
              title: 'Smoking :',
              options: ['Yes', 'Sometimes', 'No'],
              selectedValue: controller.smoking, // Pass RxString directly
              onChanged: controller.updateSmoking,
            ),

            spacerDivider(height),

            // Diet Section
            buildRadioSection(
              title: 'Diet :',
              options: ['Veg', 'Non-Veg', 'Both'],
              selectedValue: controller.diet, // Pass RxString directly
              onChanged: controller.updateDiet,
            ),

            spacerDivider(height),

            // Cleanliness Section
            buildRadioSection(
              title: 'Cleanliness :',
              options: ['Super Tidy', 'Clean', 'Slob'],
              selectedValue: controller.cleanliness, // Pass RxString directly
              onChanged: controller.updateCleanliness,
            ),

            spacerDivider(height),

            // Outgoingness Section
            buildRadioSection(
              title: 'Outgoingness :',
              options: ['Extrovert', 'Ambivert', 'Introvert'],
              selectedValue: controller.outgoingness, // Pass RxString directly
              onChanged: controller.updateOutgoingness,
            ),

            spacerDivider(height),

            // Relationship Status Section
            buildRadioSection(
              title: 'Relationship Status :',
              options: ['Single', 'Committed', 'Married'],
              selectedValue:
                  controller.relationshipStatus, // Pass RxString directly
              onChanged: controller.updateRelationshipStatus,
            ),

            spacerDivider(height),

            // Music Lover Section
            buildRadioSection(
              title: 'Music Lover :',
              options: [
                'Music Enthusiast',
                'Casual Listener',
                'Not Interested'
              ],
              selectedValue: controller.musicLover, // Pass RxString directly
              onChanged: controller.updateMusicLover,
            ),
            spacerDivider(height),

            // Music Lover Section
            buildRadioSection(
              title: 'Sleeping Schedule :',
              options: ['Night Owl', 'Morning Bird'],
              selectedValue:
                  controller.sleepingSchedule, // Pass RxString directly
              onChanged: controller.updatesleepingSchedule,
            ),
            spacerDivider(height),

            // Music Lover Section
            buildRadioSection(
              title: 'Spending Habits :',
              options: ['High', 'On a Budget'],
              selectedValue:
                  controller.spendingHabits, // Pass RxString directly
              onChanged: controller.updatespendingHabits,
            ),

            SizedBox(height: height*0.01,),

          ],
        ),
      ),
      bottomNavigationBar: InkWell(
        onTap: () {
          context.pushNamed(RouteConstants.what_are_you_looking_for_screen);
        },
        child: Container(
          color: Colors.white,
          height: height * 0.1,
          child: Container(
            margin: EdgeInsets.only(right: width * 0.05, bottom: width * 0.06),
            child: Align(
              alignment: Alignment.bottomRight,
              child: CircleAvatar(
                backgroundColor: theme.primaryColor,
                radius: width * 0.06,
                child: Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

// Helper method to build radio button sections
  Widget buildRadioSection({
    required String title,
    required List<String> options,
    required RxString selectedValue,
    required Function(String) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title
        Text(
          title,
          style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 8),

        // Wrapping row of radio buttons
        Wrap(
          spacing: 8.0, // Space between each radio button
          runSpacing: 4.0, // Space between lines if wrapped
          children: options.map((option) {
            return Obx(
                  () => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Radio<String>(
                    value: option,
                    groupValue: selectedValue.value,
                    onChanged: (value) {
                      onChanged(value!);
                    },
                  ),
                  Text(
                    option,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget spacerDivider(double height){
    return Column(
      children: [
        SizedBox(height: height*0.02,),
        Divider(color: Colors.grey.withOpacity(0.5),),
        SizedBox(height: height*0.02,),
      ],
    );
  }
}
