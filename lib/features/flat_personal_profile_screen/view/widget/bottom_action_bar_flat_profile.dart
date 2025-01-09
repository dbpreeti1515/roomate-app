// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:roomate/core/common/controller/current_user_controller.dart';
// import 'package:roomate/data/models/flat_overall_model.dart';
// import 'package:roomate/features/explore/controller/explore_controller.dart';
// import 'package:roomate/features/explore/repo/explore_repository.dart';
// import 'package:roomate/features/flat_personal_profile_screen/controller/flat_entire_profile_controller.dart';
// import 'package:roomate/features/flat_personal_profile_screen/controller/flat_personal_profile_controller.dart';
//
// import '../../../../core/constant/app_svg.dart';
// import '../../../../core/snackBar/mySncakBar.dart';
// import '../../../../data/models/overrall_model.dart';
// import '../../../explore/repo/explore_flat_repository.dart';
//
// class BottomActionBarFlatProfile extends StatelessWidget {
//   final double screenWidth;
//   final double screenHeight;
//   final String dislikedUid;
//   final String userDocId;
//   final CurrentUserController currentUserController = Get.put(CurrentUserController());
//   final FlatEntireProfileController controller = Get.put(FlatEntireProfileController());
//   final ExploreController exploreController = Get.put(ExploreController());
//   final ExploreFlatRepository exploreRepo = Get.put(ExploreFlatRepository());
//   final FlatOverallModel likedProfileData ;
//   BottomActionBarFlatProfile({required this.screenWidth, required this.screenHeight , required this.dislikedUid,required this.userDocId, required this.likedProfileData});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: screenHeight * 0.01),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           InkWell(
//             onTap: (){
//               currentUserController.currentUserData;
//               var user = currentUserController.currentUserData.value ;
//               List<FlatModel>?  likedProfileList = user?.likedFlat;
//               if( likedProfileList != null ){
//
//                 likedProfileList.removeWhere((profile) => profile.docId == userDocId);
//                 controller.updateLikedProfile(context : context, likedProfileList: likedProfileList,dislikedUid: dislikedUid, docId : userDocId );
//
//               }
//             },
//             child: Obx(
//                   ()=> Material(
//                 elevation: 6,
//                 shape: CircleBorder(),
//                 shadowColor: Colors.grey.withOpacity(0.5),
//                 child:controller.isSaved.value ? const Padding(
//                   padding: EdgeInsets.all(8.0),
//                   child: CircularProgressIndicator(strokeWidth: 3,),
//                 ) :  CircleAvatar(
//                   radius: screenWidth * 0.08,
//                   backgroundColor: Colors.white,
//                   child: const Icon(Icons.close, color: Colors.red, size: 40),
//                 ),
//               ),
//             ),
//           ),
//
//           SizedBox(width: screenWidth * 0.1),
//
//           InkWell(
//             onTap: () async {
//
//               try{
//
//                 controller.isLikedSaved.value = true;
//                 await exploreRepo.addToLikedProfiles(likedUserId: likedProfileData.overrallModel.userData.userId, context: context, docId: userDocId) ;
//
//                 /** We have to start from below issue form 2nd Jan */
//
//                 await exploreRepo.addToMatchListProfiles(likedUserId: likedProfileData.overrallModel.userData.userId, context: context, docId: userDocId);
//
//
//                 currentUserController.currentUserData;
//                 var user = currentUserController.currentUserData.value ;
//                 List<FlatModel>?  likedProfileList = user?.likedByFlat;
//                 List<FlatModel>?  otherUserData = likedProfileData.overrallModel.likedByFlat ?? [];
//
//                 if( likedProfileList != null ){
//                   likedProfileList.removeWhere((profile) => profile.docId == userDocId);
//                 }
//                 if( otherUserData != null ){
//                   otherUserData.removeWhere((profile) => profile.uid == currentUserController.currentUserData.value!.userData.userId);
//                 }
//                 controller.updateLikedByCurrentAndOtherFlat(context : context, currentUserData: likedProfileList,otherUserData: otherUserData, otherUserUid: dislikedUid, docId : userDocId );
//
//
//                 MySnackBar.showSuccess(message: "Done...", context: context, durationInSeconds: 2);
//                 Navigator.pop(context);
//
//               }catch(e){
//
//               }finally{
//                 controller.isLikedSaved.value = false;
//               }
//
//
//             },
//             child: Obx(
//                   ()=> Material(
//                 elevation: 6,
//                 shape: CircleBorder(),
//                 shadowColor: Colors.grey.withOpacity(0.5),
//                 child: controller.isLikedSaved.value ? CircularProgressIndicator(strokeWidth: 3,) : CircleAvatar(
//                   radius: screenWidth * 0.08,
//                   backgroundColor: Colors.white,
//                   child: SvgPicture.asset(AppSvg.heart_shine, width: 30, height: 30),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
