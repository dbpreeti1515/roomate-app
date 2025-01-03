// import 'dart:developer';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:lottie/lottie.dart';
// import 'package:roomate/features/explore/controller/profile_card_controller.dart';
// import 'package:roomate/features/explore/repo/explore_repository.dart';
// import 'package:roomate/repository/userRepository.dart';
// import 'package:shimmer/shimmer.dart';
// import 'package:swipe_cards/swipe_cards.dart';
//
// import '../../../core/constant/app_images.dart';
// import '../../../core/constant/app_svg.dart';
// import '../../../core/utils/calculate_age.dart';
// import '../../../theme/theme_helper.dart';
// import '../controller/explore_controller.dart';
//
// import 'package:flutter/material.dart';
// import '../../../data/models/overrall_model.dart';
// import '../controller/flat_card_controller.dart';
//
// class FlatCard extends StatefulWidget {
//   final ListYourFlat flatData;
//   final OverallModel user;
//   final Function onLike;
//   final Function onNope;
//
//   const FlatCard({
//     required this.flatData,
//     required this.user,
//     required this.onLike,
//     required this.onNope,
//     super.key,
//   });
//
//   @override
//   State<FlatCard> createState() => _ProfileCardState();
// }
//
// class _ProfileCardState extends State<FlatCard>
//     with SingleTickerProviderStateMixin {
//   ExploreRepository exploreRepository = ExploreRepository();
//   late OverallModel user;
//   var userRepository = Get.put(UserRepository());
//   // FlatCardController controller = Get.put(FlatCardController());
//   ExploreController controller = Get.put(ExploreController());
//
//   // void initState() {
//   //   super.initState();
//   // }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//
//     // String roomiePref = user.roomiePreference.lookingFor.join(", ");
//     ProfileCardController profileController = Get.put(ProfileCardController());
//
//     // return Container(
//     //   width: width * 0.88,
//     //   height: height * 0.71,
//     //   padding: const EdgeInsets.all(10),
//     //   child: Stack(
//     //     children: [
//     //       // Background Image
//     //       ClipRRect(
//     //         borderRadius: BorderRadius.circular(width * 0.06),
//     //         child: Image.network(
//     //           user.userData.userImage,
//     //           fit: BoxFit.cover,
//     //           height: height * 0.65,
//     //           width: double.infinity,
//     //         ),
//     //       ),
//     //
//     //       // User Details
//     //       Positioned(
//     //         bottom: width * 0.26,
//     //         left: width * 0.03,
//     //         child: Column(
//     //           crossAxisAlignment: CrossAxisAlignment.start,
//     //           children: [
//     //             Text(
//     //               '${user.userData.name}, 23',
//     //               style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.white),
//     //             ),
//     //             SizedBox(height: 4),
//     //             Text(
//     //               'Lived in ${user.userData.address}',
//     //               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.white),
//     //             ),
//     //             SizedBox(height: 4),
//     //             Text(
//     //               'Looking for $roomiePref',
//     //               style: TextStyle(fontSize: 16, color: Colors.white),
//     //             ),
//     //           ],
//     //         ),
//     //       ),
//     //     ],
//     //   ),
//     // );
//
//     return Obx(() => controller.isLoadingFlat.value
//         ? Center(
//       child: Shimmer.fromColors(
//         baseColor: Colors.grey[300]!,
//         highlightColor: Colors.grey[100]!,
//         child: Container(
//           width: width * 0.88,
//           height: height * 0.65,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(width * 0.06),
//           ),
//         ),
//       ),
//     )
//         : Center(
//             child: Stack(children: [
//               Container(
//                 width: width * 0.88,
//                 height: height * 0.71,
//                 padding: EdgeInsets.all(10),
//                 child: Stack(
//                   children: [
//                     // Background Image
//                     Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(width * 0.06),
//                         gradient: LinearGradient(
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                           colors: [
//                             Colors.transparent,
//                             Colors.black.withOpacity(0.3),
//                           ],
//                         ),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.15),
//                             offset: Offset(2, 2),
//                             blurRadius: 20,
//                             spreadRadius: 6,
//                           ),
//                         ],
//                       ),
//                       child: Container(
//                         padding: EdgeInsets.all(width * 0.007),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(width * 0.06),
//                           color: Colors.white,
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(20),
//                           child: Image.network(
//                             widget.flatData.personalImages!.first,
//                             // ??
//                             // widget.user.userData.userImage, // Dynamically loaded user image
//                             fit: BoxFit.cover,
//                             height: height * 0.65,
//                             width: double.infinity,
//                           ),
//                         ),
//                       ),
//                     ),
//
//                     // Gradient Overlay
//                     Container(
//                       alignment: Alignment.center,
//                       margin: EdgeInsets.only(left: width * 0.0091),
//                       height: height * 0.654,
//                       width: width * 0.814,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(width * 0.06),
//                         gradient: LinearGradient(
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                           colors: [
//                             Colors.transparent,
//                             Colors.transparent,
//                             Colors.transparent,
//                             Colors.black.withOpacity(0.5),
//                             Colors.black.withOpacity(0.6),
//                           ],
//                         ),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.15),
//                             offset: Offset(2, 2),
//                             blurRadius: 20,
//                             spreadRadius: 6,
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     // User Details
//                     Positioned(
//                       bottom: width * 0.26,
//                       left: width * 0.03,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Name and Age
//                           Text(
//                             // '${widget.flatData.flatType}',
//                             '${widget.flatData.flatType}',
//                             style: theme.textTheme.headlineMedium?.copyWith(
//                               fontWeight: FontWeight.w500,
//                               color: Colors.white,
//                             ),
//                           ),
//                           SizedBox(height: 4),
//                           // Address
//                           Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Location : ${widget.user.tellUsAboutYourself.location}',
//                                 style: theme.textTheme.bodyMedium
//                                     ?.copyWith(
//                                   fontWeight: FontWeight.w400,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                               SizedBox(height: 4),
//                               // Lifestyle Fit (e.g., Cleanliness, Smoking)
//                               Text(
//                                 widget.user.hasFlat == null
//                                     ? 'Detail : Unavailable'
//                                     : widget.user.hasFlat!
//                                     ? " ${widget.flatData.rentPerPerson} / month"
//                                     : 'Also looking for a flat',
//                                 style: theme.textTheme.bodyMedium
//                                     ?.copyWith(
//                                   fontWeight: FontWeight.w500,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                               SizedBox(height: 4),
//                               // Lifestyle Fit (e.g., Cleanliness, Smoking)
//                               Text(
//                                 'Listed by - ${widget.user.tellUsAboutYourself.fullName}',
//                                 style: theme.textTheme.bodyMedium
//                                     ?.copyWith(
//                                   color: Colors.white,
//                                 ),
//                               ),
//                             ],
//                           )
//                         ],
//                       ),
//                     ),
//
//                     // Action Buttons (e.g., Like, Dislike)
//                     Positioned(
//                       left: width * 0.2,
//                       right: width * 0.2,
//                       bottom: width * 0.00,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           InkWell(
//                             onTap: () {
//                               widget.onNope();
//                             },
//                             child: CircleAvatar(
//                               radius: width * 0.08,
//                               backgroundColor: Colors.white,
//                               child: Icon(Icons.close,
//                                   color: Colors.red, size: 32),
//                             ),
//                           ),
//                           InkWell(
//                             onTap: () {
//                               widget.onLike();
//                             },
//                             child: CircleAvatar(
//                               radius: width * 0.08,
//                               backgroundColor: Colors.white,
//                               child: SvgPicture.asset(AppSvg.heart_shine),
//                             ),
//                           )
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Obx(
//                 () => profileController.showHeart.value
//                     ? Center(
//                         child: Lottie.asset('assets/lottie/heart_splash.json',
//                             repeat: false),
//                       )
//                     : const SizedBox(),
//               ),
//             ]),
//           ));
//   }
// }
//
// // import 'dart:developer';
// //
// // import 'package:flutter/cupertino.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_svg/svg.dart';
// // import 'package:get/get.dart';
// // import 'package:get/get_core/src/get_main.dart';
// // import 'package:lottie/lottie.dart';
// // import 'package:roomate/features/explore/controller/profile_card_controller.dart';
// // import 'package:roomate/features/explore/repo/explore_repository.dart';
// // import 'package:roomate/repository/userRepository.dart';
// // import 'package:swipe_cards/swipe_cards.dart';
// //
// // import '../../../core/constant/app_images.dart';
// // import '../../../core/constant/app_svg.dart';
// // import '../../../core/utils/calculate_age.dart';
// // import '../../../theme/theme_helper.dart';
// // import '../controller/explore_controller.dart';
// //
// // import 'package:flutter/material.dart';
// // import '../../../data/models/overrall_model.dart';
// // import '../controller/flat_card_controller.dart';
// //
// // class FlatCard extends StatefulWidget {
// //   final ListYourFlat flatData;
// //   final OverallModel user;
// //   final Function onLike;
// //   final Function onNope;
// //
// //   FlatCard({
// //     required this.flatData,
// //     required this.user,
// //     required this.onLike,
// //     required this.onNope,
// //     Key? key,
// //   }) : super(key: key);
// //
// //   @override
// //   State<FlatCard> createState() => _ProfileCardState();
// // }
// //
// // class _ProfileCardState extends State<FlatCard>
// //     with SingleTickerProviderStateMixin {
// //   ExploreRepository exploreRepository = ExploreRepository();
// //   late OverallModel user;
// //   var userRepository = Get.put(UserRepository());
// //   FlatCardController controller = Get.put(FlatCardController());
// //
// //   // void initState() {
// //   //   super.initState();
// //   // }
// //
// //
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final width = MediaQuery.of(context).size.width;
// //     final height = MediaQuery.of(context).size.height;
// //
// //
// //     // String roomiePref = user.roomiePreference.lookingFor.join(", ");
// //     ProfileCardController profileController = Get.put(ProfileCardController());
// //
// //     // return Container(
// //     //   width: width * 0.88,
// //     //   height: height * 0.71,
// //     //   padding: const EdgeInsets.all(10),
// //     //   child: Stack(
// //     //     children: [
// //     //       // Background Image
// //     //       ClipRRect(
// //     //         borderRadius: BorderRadius.circular(width * 0.06),
// //     //         child: Image.network(
// //     //           user.userData.userImage,
// //     //           fit: BoxFit.cover,
// //     //           height: height * 0.65,
// //     //           width: double.infinity,
// //     //         ),
// //     //       ),
// //     //
// //     //       // User Details
// //     //       Positioned(
// //     //         bottom: width * 0.26,
// //     //         left: width * 0.03,
// //     //         child: Column(
// //     //           crossAxisAlignment: CrossAxisAlignment.start,
// //     //           children: [
// //     //             Text(
// //     //               '${user.userData.name}, 23',
// //     //               style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.white),
// //     //             ),
// //     //             SizedBox(height: 4),
// //     //             Text(
// //     //               'Lived in ${user.userData.address}',
// //     //               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.white),
// //     //             ),
// //     //             SizedBox(height: 4),
// //     //             Text(
// //     //               'Looking for $roomiePref',
// //     //               style: TextStyle(fontSize: 16, color: Colors.white),
// //     //             ),
// //     //           ],
// //     //         ),
// //     //       ),
// //     //     ],
// //     //   ),
// //     // );
// //
// //     return Obx(() => controller.isLoadingFlatFlatFlatFlatFlat.value
// //         ? CircularProgressIndicator()
// //         : Center(
// //       child: Stack(children: [
// //         Container(
// //           width: width * 0.88,
// //           height: height * 0.71,
// //           padding: EdgeInsets.all(10),
// //           child: Stack(
// //             children: [
// //               // Background Image
// //               Container(
// //                 decoration: BoxDecoration(
// //                   borderRadius: BorderRadius.circular(width * 0.06),
// //                   gradient: LinearGradient(
// //                     begin: Alignment.topCenter,
// //                     end: Alignment.bottomCenter,
// //                     colors: [
// //                       Colors.transparent,
// //                       Colors.black.withOpacity(0.3),
// //                     ],
// //                   ),
// //                   boxShadow: [
// //                     BoxShadow(
// //                       color: Colors.black.withOpacity(0.15),
// //                       offset: Offset(2, 2),
// //                       blurRadius: 20,
// //                       spreadRadius: 6,
// //                     ),
// //                   ],
// //                 ),
// //                 child: Container(
// //                   padding: EdgeInsets.all(width * 0.007),
// //                   decoration: BoxDecoration(
// //                     borderRadius: BorderRadius.circular(width * 0.06),
// //                     color: Colors.white,
// //                   ),
// //                   child: ClipRRect(
// //                     borderRadius: BorderRadius.circular(20),
// //                     child: Image.network(
// //                       widget.flatData.personalImages!.first,
// //                       // ??
// //                       // widget.user.userData.userImage, // Dynamically loaded user image
// //                       fit: BoxFit.cover,
// //                       height: height * 0.65,
// //                       width: double.infinity,
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //
// //               // Gradient Overlay
// //               Container(
// //                 alignment: Alignment.center,
// //                 margin: EdgeInsets.only(left: width * 0.0091),
// //                 height: height * 0.654,
// //                 width: width * 0.814,
// //                 decoration: BoxDecoration(
// //                   borderRadius: BorderRadius.circular(width * 0.06),
// //                   gradient: LinearGradient(
// //                     begin: Alignment.topCenter,
// //                     end: Alignment.bottomCenter,
// //                     colors: [
// //                       Colors.transparent,
// //                       Colors.transparent,
// //                       Colors.transparent,
// //                       Colors.black.withOpacity(0.5),
// //                       Colors.black.withOpacity(0.6),
// //                     ],
// //                   ),
// //                   boxShadow: [
// //                     BoxShadow(
// //                       color: Colors.black.withOpacity(0.15),
// //                       offset: Offset(2, 2),
// //                       blurRadius: 20,
// //                       spreadRadius: 6,
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //
// //               // User Details
// //               Positioned(
// //                 bottom: width * 0.26,
// //                 left: width * 0.03,
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     // Name and Age
// //                     Text(
// //                       // '${widget.flatData.flatType}',
// //                       '${widget.flatData.flatType}',
// //                       style: theme.textTheme.headlineMedium?.copyWith(
// //                         fontWeight: FontWeight.w500,
// //                         color: Colors.white,
// //                       ),
// //                     ),
// //                     SizedBox(height: 4),
// //                     // Address
// //                     Obx(
// //                           () => controller.isLoadingFlatFlatFlatFlatFlat.value
// //                           ? Column(
// //                         children: [
// //                           Text(
// //                             'Location : ${widget.user.tellUsAboutYourself.location}',
// //                             style: theme.textTheme.bodyMedium
// //                                 ?.copyWith(
// //                               fontWeight: FontWeight.w400,
// //                               color: Colors.white,
// //                             ),
// //                           ),
// //                           SizedBox(height: 4),
// //                           // Lifestyle Fit (e.g., Cleanliness, Smoking)
// //                           Text(
// //                             widget.user.hasFlat == null
// //                                 ? 'Detail : Unavailable'
// //                                 : widget.user.hasFlat!
// //                                 ? " ${widget.flatData.rentPerPerson} / month"
// //                                 : 'Also looking for a flat',
// //                             style: theme.textTheme.bodyMedium
// //                                 ?.copyWith(
// //                               fontWeight: FontWeight.w500,
// //                               color: Colors.white,
// //                             ),
// //                           ),
// //                           SizedBox(height: 4),
// //                           // Lifestyle Fit (e.g., Cleanliness, Smoking)
// //                           Text(
// //                             'Listed by - ${widget.user.tellUsAboutYourself.fullName}',
// //                             style: theme.textTheme.bodyMedium
// //                                 ?.copyWith(
// //                               color: Colors.white,
// //                             ),
// //                           ),
// //                         ],
// //                       )
// //                           : SizedBox(),
// //                     )
// //                   ],
// //                 ),
// //               ),
// //
// //               // Action Buttons (e.g., Like, Dislike)
// //               Positioned(
// //                 left: width * 0.2,
// //                 right: width * 0.2,
// //                 bottom: width * 0.00,
// //                 child: Row(
// //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                   children: [
// //                     InkWell(
// //                       onTap: () {
// //                         widget.onNope();
// //                       },
// //                       child: CircleAvatar(
// //                         radius: width * 0.08,
// //                         backgroundColor: Colors.white,
// //                         child: Icon(Icons.close,
// //                             color: Colors.red, size: 32),
// //                       ),
// //                     ),
// //                     InkWell(
// //                       onTap: () {
// //                         widget.onLike();
// //                       },
// //                       child: CircleAvatar(
// //                         radius: width * 0.08,
// //                         backgroundColor: Colors.white,
// //                         child: SvgPicture.asset(AppSvg.heart_shine),
// //                       ),
// //                     )
// //                   ],
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //         Obx(
// //               () => profileController.showHeart.value
// //               ? Center(
// //             child: Lottie.asset('assets/lottie/heart_splash.json',
// //                 repeat: false),
// //           )
// //               : const SizedBox(),
// //         ),
// //       ]),
// //     ));
// //   }
// // }
//
//
