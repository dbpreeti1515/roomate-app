import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:roomate/features/explore/repo/explore_repository.dart';
import 'package:roomate/features/liked_user/controller/liked_user_controller.dart';

import '../../../core/constant/app_images.dart';
import '../../../core/routes/route_constant.dart';
import '../../../data/models/overrall_model.dart';

class FlatPersonalProfileController extends GetxController {
  var showFlatDetails = false.obs;
  var isExpanded = false.obs;
  RxBool isDisLikedSaved = false.obs;
  RxBool isLikedSaved = false.obs;
  RxBool isSaved = false.obs;


  var services = [
    {'title': 'Skin Care', 'icon': AppImage.skin_care},
    {'title': 'Drawing', 'icon': AppImage.drawing},
    {'title': 'Gardening', 'icon': AppImage.gardening},
    {'title': 'Movie/Web Series', 'icon': AppImage.movie_and_web},
    {'title': 'Photography', 'icon': AppImage.photography},
    {'title': 'Traveling', 'icon': AppImage.traveling},
    {'title': 'Camping', 'icon': AppImage.camping},
    {'title': 'Gym', 'icon': AppImage.gym},
    {'title': 'Writing', 'icon': AppImage.reading_video_game},
    {'title': 'Reading', 'icon': AppImage.reading_video_game},
    {'title': 'cooking', 'icon': AppImage.cooking},
    {'title': ' Video Game', 'icon': AppImage.reading_video_game},
    {'title': 'Trading', 'icon': AppImage.trading},
    {'title': 'Card Game', 'icon': AppImage.card_game},
    {'title': 'Music', 'icon': AppImage.music},
    {'title': 'Socializing', 'icon': AppImage.socializing},
    {'title': 'Shoping', 'icon': AppImage.shoping},
    {'title': 'Dancing', 'icon': AppImage.dancing},
    {'title': 'Board Game', 'icon': AppImage.board_game},
    {'title': 'Long Drive', 'icon': AppImage.long_drive},
    {'title': 'Riding', 'icon': AppImage.riding},
    {'title': 'Fashion', 'icon': AppImage.fashion},
    // {'title': 'Carpenter', 'icon': AppSvg.carpenter},
    // {'title': 'CCTV/Satellite/Alarms', 'icon': AppSvg.cctv},
    // {'title': 'Cleaner', 'icon': AppSvg.clean},
    // {'title': 'Curtains', 'icon': AppSvg.curtains},
    // {'title': 'Mobility Service', 'icon': AppSvg.mobilityService},
    // {'title': 'Drainage Specialist', 'icon': AppSvg.drainageSpecialist},
    // {'title': 'Driveway', 'icon': AppSvg.driveway},
    // {'title': 'Electrician', 'icon': AppSvg.electrician},
    // {'title': 'Electrical Installation', 'icon': AppSvg.electricalInstallation},
    // {'title': 'Energy Efficiency', 'icon': AppSvg.energyEfficiency},
    // {'title': 'Fire Systems', 'icon': AppSvg.fireSystem},
    // {'title': 'Flooring', 'icon': AppSvg.flooring},
    // {'title': 'Future Assembly', 'icon': AppSvg.futureAssembly},
    // {'title': 'Gardener', 'icon': AppSvg.gardening},
    // {
    //   'title': 'Installation & Maintenance',
    //   'icon': AppSvg.installationMaintainence
    // },
    // {'title': 'Handyman', 'icon': AppSvg.handyman},
    // {'title': 'Heat Pump', 'icon': AppSvg.heatPump},
    // {'title': 'Heating', 'icon': AppSvg.heating},
    // {'title': 'Home Accessibility', 'icon': AppSvg.homeAccessibility},
    // {'title': 'Home Safety', 'icon': AppSvg.houseSafety},
    // {'title': 'Interior Designer', 'icon': AppSvg.interiorDesigner},
    // {'title': 'Kitchen Specialist', 'icon': AppSvg.kitchenSpecialist},
    // {'title': 'Locksmith', 'icon': AppSvg.locksmith},
    // {'title': 'Loft Conversion Specialist', 'icon': AppSvg.loftConversion},
    // {'title': 'Metal Fabricator', 'icon': AppSvg.metalFabricator},
    // {'title': 'Packers & Movers', 'icon': AppSvg.packersMovers},
    // {'title': 'Painting', 'icon': AppSvg.painter},
    // {'title': 'Personal Security', 'icon': AppSvg.personalSecurity},
    // {'title': 'Pest Control', 'icon': AppSvg.pestControl},

  ].obs;
  var likedUserController = Get.put(LikedUserController());
  var exploreRepo = ExploreRepository();

  TextEditingController rentController = TextEditingController(text: "₹ 5000 / month per person");
  TextEditingController flatTypeController = TextEditingController(text: "2 BHK");

  void toggleDetails() {
    showFlatDetails.value = !showFlatDetails.value;
  }

  void toggleExpanded() {
    isExpanded.value = !isExpanded.value;
  }

  void initializeFlatDetails(String description) {
    showFlatDetails.value = description.length > 70;
  }

  Future<void> updateWhenUserDisliked({
    required List<Profile>? likedByOtherList,
    required BuildContext context,
    required String dislikedUid,
    required String fullName
  }) async {
    isDisLikedSaved.value = true;
    try {

      User? currentUser =   FirebaseAuth.instance.currentUser;
      var _firestore =  FirebaseFirestore.instance;

      if (currentUser == null) {
        isDisLikedSaved.value = false;
        MySnackBar.showError(message : "User not authenticated", context : context);
        return;
      }

      String uid = currentUser.uid;

      // Convert Profile objects to Map format before storing in Firestore
      List<Map<String, dynamic>> likedProfileMapList = likedByOtherList?.map((profile) {
        return profile.toJson();
      }).toList() ?? [];
//
//       log("-------------- profile list now :  $likedProfileMapList ---");
//       print("-------------- profile list now :  $likedProfileMapList ---");

      await _firestore.collection("Users").doc(uid).update({
        "likedByOther": FieldValue.delete(),
      });

      await _firestore.collection("Users").doc(uid).update({
        "likedByOther": likedProfileMapList, // Add to the list
      });

      await exploreRepo.addToDislikedProfiles(dislikedUserId: dislikedUid, context: context);

      await likedUserController.fetchUserDataUid(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.favorite, color: Colors.white), // Heart icon
              SizedBox(width: 10),
              Text('$fullName DisLiked!', style: TextStyle(color: Colors.white)),
            ],
          ),
          backgroundColor: Colors.red,  // Green background
          behavior: SnackBarBehavior.floating, // Floating style Snackbar
          duration: Duration(seconds: 2), // Duration for visibility
        ),
      );
      if(context.mounted){
        Navigator.pop(context);
      }

    } catch (e, stackTrace) {
      print("Failed to save lifestyle data: $e $stackTrace");
      // throw Exception("Error saving lifestyle data: $e");
    } finally{
      isDisLikedSaved.value = false;
      // Navigate to the next screen after successful save

    }
  }

  Future<void> updateLikedByCurrentAndOther({
    required List<Profile>? currentUserData,
    required List<Profile>? otherUserData,
    required BuildContext context,
    required String otherUserUid,
    required String fullName,
  }) async {
    isLikedSaved.value = true;
    try {

      User? currentUser = FirebaseAuth.instance.currentUser;
      var _firestore = FirebaseFirestore.instance;
      if (currentUser == null) {
        isLikedSaved.value = false;
        MySnackBar.showError( message: "User not authenticated", context: context);
        return;
      }

      String currentUid = currentUser.uid;
      // Convert Profile objects to Map format before storing in Firestore
      List<Map<String, dynamic>> likedCurrentFlat = currentUserData?.map((profile) {
        return profile.toJson();
      }).toList() ?? [];

      List<Map<String, dynamic>> otherUserFlat = otherUserData?.map((profile) {
        return profile.toJson();
      }).toList() ?? [];

      log("-------------- likedCurentFlat = ${likedCurrentFlat} likedOtherUserFlat = ${otherUserFlat}   otherUserUid = ${otherUserUid}");

      await _firestore.collection("Users").doc(currentUid).update({
        "likedByOther": FieldValue.delete(),
      });
      await _firestore.collection("Users").doc(currentUid).update({
        "likedByOther": likedCurrentFlat, // Add to the list
      });
      await _firestore.collection("Users").doc(otherUserUid).update({
        "likedByOther": FieldValue.delete(),
      });
      await _firestore.collection("Users").doc(otherUserUid).update({
        "likedByOther": otherUserFlat, // Add to the list
      });

      await likedUserController.fetchUserDataUid(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.favorite, color: Colors.white), // Heart icon
              SizedBox(width: 10),
              Text('$fullName Liked : Lets Chat!', style: TextStyle(color: Colors.white)),
            ],
            //
          ),
          backgroundColor: Colors.green,  // Green background
          behavior: SnackBarBehavior.floating, // Floating style Snackbar
          duration: Duration(seconds: 4), // Duration for visibility
        ),
      );
      if(context.mounted){
        Navigator.pop(context);
      }

    } catch (e, stackTrace) {
      print("Failed to save lifestyle data: $e $stackTrace");
      // throw Exception("Error saving lifestyle data: $e");

    }finally{
      isLikedSaved.value = false;
      // Navigate to the next screen after successful save

    }
  }

}
