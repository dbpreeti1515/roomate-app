import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/constant/app_svg.dart';
import '../../../core/components/appbar/inner_app_bar.dart';
import '../../../core/routes/route_constant.dart';
import '../../../theme/theme_helper.dart';
import '../controller/what_are_you_looking_for_controller.dart';

class WhatAreYouLookingForScreen extends StatelessWidget {
  final WhatAreYouLookingForController controller =
      Get.put(WhatAreYouLookingForController());

  WhatAreYouLookingForScreen({super.key});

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
              title: 'What Are You Looking For?',
              isBack: true,
              centerTitle: true,
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.02),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: Text(
              'Choose whether you\'re looking for a flat / roommate / both',
              style: theme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ),

          // Flat, Roomie, Both Options
          SizedBox(height: height * 0.12),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                // crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  buildOptionCard(
                    icon: AppSvg.homie,
                    label: 'Flat',
                    context: context,
                    color: Color(0xFFE5F6E7),
                    isSelected: controller.selectedOption.value == 'Flat',
                    onTap: () {
                      controller.updateSelection('Flat');
                    },
                  ),
                  // Roomie Option
                  buildOptionCard(
                    icon: AppSvg.roomie,
                    label: 'Roomie',
                    context: context,
                    color: Color(0xFFE9F2F9),
                    isSelected: controller.selectedOption.value == 'Roomie',
                    onTap: () {
                      controller.updateSelection('Roomie');
                      showRoomieDialog(context);
                    },
                  ),
                ],
              ),

              SizedBox(height: height * 0.04),

              // ----Commented By Tushar----
              // Both Option
              buildOptionCard(
                icon: AppSvg.roomie_homie,
                label: 'Both',
                context: context,
                color: Color(0xFFF6E0D5),
                isSelected: controller.selectedOption.value == 'Both',
                onTap: () {
                  controller.updateSelection('Both');
                },
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Obx(() {
        bool isOptionSelected = controller.selectedOption.isNotEmpty;

        return InkWell(
          onTap: isOptionSelected
              ? () async {
                  try {
                    await controller.saveWhatAreYouLookingFor(context);
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(e.toString())),
                    );
                  }
                }
              : null, // Disable tap if no option is selected
          child: Container(
            color: Colors.white,
            height: height * 0.1,
            child: Container(
              margin:
                  EdgeInsets.only(right: width * 0.05, bottom: width * 0.06),
              child: Align(
                alignment: Alignment.bottomRight,
                child: CircleAvatar(
                  backgroundColor:
                      isOptionSelected ? theme.primaryColor : Colors.grey,
                  radius: width * 0.06,
                  child: controller.isSaved.value
                      ? const Padding(
                          padding: EdgeInsets.all(12.0),
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.arrow_forward_ios,
                          color: Colors.white),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  // Dialog for Roomie Card
  void showRoomieDialog(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            'Do you have a flat?',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            TextButton(
              onPressed: () {
                controller.updateHasFlat(true);
                Navigator.pop(context);
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              child: const Text(
                'Yes',

                style: TextStyle(color: Colors.white),
              ),
            ),
            TextButton(
              onPressed: () {
                controller.updateHasFlat(false);
                Navigator.pop(context);
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text(
                'No',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  // Helper method to build the option cards
  Widget buildOptionCard({
    required String icon,
    required String label,
    required Color color,
    required bool isSelected,
    required BuildContext context,
    required Function() onTap,
  }) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child: Obx(
        () => Container(
          width: width * 0.4,
          height: height * 0.16,
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          margin: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(15),
            border: controller.selectedOption == label
                ? Border.all(color: Colors.teal, width: 3)
                : null,
          ),
          child: Column(
            children: [
              SvgPicture.asset(
                icon,
              ),
              SizedBox(height: 10),
              Text(
                label,
                style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold, color: Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
