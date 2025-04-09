import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/features/roomie_preference/view/widget/age_range_pref_widget.dart';
import 'package:roomate/features/roomie_preference/view/widget/checkbox_roomie_pref_widget.dart';
import 'package:roomate/features/roomie_preference/view/widget/radio_section_pref_widget.dart';
import '../../../../../core/common/controller/current_user_controller.dart';
import '../../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../../core/routes/route_constant.dart';
import '../../../../../core/snackBar/mySncakBar.dart';
import '../../../../../theme/theme_helper.dart';
import '../../controller/roomie_preference_update_controller.dart';

class RoomiePreferencesUpdate extends StatefulWidget {

  @override
  State<RoomiePreferencesUpdate> createState() => _RoomiePreferencesUpdateState();

}

class _RoomiePreferencesUpdateState extends State<RoomiePreferencesUpdate> {
  final RoomiePreferenceUpdateController controller = Get.put(RoomiePreferenceUpdateController());
  final CurrentUserController currentUserController = Get.put(CurrentUserController());
  final FocusNode minAgeFocusNode = FocusNode();
  final FocusNode maxAgeFocusNode = FocusNode();
  @override
  void initState() {
    super.initState();
    // Delay the execution until after the build is complete
    try {

      var roomiePrefList = currentUserController.currentUserData.value?.roomiePreference;

      if (roomiePrefList != null) {
        controller.lookingFor.value = roomiePrefList.lookingFor ;
        controller.minAgeValue.text = roomiePrefList.minPreferredValue ?? '';
        controller.maxAgeValue.text = roomiePrefList.maxPreferredValue ?? '';
        controller.drinking.value = roomiePrefList.drinking ?? '';
        controller.smoking.value = roomiePrefList.smoking ?? '';
        controller.diet.value = roomiePrefList.diet ?? '';
        controller.cleanliness.value = roomiePrefList.cleanliness ?? '';
        controller.outgoingness.value = roomiePrefList.outgoingness ?? '';
        controller.relationshipStatus.value = roomiePrefList.relationshipStatus ?? '';
        controller.musicLover.value = roomiePrefList.musicLover ?? '';
        controller.sleepingSchedule.value = roomiePrefList.sleepingSchedule ?? '';
        controller.spendingHabits.value = roomiePrefList.spendingHabits ?? '';


        print("-----------------${controller.minAgeValue.text} ${roomiePrefList.minPreferredValue}");
      } else {
        print("tellUsList is not initialized or is null");
      }
    }catch(e){

    }
    finally{
      controller.isInitialised.value = true;
    }


  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus(); // Dismiss the keyboard
      },
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(height * 0.09),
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
                    buildAgeRangeSection(context, controller),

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
        // bottomNavigationBar: Container(
        //   color: Colors.white,
        //   height: height * 0.1,
        //   child: Container(
        //     margin: EdgeInsets.only(right: width * 0.05, bottom: width * 0.06),
        //     child: Align(
        //       alignment: Alignment.bottomRight,
        //       child: InkWell(
        //         onTap: (){
        //           controller.savePreferences(context);
        //         },
        //         child: Obx(
        //               ()=> CircleAvatar(
        //             backgroundColor: controller.validateForm() && controller.validatePreferredAge() ? Theme.of(context).primaryColor : Colors.black45,
        //             radius: width * 0.06,
        //             child: controller.isSaved.value ?  const Padding(
        //               padding: EdgeInsets.all(12.0),
        //               child: CircularProgressIndicator(color : Colors.white,strokeWidth: 2,),
        //             ): const Icon(Icons.arrow_forward_ios, color: Colors.white) ,
        //           ),
        //         ),
        //       ),
        //     ),
        //   ),
        // ),
        bottomNavigationBar: Obx(
              ()=>controller.isInitialised.value ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0), // Adjusts horizontal margin
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primaryColor, // Replace with your preferred button color
                    padding: EdgeInsets.symmetric(vertical: width*0.07), // Adjusts vertical padding
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8), // Rounded corners
                    ),
                  ),
                  onPressed: () {
                    // print('--------- ------- ${controller.validateForm()}');
                    controller.validateForm()  ?
                    controller.savePreferences(context)
                        : MySnackBar.showError(message: "Please Fill all the details", context: context);

                  },
                  child: controller.isSaved.value ?

                  CircularProgressIndicator(color: Colors.white,strokeWidth: 3,)
                      :  const Text(
                    'Save Changes',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w400, // Optional, if you want bold text
                    ),

                  ),
                ),
              ) : const SizedBox(),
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
          style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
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

  Widget buildAgeRangeSection(BuildContext context, RoomiePreferenceUpdateController controller) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;


    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Preferred Age:',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 8),
        Row(
          children: [
            // Minimum age input
            Container(
              width: width * 0.12,
              height: height * 0.0451,
              child: TextFormField(
                focusNode: minAgeFocusNode,
                keyboardType: TextInputType.number,
                maxLength: 2,
                controller: controller.minAgeValue,
                decoration: InputDecoration(
                  counterText: '', // Remove length counter
                  hintText: '18',
                  hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  final parsedValue = int.tryParse(value) ?? 0;
                  if (value.length == 2) {
                    if (parsedValue < 13) {
                      MySnackBar.showError(
                          message: "Minimum age must be at least 13.",
                          context: context);
                      return;
                    }
                    controller.updateMinValue(value);
                    FocusScope.of(context).requestFocus(maxAgeFocusNode);
                  }
                },
              ),
            ),
            SizedBox(width: 8),

            Text('Years', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500)),

            SizedBox(width: 8),
            Text('to', style: Theme.of(context).textTheme.bodyMedium),
            SizedBox(width: 8),

            // Maximum age input
            Container(
              width: width * 0.12,
              height: height * 0.0451,
              child: TextFormField(
                controller:controller.maxAgeValue ,
                focusNode: maxAgeFocusNode,
                keyboardType: TextInputType.number,
                maxLength: 2,
                decoration: InputDecoration(
                  counterText: '',
                  hintText: '27',
                  hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.grey),
                  contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  final parsedValue = int.tryParse(value) ?? 0;
                  if (value.length == 2) {
                    controller.updateMaxValue(value);

                    if (parsedValue > 99) {
                      MySnackBar.showError(
                          message: "Maximum age must be 99 or less.",
                          context: context);
                      return;
                    }
                    if (parsedValue < (int.tryParse(controller.minAgeValue.text) ?? 13)) {
                      MySnackBar.showError(
                          message: "Maximum age must be greater than or equal to minimum age.",
                          context: context);
                      return;
                    }

                  }
                },
              ),
            ),

            SizedBox(width: 8),

            Text('Years', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500)),
          ],
        ),
      ],
    );
  }
}