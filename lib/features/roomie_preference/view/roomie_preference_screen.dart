import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../core/components/appbar/inner_app_bar.dart';
import '../../../core/routes/route_constant.dart';
import '../../../theme/theme_helper.dart';
import '../controller/roomie_preference_controller.dart';

class RoomiePreferenceScreen extends StatelessWidget {
  final RoomiePreferenceController controller = Get.put(RoomiePreferenceController());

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
              title: 'Roomie Preferences',
              isBack: true,
              centerTitle: true,
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(width * 0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: width*0.05),
                    child: Text(
                      'Choose the qualities and habits you value in a roommate to help refine your search.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black87),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  SizedBox(height: height * 0.02),

                  // Looking For (Gender Preference)
                  buildCheckboxSection(
                    context: context,
                    title: 'Looking for :',
                    options: ['Male', 'Female', 'Non-Binary'],
                    selectedValues: controller.lookingFor,
                    onChanged: controller.updateLookingFor,
                  ),

                  Divider(color: Colors.grey.withOpacity(0.5)),
                  SizedBox(height: height * 0.02),

                  // Preferred Age Section
                  buildAgeRangeSection(context),

                  SizedBox(height: height * 0.02),

                  Divider(color: Colors.grey.withOpacity(0.5)),
                  SizedBox(height: height * 0.02),

                  // Drinking Section
                  buildRadioSection(
                    // context: context,
                    title: 'Drinking :',
                    options: ['Yes', 'Sometimes', 'No'],
                    selectedValue: controller.drinking,
                    onChanged: controller.updateDrinking,
                  ),

                  spacerDivider(height),

                  // Smoking Section
                  buildRadioSection(
                    // context: context,
                    title: 'Smoking :',
                    options: ['Yes', 'Sometimes', 'No'],
                    selectedValue: controller.smoking,
                    onChanged: controller.updateSmoking,
                  ),

                  spacerDivider(height),
                  // Diet Section
                  buildRadioSection(
                    // context: context,
                    title: 'Diet :',
                    options: ['Veg', 'Non-Veg', 'Both'],
                    selectedValue: controller.diet,
                    onChanged: controller.updateDiet,
                  ),

                  spacerDivider(height),

                  // Cleanliness Section
                  buildRadioSection(
                    title: 'Cleanliness :',
                    options: ['Super Tidy', 'Clean', 'Slob'],
                    selectedValue: controller.cleanliness,
                    onChanged: controller.updateCleanliness,
                  ),

                  spacerDivider(height),

                  // Outgoingness Section
                  buildRadioSection(
                    title: 'Outgoingness :',
                    options: ['Extrovert', 'Ambivert', 'Introvert'],
                    selectedValue: controller.outgoingness,
                    onChanged: controller.updateOutgoingness,
                  ),

                  spacerDivider(height),

                  // Relationship Status Section
                  buildRadioSection(
                    // context: context,
                    title: 'Relationship Status :',
                    options: ['Single', 'Committed', 'Married'],
                    selectedValue: controller.relationshipStatus,
                    onChanged: controller.updateRelationshipStatus,
                  ),

                  spacerDivider(height),

                  // Music Lover Section
                  buildRadioSection(
                    // context: context,
                    title: 'Music Lover :',
                    options: ['Music Enthusiast', 'Casual Listener', 'Not Interested'],
                    selectedValue: controller.musicLover,
                    onChanged: controller.updateMusicLover,
                  ),

                  spacerDivider(height),

                  // Sleeping Schedule Section
                  buildRadioSection(
                    // context: context,
                    title: 'Sleeping Schedule :',
                    options: ['Night Owl', 'Morning Bird'],
                    selectedValue: controller.sleepingSchedule,
                    onChanged: controller.updatesleepingSchedule,
                  ),

                  spacerDivider(height),

                  // Spending Habits Section
                  buildRadioSection(
                    // context: context,
                    title: 'Spending Habits :',
                    options: ['High', 'On a Budget'],
                    selectedValue: controller.spendingHabits,
                    onChanged: controller.updatespendingHabits,
                  ),
                  SizedBox(height: height * 0.02),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: InkWell(
        onTap: () {
          context.pushNamed(RouteConstants.custom_bottom_bar);
        },
        child: Container(
          color: Colors.white,
          height: height * 0.1,
          child: Container(
            margin: EdgeInsets.only(right: width * 0.05, bottom: width * 0.06),
            child: Align(
              alignment: Alignment.bottomRight,
              child: CircleAvatar(
                backgroundColor: Theme.of(context).primaryColor,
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

  // Helper method to build checkbox sections
  Widget buildCheckboxSection({
    required BuildContext context,
    required String title,
    required List<String> options,
    required RxList<String> selectedValues,
    required Function(String) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
        SizedBox(height: 8),
        // Constrain the Row or List to avoid infinite width
        SizedBox(
          width: double.infinity,
          child: Wrap(
            alignment: WrapAlignment.start,
            children: options.map((option) {
              return Obx(() => SizedBox(
                width: MediaQuery.of(context).size.width * 0.3,
                child: CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  controlAffinity: ListTileControlAffinity.leading, // Align the checkbox next to the text
                  title: Text(option, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),),
                  value: selectedValues.contains(option),
                  checkColor: Colors.white,
                  onChanged: (bool? value) {
                    if (value == true) {
                      onChanged(option);
                    } else {
                      selectedValues.remove(option);
                    }
                  },
                ),
              ));
            }).toList(),
          ),
        ),
      ],
    );
  }

// Helper method to build the age range section
  Widget buildAgeRangeSection(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Preferred age :',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 8),
        Row(
          children: [
            // TextFormField for minimum age
            Container(
              width: width*0.11, // Set a fixed width to make it small
              height: height*0.0451, // Set a fixed width to make it small
              child: TextFormField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: '20',
                  hintStyle: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.grey,
                    fontWeight: FontWeight.w500
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(width: 8),

            // 'Years' text
            Text('Years', style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500
            )
            ),

            SizedBox(width: 8),

            // 'to' text
            Text('to', style: Theme.of(context).textTheme.bodyMedium),

            SizedBox(width: 8),

            // TextFormField for maximum age
            Container(
              width: width*0.11, // Set a fixed width to make it small
              height: height*0.0451, // Set a fixed width to make it small
              child: TextFormField(
                keyboardType: TextInputType.number,
                decoration:  InputDecoration(
                  hintText: '45',
                  hintStyle: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.grey,
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(width: 8),

            // 'Years' text after the second TextFormField
            Text('Years', style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500
            )),
          ],
        ),
      ],
    );
  }
}