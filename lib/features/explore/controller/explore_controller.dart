// import 'dart:convert';
// import 'dart:developer';
//
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:get/get.dart';
//
// import '../../../data/models/overrall_model.dart';
//
// class ExploreController extends GetxController {
//   // Dummy data for roomie profiles
//
//   RxString firstName = 'Kiara'.obs;
//   var profiles = [
//     {
//       'name': 'Angel Priya',
//       'age': 23,
//       'location': 'Lives in Andheri, Mumbai',
//       'details': '2 BHK, ₹5000 / month',
//       'looking_for': 'Looking for female roommate',
//     },
//     // Add more profiles here if needed
//   ].obs;
//   // Rx<OverrallModel?> userModel = Rx<OverrallModel?>(null);
//
//
//   // Fetch data dynamically from Firestore
//   // Future<void> fetchUserData() async {
//   //
//   //   try {
//   //     // Fetch the user document from Firestore
//   //     DocumentSnapshot userSnapshot =
//   //     await FirebaseFirestore.instance.collection('Users').doc("IUQWAOJw5NeeroRPmFGXs63r3Bl2").get();
//   //
//   //
//   //     if (userSnapshot.exists) {
//   //       // Convert the document snapshot into OverrallModel
//   //
//   //
//   //       userModel.value =
//   //           OverrallModel.fromJson(userSnapshot.data() as Map<String, dynamic>);
//   //       print("------------------------------------------------");
//   //       print("--------------3333----${userModel.value}-------------------");
//   //
//   //
//   //
//   //     }
//   //   } catch (e) {
//   //     print('Error fetching user data: $e');
//   //   }
//   // }
//
//   // Future<void> fetchUserData() async {
//   //   try {
//   //     print("Fetching document from Users/IUQWAOJw5NeeroRPmFGXs63r3Bl2");
//   //
//   //     // Fetch the user document from Firestore
//   //     DocumentSnapshot userSnapshot = await FirebaseFirestore.instance
//   //         .collection('Users')
//   //         .doc("IUQWAOJw5NeeroRPmFGXs63r3Bl2")
//   //         .get();
//   //
//   //     if (userSnapshot.exists) {
//   //       print("Document exists: ${userSnapshot.exists}");
//   //       print("Document data: ${userSnapshot.data()}");
//   //
//   //       log("----------------------------------");
//   //       log("${userSnapshot}");
//   //       log("----------------------------------");
//   //
//   //       // Check if the document data is null
//   //       if (userSnapshot.data() != null) {
//   //         userModel.value = OverrallModel.fromJson(userSnapshot.data() as Map<String, dynamic>);
//   //         print("Parsed user model: ${userModel.value}");
//   //       } else {
//   //         print("Document data is null");
//   //       }
//   //     } else {
//   //       print("Document does not exist.");
//   //     }
//   //   } catch (e) {
//   //     print('Error fetching user data: $e');
//   //   }
//   // }
//
//   // Correct Rx variable declaration for OverallModel
//   Rxn<OverallModel?> userModel = Rxn<OverallModel?>();
//
//   Future<void> fetchUserData() async {
//     try {
//
//       // Fetch the user document from Firestore
//       DocumentSnapshot userSnapshot = await FirebaseFirestore.instance
//           .collection('Users')
//           .doc("IUQWAOJw5NeeroRPmFGXs63r3Bl2")
//           .get();
//
//       if (userSnapshot.exists) {
//         log("----------------------------------");
//         log("----------------------------------");
//         print("Raw document data: ${userSnapshot.data()}");
//
//
//         // Check if the document data is null
//         if (userSnapshot.data() != null) {
//           Map<String, dynamic> data = userSnapshot.data() as Map<String, dynamic>;
//
//           // Convert the data to JSON format and print it
//           String jsonData = jsonEncode(data);
//           print("JSON formatted data: $jsonData");
//
//           // Parse the JSON into your model
//           userModel.value = OverallModel.fromJson(data);
//           print("Parsed user model: ${userModel.value}");
//         } else {
//           print("Document data is null");
//         }
//       } else {
//         print("Document does not exist.");
//       }
//     } catch (e) {
//       print('Error fetching user data: $e');
//     }
//   }
//
//
// }
import 'dart:convert'; // For JSON encoding/decoding
import 'dart:developer'; // For logging
import 'package:cloud_firestore/cloud_firestore.dart'; // Firestore package
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart'; // For state management
import 'package:roomate/features/explore/repo/explore_repository.dart';
import 'package:swipe_cards/swipe_cards.dart';

import '../../../data/models/overrall_model.dart';

class ExploreController extends GetxController {
  static ExploreController get instance => Get.find();
  // Dummy data for roomie profiles
  RxString firstName = 'Kiara'.obs;
  var profiles = [
    {
      'name': 'Angel Priya',
      'age': 23,
      'location': 'Lives in Andheri, Mumbai',
      'details': '2 BHK, ₹5000 / month',
      'looking_for': 'Looking for female roommate',
    },
  ].obs;
  ExploreRepository exploreRepository = ExploreRepository();
  // Correct Rx variable declaration for OverallModel
  Rxn<OverallModel> userModel = Rxn<OverallModel>();
  List<SwipeItem> swipeItems = [];
  late MatchEngine matchEngine;
  RxBool isLoading = true.obs;
  RxBool isUserFetched = false.obs;
  late  User? currentUser ;
  Future<void> fetchCurrentUser(BuildContext context)async {
    try{

      currentUser = FirebaseAuth.instance.currentUser;
    }catch(e){}finally{
      isUserFetched.value = true;
    }

  }

  Future<void> fetchUserData(BuildContext context) async {
    try {

      // Fetch the user document from Firestore
      QuerySnapshot usersSnapshot = await FirebaseFirestore.instance
          .collection('Users')
          .get();


      // Clear existing swipe items
      swipeItems.clear();


      // Iterate through each document and create SwipeItem
      for (var doc in usersSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        OverallModel user = OverallModel.fromJson(data);



        // initilizeSwipeCard();
        swipeItems.add(
          SwipeItem(
            content: user,
            nopeAction: (){exploreRepository.addToDislikedProfiles(dislikedUserId: user.userData.userId, context: context);},
            likeAction: (){exploreRepository.addToLikedProfiles(likedUserId: user.userData.userId, context: context);},
            superlikeAction: () => log("Superliked: ${user.userData.name}"),
          ),
        );
        matchEngine = MatchEngine(swipeItems: swipeItems);
      }

      update(); // Notify UI to rebuild
      Future.delayed(Duration(milliseconds: 1000));
    } catch (e) {
      log("Error fetching user data: $e");
    }finally{
       isLoading.value = false;
    }
  }

  // Future<void> initilizeSwipeCard()async {
  //   // Add a SwipeItem for this user
  //    swipeItems.add(
  //     SwipeItem(
  //       content: userModel.value,
  //       likeAction: () {
  //         log("Liked: ${userModel.value?.userData.name}");
  //       },
  //       nopeAction: () {
  //         log("Nope: ${userModel.value?.userData.name}");
  //       },
  //       superlikeAction: () {
  //         log("Superliked: ${userModel.value?.userData.name}");
  //       },
  //     ),
  //   );
  //
  //   // Initialize the MatchEngine with the swipeItems
  //   matchEngine = MatchEngine(swipeItems: swipeItems);
  //
  // }

}
