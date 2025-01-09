// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:roomate/data/models/flat_overall_model.dart';
// import 'package:roomate/data/models/overrall_model.dart';
// import 'package:roomate/features/flat_personal_profile_screen/view/widget/flat_details_2.dart';
// import 'package:roomate/features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';
//
// import '../../../../core/components/text/my_textfont.dart';
// import '../../../list_your_flat_screen/view/screen/list_your_flat_screen.dart';
// import '../../controller/flat_personal_profile_controller.dart';
// import '../widget/ammenities_section.dart';
// import '../widget/bottom_action_bar_flat_profile.dart';
// import '../widget/bottom_action_bar_profile.dart';
// import '../widget/flat_details.dart';
// import '../widget/interests_second_person_clip.dart';
// import '../widget/lifestyle_fp.dart';
// import '../widget/personal_details_fp.dart';
// import '../widget/profile_app_bar.dart';
// import '../widget/profile_carousel.dart';
// import '../widget/profile_carousel_2.dart';
// import '../widget/rent_and_flat_type.dart';
// import '../widget/toggle_details.dart';
//
// // Updated by Tushar
//
// class FlatDetailScreen extends StatefulWidget {
//   final FlatOverallModel flatOverallModel;
//
//   const FlatDetailScreen({super.key, required this.flatOverallModel});
//
//   @override
//   State<FlatDetailScreen> createState() =>
//       _FlatDetailScreenState();
// }
//
// class _FlatDetailScreenState extends State<FlatDetailScreen> {
//   late final FlatPersonalProfileController controller;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Find the controller or create if not found
//     controller = Get.put(FlatPersonalProfileController());
//
//     // Initialize the FlatDetails visibility state here
//     controller.initializeFlatDetails(
//         widget.flatOverallModel.listYourFlat.flatDescription ??
//             'description not available');
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final OverallModel likeProfileData = widget.flatOverallModel.overrallModel;
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;
//     UserData userData = likeProfileData.userData;
//
//     return Scaffold(
//       appBar: ProfileAppBar(),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               ProfileCarousel2( likeProfileData: widget.flatOverallModel),
//               const SizedBox(height: 20),
//               ToggleDetails(controller: controller),
//               const SizedBox(height: 20),
//
//               // Wrap the toggle-dependent UI in Obx
//               Obx(() {
//                 return controller.showFlatDetails.value
//                     ? FlatDetailsSection(
//                   controller: controller,
//                   likeProfileData: widget.flatOverallModel,
//                   screenWidth: screenWidth,
//                   listYourFlatScreen: ListYourFlatScreen(),
//                 )
//                     : PersonalDetailsSection(
//                   controller: controller,
//                   userData: userData,
//                   likeProfileData:likeProfileData,
//                   screenWidth: screenWidth,
//                   tellMeAboutUrController:
//                   Get.put(TellMeAboutUrController()),
//                 );
//               }),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: BottomActionBarFlatProfile(
//         screenWidth: screenWidth,
//         screenHeight: screenHeight,
//         dislikedUid: likeProfileData.userData.userId,
//         likedProfileData: widget.flatOverallModel,
//         userDocId: widget.flatOverallModel.listYourFlat.docId!,
//       ),
//     );
//   }
// }
//
// // Split FlatDetails into its own widget
// class FlatDetailsSection extends StatelessWidget {
//   final FlatPersonalProfileController controller;
//   final FlatOverallModel likeProfileData;
//   final double screenWidth;
//   final ListYourFlatScreen listYourFlatScreen;
//
//   const FlatDetailsSection({
//     super.key,
//     required this.controller,
//     required this.likeProfileData,
//     required this.screenWidth,
//     required this.listYourFlatScreen,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final hasFlat = likeProfileData.overrallModel.hasFlat ?? false;
//
//     print('----checking hasFlat---- $hasFlat');
//
//     return hasFlat
//         ? Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         FlatDetailsFP2(
//           controller: controller,
//           likedProfileData: likeProfileData,
//           screenWidth: screenWidth,
//         ),
//         const SizedBox(height: 20),
//         RentAndFlatType2(
//           screenWidth: screenWidth,
//           overallModel: likeProfileData,
//         ),
//         const SizedBox(height: 20),
//         AmenitiesSection2(
//           listyourFlatScreen: listYourFlatScreen,
//           overallModel: likeProfileData,
//         ),
//       ],
//     )
//         : Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         SizedBox(height: 20),
//         Center(
//           child: SvgPicture.asset(
//             'assets/svg/icons/empty-box.svg',
//             width: 100,
//             height: 100,
//           ),
//         ),
//         MySubHeadingText(
//           text: 'Flats not available',
//           fontSize: 16,
//           fontWeight: FontWeight.w600,
//           color: Colors.black,
//         ),
//       ],
//     );
//   }
// }
//
// // Split PersonalDetails into its own widget
// class PersonalDetailsSection extends StatelessWidget {
//   final FlatPersonalProfileController controller;
//   final UserData userData;
//   final OverallModel likeProfileData;
//   final double screenWidth;
//   final TellMeAboutUrController tellMeAboutUrController;
//
//   const PersonalDetailsSection({
//     super.key,
//     required this.controller,
//     required this.userData,
//     required this.likeProfileData,
//     required this.screenWidth,
//     required this.tellMeAboutUrController,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         PersonalDetailsFP(
//           controller: controller,
//           screenWidth: screenWidth,
//           name: userData.name ?? '',
//           description: likeProfileData.listYourFlat?.flatDescription ?? '',
//           likedProfileData: likeProfileData,
//         ),
//         const SizedBox(height: 20),
//         LifeStyleFP(overallData: likeProfileData),
//         const SizedBox(height: 20),
//         const Text(
//           "Interests :",
//           style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//         ),
//         const SizedBox(height: 10),
//         Wrap(
//           spacing: 6, // Adjusted for more filters per row
//           runSpacing: 6, // Vertical space between rows
//           children: [
//             ...InterestsSecondPersonClip.buildServiceList(
//                 likeProfileData, tellMeAboutUrController.services, context),
//           ],
//         ),
//       ],
//     );
//   }
// }
//
// // Commented By Tushar
// // class FlatDetailScreen extends StatefulWidget {
// //   final OverallModel likeProfileData ;
// //
// //   const FlatDetailScreen({super.key, required this.likeProfileData});
// //
// //   @override
// //   State<FlatDetailScreen> createState() => _FlatDetailScreenState();
// // }
// //
// // class _FlatDetailScreenState extends State<FlatDetailScreen> {
// //   final FlatPersonalProfileController controller = Get.put(FlatPersonalProfileController());
// //
// //   final TellMeAboutUrController tellMeAboutUrController = Get.put(TellMeAboutUrController());
// //
// //   final ListYourFlatScreen listyourFlatScreen = ListYourFlatScreen();
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final screenHeight = MediaQuery.of(context).size.height;
// //     final screenWidth = MediaQuery.of(context).size.width;
// //     UserData user_data = widget.likeProfileData.userData;
// //
// //     return Scaffold(
// //       appBar: ProfileAppBar(),
// //       body: Padding(
// //         padding: EdgeInsets.all(16.0),
// //         child: SingleChildScrollView(
// //           child: Column(
// //
// //             children: [
// //                ProfileCarousel(),
// //               const SizedBox(height: 20),
// //               ToggleDetails(controller: controller),
// //               const SizedBox(height: 20),
// //               Obx ( ()=> controller.showFlatDetails.value ? Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     FlatDetailsFP(controller: controller, likedProfileData : widget.likeProfileData, screenWidth: screenWidth),
// //                     const SizedBox(height: 20),
// //                     RentAndFlatType(screenWidth: screenWidth, overallModel: widget.likeProfileData,),
// //                     const SizedBox(height: 20),
// //                     AmenitiesSection2(listyourFlatScreen: listyourFlatScreen, overallModel : widget.likeProfileData),
// //                   ],
// //                 ) : Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //
// //                   PersonalDetailsFP(controller: controller, screenWidth: screenWidth,
// //                     name: user_data.name ?? '' , description: widget.likeProfileData.listYourFlat.flatDescription ?? '', likedProfileData: widget.likeProfileData,),
// //                   SizedBox(height: 20),
// //
// //                   LifeStyleFP(overallData : widget.likeProfileData ),
// //                   const SizedBox(height: 20),
// //
// //                   const Text(
// //                       "Interests :",
// //                       style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
// //                     ),
// //
// //                   const SizedBox(height: 10),
// //                   Wrap(
// //                     spacing: 6, // Adjusted for more filters per row
// //                     runSpacing: 6, // Vertical space between rows
// //                     children: [
// //                       ...InterestsSecondPersonClip.buildServiceList(widget.likeProfileData, tellMeAboutUrController.services, context),
// //                     ],
// //                   ),
// //
// //                 ],
// //               ),  )
// //             ],
// //
// //           ),
// //         ),
// //       ),
// //
// //     bottomNavigationBar: BottomActionBarProfile(screenWidth: screenWidth, screenHeight: screenHeight, dislikedUid: widget.likeProfileData.userData.userId, likedProfileData : widget.likeProfileData),
// //
// //     );
// //   }
// // }
