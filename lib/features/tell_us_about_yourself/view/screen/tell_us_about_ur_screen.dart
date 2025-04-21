import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/appbar_tell_us_widget.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/bio_field_tell_us_screen.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/bottom_nav_tell_us_widget.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/dob_tell_us_widget.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/full_name_field_tell_us_widget.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/gender_section_tell_us_widget.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/interests_selection_tell_us_widget.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/locations_field_tell_us_Widget.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/profile_completion_text_tell_us_widget.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/upload_personal_images_tell_us_widget.dart';
import '../../controller/tell_us_about_ur_controller.dart';

class TellMeAboutUrScreen extends StatefulWidget {
  const TellMeAboutUrScreen({super.key});

  @override
  State<TellMeAboutUrScreen> createState() => _TellMeAboutUrScreenState();
}

class _TellMeAboutUrScreenState extends State<TellMeAboutUrScreen> {
  final TellMeAboutUrController controller = Get.put(TellMeAboutUrController());

  @override
  void initState() {
    // Execute initialization code after the first frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.isProfileComplete();
      controller.isInitialized.value = true;
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(
      () => Stack(
        children: [
        GestureDetector(
          onTap: () =>  FocusScope.of(context).requestFocus(FocusNode()),
          child: Scaffold(
            appBar: AppBarTellUsWidget(height: height),
            body: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: width * 0.034),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProfileCompletionTextTellUsWidget(),
                    FullNameFieldTellUsWidget(),
                    DobTellUsWidget(width: width),
                    GenderSelectionTellUsWidget(controller: controller),
                    BioFieldTellUsWidget(width: width),
                    LocationsFieldTellUsWidget(),
                    UploadPersonalImagesTellUsWidget(controller: controller),
                    InterestsSelectionTellUsWidget(controller: controller),
                  ],
                ),
              ),
            ),
            bottomNavigationBar: controller.isInitialized.value
                ? BottomNavTellUsWidget(width: width, height: height)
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
