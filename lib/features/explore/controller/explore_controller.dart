import 'dart:developer'; // For logging
import 'package:cloud_firestore/cloud_firestore.dart'; // Firestore package
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; // For state management
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/constant/app_sizer.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:roomate/core/utils/filter_user.dart';
import 'package:roomate/data/services/notifications/notification_service.dart';
import 'package:roomate/features/explore/repo/explore_flat_repository.dart';
import 'package:roomate/features/explore/repo/explore_repository.dart';
import 'package:roomate/repository/userRepository.dart';
import 'package:swipe_cards/swipe_cards.dart';
import '../../../core/utils/calculate_distance.dart';
import '../../../data/models/overrall_model.dart';
import '../widget/filter_explore_widget.dart';

class ExploreController extends GetxController {
  static ExploreController get instance => Get.find();

  // Dummy data for roomie profiles
  RxString firstName = '...'.obs; ////
  // var profiles = [
  //   {
  //     'name': 'Angel Priya',
  //     'age': 23,
  //     'location': 'Lives in Andheri, Mumbai',
  //     'details': '2 BHK, ₹5000 / month',
  //     'looking_for': 'Looking for female roommate',
  //   },
  // ].obs;
  ExploreRepository exploreRepository = Get.put(ExploreRepository());
  ExploreFlatRepository exploreFlatRepository =
  Get.put(ExploreFlatRepository());
  UserRepository userRepo = UserRepository();
  late FilterExploreController filterController = Get.put(FilterExploreController());
  // Correct Rx variable declaration for OverallModel
  Rxn<OverallModel> userModel = Rxn<OverallModel>();
  // Rxn<FlatOverallModel> flatsOverallModel = Rxn<FlatOverallModel>();

  // late FlatOverallModel flatsOverallModel;
  // RxList<FlatOverallModel> flatOverallModel = <FlatOverallModel>[].obs ;

  RxList<SwipeItem> swipeItems = <SwipeItem>[].obs;
  late MatchEngine matchEngine;

  // List<SwipeItem> swipeItemsFlat = [];
  // late MatchEngine matchEngineFlat;

  RxBool isLoading = true.obs;
  // RxBool isLoadingFlat = true.obs;
  RxBool isUserFetched = false.obs;
  RxBool stackFinished = false.obs;
  // RxBool stackFlatFinished = false.obs;
  RxBool isRoomie = true.obs;
  late User? currentUser;

  CurrentUserController currentUserController =
  Get.put(CurrentUserController());


  //--------for profile card
  RxBool showHeart = false.obs;
  //as widgetbuilding stopping build method so we have to show shimmer initially
  RxBool isProfileLoadRequired = false.obs;
  // Future<void> fetchCurrentUser(BuildContext context) async {
  //   try {
  //     currentUser = FirebaseAuth.instance.currentUser;
  //     fetchUserData(context);
  //   } catch (e) {
  //   } finally {
  //     isUserFetched.value = true;
  //   }
  // }
  ///************
//   Future<void> fetchUserData(BuildContext context) async {
//
//     try {
//       stackFinished.value = false;
//       isLoading.value = true;
//       isProfileLoadRequired.value = true;
//       isUserFetched.value = false;
//       currentUser = FirebaseAuth.instance.currentUser;
//       var currentUserData = currentUserController.currentUserData.value;
//
//       if(currentUserData == null){
//         await currentUserController.fetchUserDataUid(context);
//       }
//
//       String? whatAreYouLookingFor = currentUserController.currentUserData.value?.whatAreYouLookingFor;
//
//       if(filterController.isFilterRequired.value){
//         whatAreYouLookingFor = filterController.selectedOption.value;
//       }
//
//       QuerySnapshot usersSnapshot = await FirebaseFirestore.instance
//           .collection('Users')
//           .where('isRegistered', isEqualTo: true)
//           .where('deactivate', isEqualTo: false)
//           .get();
//
//       if(!isFullDataFetchRqd.value){
//         bool hasFlat = false;
//         if(whatAreYouLookingFor == 'Flat'){
//           hasFlat = true;
//         }else if(whatAreYouLookingFor == 'Roomie'){
//           hasFlat = false;
//         }
//         if(whatAreYouLookingFor != 'Both'){
//           usersSnapshot = await FirebaseFirestore.instance
//               .collection('Users')
//               .where('isRegistered', isEqualTo: true)
//               .where('hasFlat', isEqualTo: hasFlat)
//               .get();
//         }
//       }
//
//       swipeItems.value.clear();
//
//       for (var doc in usersSnapshot.docs) {
//         Map<String, dynamic>? userData = doc.data() as Map<String, dynamic>?;
//         // print('-------------------${userData?['user_data']['user_id']}');
//         if (userData != null) {
//           Map<String, dynamic>? jsonEncodableData =
//           _convertToJsonEncodable(userData);
//
//           // log("--------------------------------------------");
//           // log("--------------------------------------------");
//           // log("--------------------------------------------");
//           // log("${jsonEncodableData}");
//           // log("--------------------------------------------");
//           // log("--------------------------------------------");
//           // log("--------------------------------------------");
//           // log("--------------------------------------------");
//
//           // Parse the user model
//
//           OverallModel user = OverallModel.fromJson(jsonEncodableData);
//
//           // print("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^${user.userData.userId} - ${user.tellUsAboutYourself.fullName}");
//
//           var deactivate = user.deactivate ?? false ;
//
//           // print('0000000000000000000          ${user.userData.userId}     user deact $deactivate');
//           // print("-------------------overall-------------------------");
//           // log("-----overall-------${user}");
//           // print("--------------------------------------------");//
//           //
//
//           print("------------user ${user.userData.userId} registered = ${jsonEncodableData['isRegistered']} -----hasFlat = $deactivate-----------");
//
//           // log("------------likedUser---------------- ${user.likedProfiles?.length}");
//           // log("------------filteredUser---------------- ${filteredUser(user: user)}");
//
//           // filteredUser(user: user);
//
//           // log("----------is workingg :${user.userData.userId=='wZ3nVtfuIGZkm7cKZ2cxwHqyUeH2'} ${userData.length}");
//           // print("----------is workingg : $deactivate");//
//
//           if (currentUserController.currentUserData.value!.userData.userId != user.userData.userId
//               && !deactivate
//               && filteredUser(user : user)
//           ) {
//
//             log("------------user ${user.userData.userId} registered = ${jsonEncodableData['isRegistered']} -----user.hasFlat = ${user.hasFlat} -----------");
//             swipeItems.value.add(
//               SwipeItem(
//                 content: user,
//                 nopeAction: () {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                       content: Row(
//                         children: [
//                           Icon(Icons.heart_broken, color: Colors.white), // Heart icon
//                           SizedBox(width: 10),
//                           Text('${user.tellUsAboutYourself.fullName} Disliked!', style: TextStyle(color: Colors.white)),
//                         ],
//                       ),
//                       backgroundColor: Colors.red,  // Green background
//                       behavior: SnackBarBehavior.floating, // Floating style Snackbar
//                       duration: Duration(seconds: 2), // Duration for visibility
//                     ),
//                   );
//                   exploreRepository.addToDislikedProfiles(
//                     dislikedUserId: user.userData.userId,
//                     context: context,
//                   );
//                 },
//                 likeAction: () {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                       content: Row(
//                         children: [
//                           Icon(Icons.favorite, color: Colors.white), // Heart icon
//                           SizedBox(width: 10),
//                           Text('${user?.tellUsAboutYourself.fullName} Liked!', style: TextStyle(color: Colors.white)),
//                         ],
//                       ),
//                       backgroundColor: Colors.green,  // Green background
//                       behavior: SnackBarBehavior.floating, // Floating style Snackbar
//                       duration: Duration(seconds: 2), // Duration for visibility
//                     ),
//                   );
//                   exploreRepository.addToLikedProfiles(
//                     likedUserId: user.userData.userId,
//                     context: context,
//                   );
//
//                   List<String>? tokens =  user.fcm_token as List<String>? ?? [];
//                   String myName = currentUserData?.tellUsAboutYourself.fullName ?? 'Someone';
//                   for(String  e in tokens) NotificationService().sendPushNotification(e, '$myName Liked Your Profile', '$myName Liked Your Profile');
//
//                 },
//                 superlikeAction: () => log("Superliked: ${user.userData.name}"),
//                 // onSlideUpdate: (SlideRegion? region) async {
//                 //   log("Region : $region ------------------------");
//                 //
//                 //   if (region == SlideRegion.inLikeRegion) {
//                 //     ScaffoldMessenger.of(context).showSnackBar(
//                 //       SnackBar(
//                 //         content: Row(
//                 //           children: [
//                 //             Icon(Icons.favorite, color: Colors.white),
//                 //             SizedBox(width: 10),
//                 //             Text('${user.tellUsAboutYourself.fullName} Liked!', style: TextStyle(color: Colors.white)),
//                 //           ],
//                 //         ),
//                 //         backgroundColor: Colors.green,
//                 //         behavior: SnackBarBehavior.floating,
//                 //         duration: Duration(seconds: 1),
//                 //       ),
//                 //     );
//                 //   } else if (region == SlideRegion.inNopeRegion) {
//                 //     ScaffoldMessenger.of(context).showSnackBar(
//                 //       SnackBar(
//                 //         content: Row(
//                 //           children: [
//                 //             Icon(Icons.close, color: Colors.white),
//                 //             SizedBox(width: 10),
//                 //             Text('${user.tellUsAboutYourself.fullName} Disliked!', style: TextStyle(color: Colors.white)),
//                 //           ],
//                 //         ),
//                 //         backgroundColor: Colors.red,
//                 //         behavior: SnackBarBehavior.floating,
//                 //         duration: Duration(seconds: 1),
//                 //       ),
//                 //     );
//                 //   } else if (region == null) {
//                 //     log("User stopped swiping or returned to center.");
//                 //   }
//                 // }
//               ),
//             );
//
//             // log("========We ARE IN ${user.userData.userId} ${swipeItems.length}");
//             // print("========We ARE IN ${user.userData.userId} ${swipeItems.length}");
//           }
//
//
//           // print("------------ swipe items ${swipeItems.length} ----------------");
//
//         } else {
//           // print("User data is null for document ID");
//         }
//       }
//
//       log("---------${swipeItems.length}-----------------");
//       matchEngine = MatchEngine(swipeItems: swipeItems.value);
//
//       // print("-------------------------------list ------${swipeItems.length} ");
//       swipeItems.refresh();
//       update(); // Notify UI to rebuild
//     } catch (e, stackTrace) {
//       log("Error fetching user data: $e $stackTrace");
//     } finally {
//       matchEngine = MatchEngine(swipeItems:swipeItems.value );
//       isLoading.value = false;
//       isFullDataFetchRqd.value = false;
//       isUserFetched.value = true;
//       isProfileLoadRequired.value = false;
//       // print("------------------------finally-----------------------${swipeItems.length}-----------------------------------------------");
//     }
//
//
//   }


  // Fetch User Data sorted !!
  Future<void> fetchUserData(BuildContext context) async {

    try {
      stackFinished.value = false;
      isLoading.value = true;
      isProfileLoadRequired.value = true;
      isUserFetched.value = false;
      currentUser = FirebaseAuth.instance.currentUser;
      var currentUserData = currentUserController.currentUserData.value;

      await currentUserController.fetchUserDataUid(context);


      String? whatAreYouLookingFor = currentUserController.currentUserData.value?.whatAreYouLookingFor;

      if(filterController.isFilterRequired.value){
        whatAreYouLookingFor = filterController.selectedOption.value;
      }

      QuerySnapshot usersSnapshot = await FirebaseFirestore.instance
          .collection('Users')
          .where('isRegistered', isEqualTo: true)
          .where('deactivate', isEqualTo: false)
          .get();

      bool hasFlat = false;
      if(whatAreYouLookingFor == 'Flat'){
        hasFlat = true;
      }else if(whatAreYouLookingFor == 'Roomie'){
        hasFlat = false;
      }
      if(whatAreYouLookingFor != 'Both'){
        usersSnapshot = await FirebaseFirestore.instance
            .collection('Users')
            .where('isRegistered', isEqualTo: true)
            .where('hasFlat', isEqualTo: hasFlat)
            .get();
      }


      swipeItems.value.clear();

      for (var doc in usersSnapshot.docs) {
        Map<String, dynamic>? userData = doc.data() as Map<String, dynamic>?;
        // print('-------------------${userData?['user_data']['user_id']}');
        if (userData != null) {
          Map<String, dynamic>? jsonEncodableData =
          _convertToJsonEncodable(userData);

          // log("--------------------------------------------");
          // log("--------------------------------------------");
          // log("--------------------------------------------");
          // log("${jsonEncodableData}");
          // log("--------------------------------------------");
          // log("--------------------------------------------");
          // log("--------------------------------------------");
          // log("--------------------------------------------");

          // Parse the user model

          OverallModel user = OverallModel.fromJson(jsonEncodableData);

          // print("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^${user.userData.userId} - ${user.tellUsAboutYourself.fullName}");

          var deactivate = user.deactivate ?? false ;

          // print('0000000000000000000          ${user.userData.userId}     user deact $deactivate');
          // print("-------------------overall-------------------------");
          // log("-----overall-------${user}");
          // print("--------------------------------------------");//
          //
          // print("------------user ${user.userData.userId} registered = ${jsonEncodableData['isRegistered']} -----hasFlat = $deactivate-----------");

          // log("------------likedUser---------------- ${user.likedProfiles?.length}");
          // log("------------filteredUser---------------- ${filteredUser(user: user)}");

          // filteredUser(user: user);

          // log("----------is workingg :${user.userData.userId=='wZ3nVtfuIGZkm7cKZ2cxwHqyUeH2'} ${userData.length}");
          // print("----------is workingg : $deactivate");//

          if (currentUserController.currentUserData.value!.userData.userId != user.userData.userId
              && !deactivate
              && filteredUser(user : user,)
          ) {
            List<Map<String , dynamic>>usersWithDistance = [];


            // Calculate the distance from the current user to the profile user
            double? userLat = double.parse(user.tellUsAboutYourself.latitude ?? '0');
            double? userLon = double.parse(user.tellUsAboutYourself.longitude ?? '0');
            double? currentUserLat = double.parse(currentUserData?.tellUsAboutYourself.latitude ?? '0');
            double? currentUserLon = double.parse(currentUserData?.tellUsAboutYourself.longitude ?? '0');
            if (userLat != null && userLon != null && currentUserLat != null && currentUserLon != null) {
              double distance = calculateDistance(currentUserLat, currentUserLon, userLat, userLon);
              usersWithDistance.add({
                'user': user,
                'distance': distance,
              });
              // log("-----user distance = ${distance} : useruid = ${user.userData.userId} user location = ${user.tellUsAboutYourself.location}  ");

            }


            // Sort the users by distance (closest first)
            usersWithDistance.sort((a, b) => a['distance'].compareTo(b['distance']));

            log("-----usersWithDistance= ${usersWithDistance}  is user with distance" );
            // Add the users to swipeItems in sorted order
            for (var userWithDistance in usersWithDistance) {
              log("-----------------${filterController.isFilterRequired.value}  ${userWithDistance['distance']}-----------------");
              var user =userWithDistance['user'];
              // print("user distance = ${userWithDistance['distance']} : user location = ${user.tellUsAboutYourself.location}  ");
              // log("-----user distance = ${userWithDistance['distance']} : user location = ${user.tellUsAboutYourself.location}  ");
              swipeItems.value.add(
                SwipeItem(
                  content:  user,
                  nopeAction: () {

                    try{

                      log("-----------------${filterController.isFilterRequired.value}  ${userWithDistance['distance']}-----------------");

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: [
                              Icon(Icons.heart_broken, color: Colors.white), // Heart icon
                              SizedBox(width: 10),
                              Text('${user.tellUsAboutYourself.fullName} Disliked!', style: TextStyle(color: Colors.white)),
                            ],
                          ),
                          backgroundColor: Colors.red,  // Green background
                          behavior: SnackBarBehavior.floating, // Floating style Snackbar
                          duration: Duration(seconds: 2), // Duration for visibility
                        ),
                      );
                      exploreRepository.addToDislikedProfiles(
                        dislikedUserId: user.userData.userId,
                        context: context,
                      );

                    }catch(e,s){
                      log("Error in nopeAction: $e $s");
                    }
                  },
                  likeAction: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Row(
                          children: [
                            Icon(Icons.favorite, color: Colors.white), // Heart icon
                            SizedBox(width: 10),
                            Text('${user?.tellUsAboutYourself.fullName} Liked!', style: TextStyle(color: Colors.white)),
                          ],
                        ),
                        backgroundColor: Colors.green,  // Green background
                        behavior: SnackBarBehavior.floating, // Floating style Snackbar
                        duration: Duration(seconds: 2), // Duration for visibility
                      ),
                    );
                    exploreRepository.addToLikedProfiles(
                      likedUserId: user.userData.userId,
                      context: context,
                    );

                    List<String>? tokens =  user.fcm_token as List<String>? ?? [];
                    String myName = currentUserData?.tellUsAboutYourself.fullName ?? 'Someone';
                    for(String  e in tokens) NotificationService().sendPushNotification(e, '$myName Liked Your Profile', '$myName Liked Your Profile');

                  },
                  superlikeAction: () => log("Superliked: ${user.userData.name}"),
                  // onSlideUpdate: (SlideRegion? region) async {
                  //   log("Region : $region ------------------------");
                  //
                  //   if (region == SlideRegion.inLikeRegion) {
                  //     ScaffoldMessenger.of(context).showSnackBar(
                  //       SnackBar(
                  //         content: Row(
                  //           children: [
                  //             Icon(Icons.favorite, color: Colors.white),
                  //             SizedBox(width: 10),
                  //             Text('${user.tellUsAboutYourself.fullName} Liked!', style: TextStyle(color: Colors.white)),
                  //           ],
                  //         ),
                  //         backgroundColor: Colors.green,
                  //         behavior: SnackBarBehavior.floating,
                  //         duration: Duration(seconds: 1),
                  //       ),
                  //     );
                  //   } else if (region == SlideRegion.inNopeRegion) {
                  //     ScaffoldMessenger.of(context).showSnackBar(
                  //       SnackBar(
                  //         content: Row(
                  //           children: [
                  //             Icon(Icons.close, color: Colors.white),
                  //             SizedBox(width: 10),
                  //             Text('${user.tellUsAboutYourself.fullName} Disliked!', style: TextStyle(color: Colors.white)),
                  //           ],
                  //         ),
                  //         backgroundColor: Colors.red,
                  //         behavior: SnackBarBehavior.floating,
                  //         duration: Duration(seconds: 1),
                  //       ),
                  //     );
                  //   } else if (region == null) {
                  //     log("User stopped swiping or returned to center.");
                  //   }
                  // }
                ),
              );

              // log("========We ARE IN ${user.userData.userId} ${swipeItems.length}");
              // print("========We ARE IN ${user.userData.userId} ${swipeItems.length}");

            }


          }

          matchEngine = MatchEngine(swipeItems: swipeItems.value);

          // print("-------------------------------list ------${swipeItems.length} ");
          swipeItems.refresh();
          update(); // Notify UI to rebuild
        }
      }
      if(swipeItems.isEmpty && currentUserController.isFullDataFetchRqd.value){

        // MySnackBar.showError(message: "No More Profile available in ${(10*currentUserController.rangeFactor.value)} KM ", context: context);
        MySnackBar.showToast(message: "No More Profile available in ${(10*currentUserController.rangeFactor.value)} KM ");
        if(10*currentUserController.rangeFactor.value <= 200 ){
          currentUserController.rangeFactor.value *=2;
        }
        log("-------------------------------list ------${currentUserController.rangeFactor.value} ");
      }
      log("-------------------------------list ------${swipeItems.length} ");
    }
    catch (e, stackTrace) {
      log("Error fetching user data: $e $stackTrace");
    } finally {
      matchEngine = MatchEngine(swipeItems:swipeItems.value );
      isLoading.value = false;
      currentUserController.isFullDataFetchRqd.value = false;
      isUserFetched.value = true;
      isProfileLoadRequired.value = false;
      // print("------------------------finally-----------------------${swipeItems.length}-----------------------------------------------");
    }
  }

  ///*******


  // Future<void> fetchUserDataForFlat(BuildContext context) async {
  //   isLoadingFlat.value = true;
  //   try {
  //     // Fetch the user document from Firestore
  //     QuerySnapshot usersSnapshot =
  //         await FirebaseFirestore.instance.collection('Flats').get();
  //
  //     // log("-----------------Condition---------------------------");
  //     // Clear existing swipe items
  //     swipeItemsFlat.clear();
  //     // List dataList = [];
  //     for (var doc in usersSnapshot.docs) {
  //       Map<String, dynamic>? userData = doc.data() as Map<String, dynamic>?;
  //       if (userData != null) {
  //         Map<String, dynamic> jsonEncodableData = _convertToJsonEncodable(userData);
  //
  //         // //
  //         // print("--------------------------------------------");
  //         // log("${jsonEncodableData}");
  //         // print("--------------------------------------------");
  //
  //         // Parse the user model
  //
  //
  //         ListYourFlat user = ListYourFlat.fromJson(jsonEncodableData);
  //         print("######################################################");
  //
  //         // print(user.docId);
  //         var overallModel = await userRepo.fetchUserById(user.uid!, context);
  //
  //         flatsOverallModel.value = FlatOverallModel(
  //             overrallModel: overallModel!, listYourFlat: user);
  //
  //         // print("-------------------overall-------------------------");
  //         // log("-----overall-------${user}");
  //         // print("--------------------------------------------");
  //
  //
  //         // log("------------likedUser---------------- ${user.likedProfiles?.length}");
  //         // log("------------filteredUser---------------- ${filteredUser(user: user)}");
  //
  //         // filteredUser(user: user);
  //         // log("${currentUserController.currentUserData.value!.userData.userId !=
  //         //     user.uid &&
  //         //     filteredFlat(flatOverallModel: flatsOverallModel.value!)} -----------------------");
  //         if (currentUserController.currentUserData.value!.userData.userId !=
  //                 user.uid &&
  //             filteredFlat(flatOverallModel: flatsOverallModel.value!)) {
  //           swipeItemsFlat.add(
  //             SwipeItem(
  //               content: flatsOverallModel.value,
  //               nopeAction: () {
  //                 exploreFlatRepository.addToDislikedProfiles(
  //                   dislikedUserId: user.uid ?? '',
  //                   context: context,
  //                   docId: user.docId ?? '',
  //                 );
  //               },
  //               likeAction: () {
  //                 exploreFlatRepository.addToLikedProfiles(
  //                   likedUserId: user.uid ?? '',
  //                   context: context,
  //                   docId: user.docId ?? '',
  //                 );
  //               },
  //               superlikeAction: () => log("Superliked: ${user.uid ?? ''}"),
  //             ),
  //
  //           );
  //           print("------------flatOVerrallModel ${flatsOverallModel.value?.listYourFlat.flatType} ${flatsOverallModel.value?.listYourFlat.rentPerPerson}----------------");
  //           // log("-----------------flattype--1---- ${swipeItemsFlat.last.content.value.listYourFlat.flatType} ${swipeItemsFlat.last.content.value.listYourFlat.rentPerPerson}");
  //         }
  //
  //
  //       } else {
  //         print("User data is null for document ID");
  //       }
  //     }
  //     matchEngineFlat = MatchEngine(swipeItems: swipeItemsFlat);
  //
  //     update(); // Notify UI to rebuild
  //   } catch (e, stackTrace) {
  //     log("Error fetching user data: $e $stackTrace");
  //     print(
  //         "------------------------catch-----------------------${isLoadingFlat.value}-----------------------------------------------");
  //   } finally {
  //     matchEngineFlat = MatchEngine(swipeItems: swipeItemsFlat);
  //     isLoadingFlat.value = false;
  //   }
  // }

  // Future<void> initilizeSwipeCard() async {
  //   // Add a SwipeItem for this user
  //   swipeItems..add(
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
  //   // Initialize the MatchEngine with the swipeItems.value
  //   matchEngine = MatchEngine(swipeItems: swipeItems.value);
  //   swipeItems.refresh();
  //
  //   //***************************************** Flat Card Initialization *******************************
  //
  //
  // }

  Future<void> initilisation(BuildContext context)async{
    print("------------------------initilisation-----------------------");
    currentUserController = Get.put(CurrentUserController());
    filterController = Get.put(FilterExploreController());
    await fetchUserData(context);
  }
}

/// Helper function to recursively convert Timestamp objects to DateTime strings
Map<String, dynamic> _convertToJsonEncodable(Map<String, dynamic>? data) {
  if (data == null) {
    return {};
  }
  return data.map((key, value) {
    if (value != null && value is Timestamp) {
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
