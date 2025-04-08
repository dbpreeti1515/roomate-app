import 'dart:convert';
import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/constant/app_text.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import '../../../data/models/overrall_model.dart';
import '../../routes/route_constant.dart';

class CurrentUserController extends GetxController {
  static CurrentUserController get instance => Get.find();

  Rxn<OverallModel> currentUserData = Rxn<OverallModel>();
  RxList<Map<String, dynamic>> likedProfilesUid = <Map<String, dynamic>>[].obs;
  RxList<OverallModel> likeProfile = RxList<OverallModel>();
  RxList<Map<String, dynamic>> dislikedProfiles = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> recentlyViewedProfiles =
      <Map<String, dynamic>>[].obs;
  RxBool isLoading = true.obs;
  var isInstagramVerified = false.obs;

  @override
  void onInit() {
    super.onInit();
    // fetchUserDataUid(context);
  }

  /// Fetch the current user's data, including liked profiles, and add user data for each liked profile
  Future<void> fetchUserDataUid(BuildContext context) async {
    // await printJson(context);

    try {
      isLoading.value = true;

      User? currentUser = FirebaseAuth.instance.currentUser;
      print('currentUser: ${currentUser?.uid}');
      if (currentUser == null) {
        MySnackBar.showError(
            message: "User is not authenticated", context: context);
        return;
      }

      // Fetch current user data
      DocumentSnapshot userSnapshot = await FirebaseFirestore.instance
          .collection('Users')
          .doc(currentUser.uid)
          .get();

      if (!userSnapshot.exists) {
        MySnackBar.showError(
            message: "User document does not exist", context: context);
        return;
      }

      Map<String, dynamic>? data = userSnapshot.data() as Map<String, dynamic>?;

      if (data == null) {
        MySnackBar.showError(message: "User data is null", context: context);
        return; // Early return if data is null
      }
//
      Map<String, dynamic> jsonEncodableData = _convertToJsonEncodable(data);
      // print("--------------------------------------------");
      // log("${jsonEncodableData}");
      // print("--------------------------------------------");

      currentUserData.value = OverallModel.fromJson(jsonEncodableData);

      // Initialize lists as empty or handle missing data
      List<Map<String, dynamic>> tempLikedProfiles = [];
      List<Map<String, dynamic>> tempDislikedProfiles = [];
      List<Map<String, dynamic>> tempRecentlyViewedProfiles = [];

      for (var likedProfile in data['likedProfiles'] ?? []) {
        String likedUserId = likedProfile['uid'];

        // Fetch liked user data
        DocumentSnapshot likedUserSnapshot = await FirebaseFirestore.instance
            .collection('Users')
            .doc(likedUserId)
            .get();

        if (likedUserSnapshot.exists) {
          Map<String, dynamic> likedUserData =
              likedUserSnapshot.data() as Map<String, dynamic>;

          // Add the user data to the liked profile
          likedProfile['userData'] = likedUserData;

          // Add this profile with the updated user data to the temporary list
          tempLikedProfiles.add(likedProfile);
        }
      }

      // Assign all the updated liked profiles to the RxList
      likedProfilesUid.assignAll(tempLikedProfiles);

      // Sort profiles by timestamp (if present)
      // likedProfilesUid.sort((a, b) => b['timestamp'].compareTo(a['timestamp']));

      // log("Liked Profiles: $likedProfilesUid");

      if (currentUserData.value != null &&
          currentUserData.value!.instagramUser != null) {
        isInstagramVerified.value =
            currentUserData.value?.instagramUser?.status == AppText.verified;
      }
    } catch (e, s) {
      log("Error fetching user data: $e $s");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> printJson(BuildContext context) async {
    User? currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      MySnackBar.showError(
          message: "User is not authenticated", context: context);
      return;
    }

    try {
      // Fetch current user data from Firestore
      DocumentSnapshot userSnapshot = await FirebaseFirestore.instance
          .collection('Users')
          .doc(currentUser.uid)
          .get();

      // Check if the document exists
      if (userSnapshot.exists) {
        // Convert the data to a JSON-like Map
        Map<String, dynamic>? userData =
            userSnapshot.data() as Map<String, dynamic>?;

        if (userData != null) {
          // Recursively convert any non-JSON encodable objects (e.g., Timestamp) to JSON encodable formats
          Map<String, dynamic> jsonEncodableData =
              _convertToJsonEncodable(userData);

          // Parse the user model
          // OverallModel user = OverallModel.fromJson(jsonEncodableData);
          // log("--------------------------------------------");
          // log("$user");
          // log("--------------------------------------------");

          // Print the JSON response

          log("User Data (JSON): ${jsonEncode(jsonEncodableData)}");
        } else {
          print("User data is null for document ID: ${currentUser.uid}");
        }
      } else {
        print("No user document found for ID: ${currentUser.uid}");
      }
    } catch (e, s) {
      log("Error fetching user data: $e $s");
    }
  }

  /// Helper function to recursively convert Timestamp objects to DateTime strings
  Map<String, dynamic> _convertToJsonEncodable(Map<String, dynamic> data) {
    return data.map((key, value) {
      if (value is Timestamp) {
        // Convert Timestamp to ISO8601 string
        return MapEntry(key, value.toDate().toIso8601String());
      } else if (value is Map) {
        // Cast value to Map<String, dynamic> before calling the function recursively
        return MapEntry(
            key, _convertToJsonEncodable(value as Map<String, dynamic>));
      } else if (value is List) {
        // Handle list items that might contain Timestamp objects or other nested maps
        return MapEntry(
            key,
            value.map((item) {
              if (item is Timestamp) {
                return item.toDate().toIso8601String();
              } else if (item is Map) {
                // Cast item to Map<String, dynamic> before calling recursively
                return _convertToJsonEncodable(item as Map<String, dynamic>);
              } else {
                return item;
              }
            }).toList());
      } else {
        // Return the value as is if no conversion is needed
        return MapEntry(key, value);
      }
    });
  }
}

// import 'dart:convert';
// import 'dart:developer';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
// import 'package:roomate/core/snackBar/mySncakBar.dart';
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
//   /// Fetch the current user's data, including liked profiles, and add user data for each liked profile
//   Future<void> fetchUserDataUid(BuildContext context) async {
//     try {
//       isLoading.value = true;
//
//       User? currentUser = FirebaseAuth.instance.currentUser;
//       if (currentUser == null) {
//         MySnackBar.showError(message:"User is not authenticated", context: context);
//         return;
//       }
//
//       // Fetch current user data
//       DocumentSnapshot userSnapshot = await FirebaseFirestore.instance
//           .collection('Users')
//           .doc(currentUser.uid)
//           .get();
//
//       if (!userSnapshot.exists) {
//         MySnackBar.showError(message: "User document does not exist", context: context);
//         return;
//       }
//
//       Map<String, dynamic>? data = userSnapshot.data() as Map<String, dynamic>?;
//
//       if (data == null) {
//         MySnackBar.showError(message:"User data is null", context: context);
//         return; // Early return if data is null
//       }
//
//       // Log the JSON data to help create your model class
//       String jsonString = jsonEncode(data);          // Convert to JSON string
//       log("User Data in JSON: $jsonString");   // Log the JSON string
//
//       userModel.value = OverallModel.fromJson(data);
//
//       // Initialize lists as empty or handle missing data
//       List<Map<String, dynamic>> tempLikedProfiles = [];
//       List<Map<String, dynamic>> tempDislikedProfiles = [];
//       List<Map<String, dynamic>> tempRecentlyViewedProfiles = [];
//
//       // Fetch liked profiles if available
//       List likedProfilesList = data['likedProfiles'] ?? [];
//       log("Liked Profiles List: $likedProfilesList");
//
//       // Fetch user data for each liked profile
//       for (var likedProfile in likedProfilesList) {
//         if (likedProfile is Map<String, dynamic>) {
//           String likedUserId = likedProfile['uid'];
//
//           // Fetch liked user data
//           DocumentSnapshot likedUserSnapshot = await FirebaseFirestore.instance
//               .collection('Users')
//               .doc(likedUserId)
//               .get();
//
//           if (likedUserSnapshot.exists) {
//             Map<String, dynamic> likedUserData = likedUserSnapshot.data() as Map<String, dynamic>;
//
//             // Add the user data to the liked profile
//             likedProfile['userData'] = likedUserData;
//
//             // Add this profile with the updated user data to the temporary list
//             tempLikedProfiles.add(likedProfile);
//           }
//         } else {
//           log("Invalid format for likedProfile: $likedProfile");
//         }
//       }
//
//       // Fetch disliked profiles if available
//       List dislikedProfilesList = data['dislikedProfiles'] ?? [];
//       log("Disliked Profiles List: $dislikedProfilesList");
//
//       // Fetch user data for each disliked profile (if any)
//       for (var dislikedProfile in dislikedProfilesList) {
//         if (dislikedProfile is Map<String, dynamic>) {
//           tempDislikedProfiles.add(dislikedProfile);
//         }
//       }
//
//       // Fetch recently viewed profiles if available
//       List recentlyViewedProfilesList = data['recentlyViewedProfiles'] ?? [];
//       log("Recently Viewed Profiles List: $recentlyViewedProfilesList");
//
//       // Add recently viewed profiles to the list
//       for (var viewedProfile in recentlyViewedProfilesList) {
//         if (viewedProfile is Map<String, dynamic>) {
//           tempRecentlyViewedProfiles.add(viewedProfile);
//         }
//       }
//
//       // Assign all the updated lists to the RxList
//       likedProfilesUid.assignAll(tempLikedProfiles);
//       dislikedProfiles.assignAll(tempDislikedProfiles);
//       recentlyViewedProfiles.assignAll(tempRecentlyViewedProfiles);
//
//       // Sort liked profiles by timestamp (if present)
//       likedProfilesUid.sort((a, b) => b['timestamp']?.compareTo(a['timestamp']) ?? 0);
//
//       log("Liked Profiles: $likedProfilesUid");
//       log("Disliked Profiles: $dislikedProfiles");
//       log("Recently Viewed Profiles: $recentlyViewedProfiles");
//
//     } catch (e) {
//       log("Error fetching user data: $e");
//       MySnackBar.showError(message: "Error fetching user data: $e", context: context);
//     } finally {
//       isLoading.value = false;
//       log("-------------------------- ${likedProfilesUid.length}");
//       log("-------------------------- ${likeProfile.length}");
//     }
//   }
// }
