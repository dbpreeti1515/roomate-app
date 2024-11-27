// import 'dart:developer';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
// import '../../../data/models/overrall_model.dart';
//
// class LikedUserController extends GetxController {
//   static LikedUserController get instance => Get.find();
//
//   Rxn<OverallModel> userModel = Rxn<OverallModel>();
//   RxList<Map<String, dynamic>> likedProfilesUid = <Map<String, dynamic>>[].obs;
//   RxList<OverallModel> likeProfile = RxList<OverallModel>();
//   RxList<Map<String, dynamic>> dislikedProfiles = <Map<String, dynamic>>[].obs;
//   RxList<Map<String, dynamic>> recentlyViewedProfiles = <Map<String, dynamic>>[].obs;
//   RxBool isLoading = true.obs;
//
//   Future<void> fetchUserDataUid() async {
//     try {
//       isLoading.value = true;
//
//       User? currentUser = FirebaseAuth.instance.currentUser;
//       if (currentUser == null) {
//         throw Exception("User is not authenticated");
//       }
//
//       DocumentSnapshot userSnapshot = await FirebaseFirestore.instance
//           .collection('Users')
//           .doc(currentUser.uid)
//           .get();
//
//       if (!userSnapshot.exists) {
//         throw Exception("User document does not exist");
//       }
//
//       Map<String, dynamic> data = userSnapshot.data() as Map<String, dynamic>;
//       userModel.value = OverallModel.fromJson(data);
//
//       // Fetch liked profiles
//       List<Map<String, dynamic>> tempLikedProfiles = [];
//       for (var likedProfile in data['likedProfiles'] ?? []) {
//         // Fetch user data for each liked profile
//         String likedUserId = likedProfile['uid'];
//         DocumentSnapshot likedUserSnapshot = await FirebaseFirestore.instance
//             .collection('Users')
//             .doc(likedUserId)
//             .get();
//
//         if (likedUserSnapshot.exists) {
//           Map<String, dynamic> likedUserData = likedUserSnapshot.data() as Map<String, dynamic>;
//           likedProfile['userData'] = likedUserData['likedProfiles'];  // Add user data to the profile
//         }
//
//         likedProfile.add(likedProfile);
//       }
//
//       likedProfilesUid.assignAll(tempLikedProfiles);
//
//       likedProfilesUid.sort((a, b) => b['timestamp'].compareTo(a['timestamp']));
//
//       log("Liked Profiles: $likedProfilesUid");
//     } catch (e) {
//       log("Error fetching user data: $e");
//     } finally {
//       isLoading.value = false;
//       log("-------------------------- ${likedProfilesUid.length}");
//       log("-------------------------- ${likeProfile.length}");
//     }
//   }
//
// }
import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../data/models/overrall_model.dart';

class LikedUserController extends GetxController {
  static LikedUserController get instance => Get.find();

  Rxn<OverallModel> userModel = Rxn<OverallModel>();
  RxList<Map<String, dynamic>> likedProfilesUid = <Map<String, dynamic>>[].obs;
  RxList<OverallModel> likeProfile = RxList<OverallModel>();
  RxList<Map<String, dynamic>> dislikedProfiles = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> recentlyViewedProfiles = <Map<String, dynamic>>[].obs;
  RxBool isLoading = true.obs;

  /// Fetch the current user's data, including liked profiles, and add user data for each liked profile
  Future<void> fetchUserDataUid() async {
    try {
      isLoading.value = true;

      User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception("User is not authenticated");
      }

      // Fetch current user data
      DocumentSnapshot userSnapshot = await FirebaseFirestore.instance
          .collection('Users')
          .doc(currentUser.uid)
          .get();

      if (!userSnapshot.exists) {
        throw Exception("User document does not exist");
      }

      Map<String, dynamic> data = userSnapshot.data() as Map<String, dynamic>;
      userModel.value = OverallModel.fromJson(data);

      // Initialize the list of liked profiles
      List<Map<String, dynamic>> tempLikedProfiles = [];

      // Fetch user data for each liked profile
      for (var likedProfile in data['likedProfiles'] ?? []) {
        String likedUserId = likedProfile['uid'];

        // Fetch liked user data
        DocumentSnapshot likedUserSnapshot = await FirebaseFirestore.instance
            .collection('Users')
            .doc(likedUserId)
            .get();

        if (likedUserSnapshot.exists) {
          Map<String, dynamic> likedUserData = likedUserSnapshot.data() as Map<String, dynamic>;

          // Add the user data to the liked profile
          likedProfile['userData'] = likedUserData;

          // Add this profile with the updated user data to the temporary list
          tempLikedProfiles.add(likedProfile);
        }
      }

      // Assign all the updated liked profiles to the RxList
      likedProfilesUid.assignAll(tempLikedProfiles);

      // Sort profiles by timestamp (if present)
      likedProfilesUid.sort((a, b) => b['timestamp'].compareTo(a['timestamp']));

      log("Liked Profiles: $likedProfilesUid");
    } catch (e) {
      log("Error fetching user data: $e");
    } finally {
      isLoading.value = false;
      log("-------------------------- ${likedProfilesUid.length}");
      log("-------------------------- ${likeProfile.length}");
    }
  }
}
