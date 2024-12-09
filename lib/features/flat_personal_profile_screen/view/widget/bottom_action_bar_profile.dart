import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/features/flat_personal_profile_screen/controller/flat_personal_profile_controller.dart';

import '../../../../core/constant/app_svg.dart';
import '../../../../data/models/overrall_model.dart';

class BottomActionBarProfile extends StatelessWidget {
  final double screenWidth;
  final double screenHeight;
  final String dislikedUid;
  final CurrentUserController currentUserController = Get.put(CurrentUserController());
  final FlatPersonalProfileController controller = Get.put(FlatPersonalProfileController());
  BottomActionBarProfile({required this.screenWidth, required this.screenHeight , required this.dislikedUid});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: screenHeight * 0.01),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: (){
              currentUserController.currentUserData;
              var user = currentUserController.currentUserData.value ;
              List<Profile>?  likedProfileList = user?.likedProfiles;
             if( likedProfileList != null ){
               likedProfileList.removeWhere((profile) => profile.uid == dislikedUid);
               controller.updateDislikedProfile(context : context, likedProfileList : likedProfileList);
             }
            },
            child: Obx(
              ()=> Material(
                elevation: 6,
                shape: CircleBorder(),
                shadowColor: Colors.grey.withOpacity(0.5),
                child:controller.isSaved.value ? const Padding(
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

            child: Material(
              elevation: 6,
              shape: CircleBorder(),
              shadowColor: Colors.grey.withOpacity(0.5),
              child: CircleAvatar(
                radius: screenWidth * 0.08,
                backgroundColor: Colors.white,
                child: SvgPicture.asset(AppSvg.heart_shine, width: 30, height: 30),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
