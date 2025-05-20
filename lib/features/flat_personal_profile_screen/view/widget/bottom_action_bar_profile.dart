import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/utils/notification_permission_manager.dart';
import 'package:roomate/features/chat/views/widgets/chat.dart';
import 'package:roomate/features/explore/controller/explore_controller.dart';
import 'package:roomate/features/explore/repo/explore_repository.dart';
import 'package:roomate/features/flat_personal_profile_screen/controller/flat_personal_profile_controller.dart';

import '../../../../core/constant/app_svg.dart';
import '../../../../core/snackBar/mySncakBar.dart';
import '../../../../core/utils/my_shared_preference.dart';
import '../../../../data/models/overrall_model.dart';
import '../../../../data/services/notifications/notification_service.dart';
import '../../../chat/controllers/chat_controller.dart';
import '../../../chateDetailScreen/controllers/chat_controller.dart';

class BottomActionBarProfile extends StatelessWidget {
  final double screenWidth;
  final double screenHeight;
  final String dislikedUid;
  final CurrentUserController currentUserController = Get.put(CurrentUserController());
  final FlatPersonalProfileController controller = Get.put(FlatPersonalProfileController());
  final ExploreController exploreController = Get.put(ExploreController());
  final ExploreRepository exploreRepo = Get.put(ExploreRepository());
  final OverallModel likedProfileData ;
  BottomActionBarProfile({required this.screenWidth, required this.screenHeight , required this.dislikedUid, required this.likedProfileData});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: screenHeight * 0.01),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: () async {
              currentUserController.currentUserData;
              var user = currentUserController.currentUserData.value;
              List<Profile>?  likedByOtherList = user!.likedByOther ?? [];

              print("___________________currentUserId = ${user.userData.userId}  listOfLikedBy = ${likedByOtherList.length} ${user?.likedByOther!.length}--------------");

              if( likedByOtherList.isNotEmpty ){
                likedByOtherList.removeWhere((profile) => profile.uid == dislikedUid);
                await  controller.updateWhenUserDisliked(context : context, likedByOtherList: likedByOtherList, dislikedUid: dislikedUid, fullName : likedProfileData.tellUsAboutYourself.fullName  );
              }

              // log("___________________currentUserId = ${user.userData.userId}  listOfLikedBy = ${likedByOtherList.length} ${user?.likedByOther!.length}--------------");

            },
            child: Obx(
                  ()=> Material(
                elevation: 6,
                shape: CircleBorder(),
                shadowColor: Colors.grey.withOpacity(0.5),
                child:controller.isDisLikedSaved.value ? const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(strokeWidth: 3,),
                ) :  CircleAvatar(
                  radius: screenWidth * 0.08,
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.close, color: Colors.red, size: 40),
                ),
              ),
            ),
          ),

          SizedBox(width: screenWidth * 0.1),

          InkWell(
            onTap: () async {

              try{
                controller.isLikedSaved.value = true;
                // await exploreRepo.addToLikedProfiles(likedUserId: likedProfileData.userData.userId, context: context) ;
                await exploreRepo.addToMatchListProfiles(likedUserId: likedProfileData.userData.userId, context: context) ;
                // List<String>? tokens =  likedProfileData.fcm_token as List<String>? ?? [];
                List<String>? tokens = likedProfileData.fcm_token?.cast<String>() ?? [];
                String myName = currentUserController.currentUserData.value?.tellUsAboutYourself.fullName ?? 'Someone';
                bool isMatchNotifAllowed = await NotificationPermissionManager.instance.isMatchNotificationEnabled(likedProfileData.userData.userId) ?? true;
                print("------------------------------isMatchNotifAllowed = $isMatchNotifAllowed");
                if(isMatchNotifAllowed){
                  for(String  e in tokens) {
                    await NotificationService().sendPushNotification(e, '$myName Liked Back Your Profile 🤝', '$myName Liked Back Your Profile');
                  }
                }

                currentUserController.currentUserData;
                var user = currentUserController.currentUserData.value ;
                List<Profile>?  likedProfileList = user?.likedByOther;
                List<Profile>?  otherUserData = likedProfileData.likedByOther;

                //testing lists
                // if(likedProfileList != null ){
                //   for(Profile p in likedProfileList){
                //     log("-------------------lenghth ; ${likedProfileList.length}");
                //     p.printDetails();
                //   }
                // }
                // if(otherUserData != null ){
                //   for(Profile p in otherUserData){
                //     log("-------------------lenghth ; ${otherUserData.length}");
                //     p.printDetails();
                //   }
                // }

                if( likedProfileList != null && likedProfileList.isNotEmpty ){
                  likedProfileList.removeWhere((profile) => profile.uid == dislikedUid);
                }if( otherUserData != null  && otherUserData.isNotEmpty ){
                  otherUserData.removeWhere((profile) => profile.uid == currentUserController.currentUserData.value!.userData.userId);
                }

                // if(likedProfileList != null ){
                //   for(Profile p in likedProfileList){
                //     log("-------------------lenghth ; ${otherUserData?.length}");
                //     p.printDetails();
                //   }
                // }

                controller.updateLikedByCurrentAndOther(context : context, currentUserData: likedProfileList,otherUserData: otherUserData, otherUserUid: dislikedUid,fullName: likedProfileData!.tellUsAboutYourself.fullName);

              }catch(e,s){
                log("------------------$e $s");
              }finally{
                Get.delete<ChatController>();
                // log("-------------------------- conroller deleted ... }");
                // await Get.put(ChatController(context)).initialisation();
                controller.isLikedSaved.value = false;
              }
            },
            child: Obx(
                  ()=> Material(
                elevation: 6,
                shape: CircleBorder(),
                shadowColor: Colors.grey.withOpacity(0.5),
                child: controller.isLikedSaved.value ? CircularProgressIndicator(strokeWidth: 3,) : CircleAvatar(
                  radius: screenWidth * 0.08,
                  backgroundColor: Colors.white,
                  child: SvgPicture.asset(AppSvg.heart_shine, width: 30, height: 30),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}