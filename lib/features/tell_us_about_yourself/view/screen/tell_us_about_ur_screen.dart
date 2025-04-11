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

import '../../../../theme/theme_helper.dart';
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
    controller.isProfileComplete();
    controller.isInitialized.value = true;
    // Execute initialization code after the first frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {});

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(
      () => Stack(children: [
        Scaffold(
          appBar: AppBarTellUsWidget(height: height),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: width * 0.034),
            child: Form(
              key: controller.formKey,
              child: controller.isInitialized.value ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfileCompletionTextTellUsWidget(),
                  controller.isAppleRegistered.value ? SizedBox() :FullNameFieldTellUsWidget(),
                  DobTellUsWidget(width: width),
                  GenderSelectionTellUsWidget(controller: controller),
                  BioFieldTellUsWidget(width: width),
                  LocationsFieldTellUsWidget(),
                  UploadPersonalImagesTellUsWidget(controller: controller),
                  InterestsSelectionTellUsWidget(controller: controller),
                ],
              ) : Center(child: CircularProgressIndicator(),)
            ),
          ),
          bottomNavigationBar: Obx(() {
            return controller.isInitialized.value
                ? BottomNavTellUsWidget()
                : SizedBox();
          }),
        ),
    controller.isSaved.value ? Container(
    width: width,
    height: height,
    color: Colors.black.withOpacity(0.5),
    child: Center(
    child: CircularProgressIndicator(
    color: theme.primaryColor,
    // strokeWidth: width * 0.0025,
    ),
    ),
    )
        : const SizedBox(),
      ]),
    );
  }
}

// class TellMeAboutUrScreen extends StatefulWidget {
//   const TellMeAboutUrScreen({super.key});

//   @override
//   State<TellMeAboutUrScreen> createState() => _TellMeAboutUrScreenState();
// }

// class _TellMeAboutUrScreenState extends State<TellMeAboutUrScreen> {
//   final TellMeAboutUrController controller = Get.put(TellMeAboutUrController());

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;

//     return Obx(
//       () => Stack(children: [
//         Scaffold(
//           appBar: AppBarTellUsWidget(height: height),
//           body: SingleChildScrollView(
//             padding: EdgeInsets.symmetric(horizontal: width * 0.034),
//             child: Form(
//               key: controller.formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   ProfileCompletionTextTellUsWidget(),
//                   FullNameFieldTellUsWidget(),
//                   DobTellUsWidget(width: width),
//                   GenderSelectionTellUsWidget(controller: controller),
//                   BioFieldTellUsWidget(width: width),
//                   LocationsFieldTellUsWidget(),
//                   UploadPersonalImagesTellUsWidget(controller: controller),
//                   InterestsSelectionTellUsWidget(controller: controller),
//                 ],
//               ),
//             ),
//           ),
//           bottomNavigationBar: controller.isInitialized.value
//               ? buttomButton(width, height)
//               : SizedBox(),
//         ),
//         if (controller.isSaved.value)
//           Container(
//             color: Colors.black.withOpacity(0.5),
//           ),
//       ]),
//     );
//   }

//   Widget buttomButton(double width, double height) {
//     return InkWell(
//       onTap: () {
//         // log('${controller.isProfileComplete()}------- ');
//         // log('${controller.saveUserDataToFirebase(context).toString()}');
//         controller.isProfileComplete()
//             ? controller.saveUserDataToFirebase(context)
//             : MySnackBar.showError(
//                 message: "Please Fill all the details", context: context);
//         // context.pushNamed(RouteConstants.upload_your_profile_picture_screen);
//         // context.pushNamed(RouteConstants.list_your_flat_screen);
//         // context.pushNamed(RouteConstants.room_preference_screen );

//         // context.pushNamed(RouteConstants.custom_bottom_bar);
//         print("###################${FirebaseAuth.instance.currentUser!.uid} ");
//       },
//       child: Container(
//         color: Colors.white,
//         height: height * 0.1,
//         child: Container(
//           margin: EdgeInsets.only(right: width * 0.05, bottom: width * 0.06),
//           child: Align(
//             alignment: Alignment.bottomRight,
//             child: Obx(
//               () => CircleAvatar(
//                 backgroundColor:
//                 // controller.isProfileComplete()
//                 //     ? theme.primaryColor
//               //      :
//               Colors.black87,
//                 radius: width * 0.06,
//                 child: controller.isSaved.value
//                     ? const Padding(
//                         padding: EdgeInsets.all(12.0),
//                         child: CircularProgressIndicator(
//                           color: Colors.white,
//                           strokeWidth: 2,
//                         ),
//                       )
//                     : const Icon(
//                         Icons.arrow_forward_ios,
//                         color: Colors.white,
//                       ),
//               ),
//             ),
//           ),
//         ),
//       ),

//       // child: Container(
//       //   color: Colors.white,
//       //   height: height * 0.08,
//       //   child: Container(
//       //     margin: EdgeInsets.only(right: width * 0.05, bottom: width * 0.02),
//       //     child: Align(
//       //       alignment: Alignment.bottomRight,
//       //       child:  CircleAvatar(
//       //         backgroundColor: Colors.black87.withOpacity(0.6),
//       //         radius: width * 0.06,
//       //         child: controller.isSaved.value ?  const Padding(
//       //           padding: EdgeInsets.all(12.0),
//       //           child: CircularProgressIndicator(color : Colors.white,strokeWidth: 2,),
//       //         ): const Icon(Icons.arrow_forward_ios, color: Colors.white) ,
//       //       ),
//       //     ),
//       //   ),
//       // ),
//     );
//   }
// }
