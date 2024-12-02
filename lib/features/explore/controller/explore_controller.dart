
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
      fetchUserData(context);
    }catch(e){}finally{
      isUserFetched.value = true;
    }

  }

  Future<void> fetchUserData(BuildContext context) async {
    print("------------------------try-1-----------------------${isLoading.value}-----------------------------------------------");
    try {
      // Fetch the user document from Firestore
      QuerySnapshot usersSnapshot = await FirebaseFirestore.instance
          .collection('Users')
          .get();

      print("------------------------try0-----------------------${isLoading.value}-----------------------------------------------");
      // Clear existing swipe items
      swipeItems.clear();

      print("------------------------try1-----------------------${isLoading.value}-----------------------------------------------");
      // Iterate through each document and create SwipeItem
      for (var doc in usersSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;


        OverallModel user = OverallModel.fromJson(data);


        print("------------------------try2-----------------------${isLoading.value}-----------------------------------------------");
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
        Future.delayed(const Duration(milliseconds: 1000));
      }
      print("------------------------try3-----------------------${isLoading.value}-----------------------------------------------");

      update(); // Notify UI to rebuild

    } catch (e) {
      log("Error fetching user data: $e");
      print("------------------------catch-----------------------${isLoading.value}-----------------------------------------------");
    }finally{
      isLoading.value = false;
      print("------------------------finally-----------------------${isLoading.value}-----------------------------------------------");
    }
  }

  Future<void> initilizeSwipeCard()async {
    // Add a SwipeItem for this user
     swipeItems.add(
      SwipeItem(
        content: userModel.value,
        likeAction: () {
          log("Liked: ${userModel.value?.userData.name}");
        },
        nopeAction: () {
          log("Nope: ${userModel.value?.userData.name}");
        },
        superlikeAction: () {
          log("Superliked: ${userModel.value?.userData.name}");
        },
      ),
    );

    // Initialize the MatchEngine with the swipeItems
    matchEngine = MatchEngine(swipeItems: swipeItems);

  }

}
