// import 'dart:developer';
//
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:roomate/core/common/controller/current_user_controller.dart';
// import 'package:roomate/data/models/flat_overall_model.dart';
// import 'package:roomate/features/flat_personal_profile_screen/model/blocked_user_model.dart';
//
// import '../../data/models/overrall_model.dart';
// import '../../features/explore/widget/filter_explore_flat_widget.dart';
// import '../../features/explore/widget/filter_explore_widget.dart';
// import 'calculate_age.dart';
// import 'is_in_range.dart';
//
// bool filteredFlat({required FlatOverallModel flatOverallModel}) {
//
//   late FilterExploreFlatController filterController = Get.put(FilterExploreFlatController());
//   late CurrentUserController currentUserController = Get.put(CurrentUserController());
//   var user = flatOverallModel.overrallModel;
//   var flatData = flatOverallModel.listYourFlat;
//   var curUser = currentUserController.currentUserData.value;
//   if(curUser == null) return false;
//
//   // IGNORED AND BLOCKED CONDITIONS
//   List<BlockUserModel>? blockedUsers  = curUser.blockedUsers;
//   List<FlatModel>? ignoredProfiles = curUser.ignoredFlat;
//
//   // isIgnore = true -> this user is allowed for further checking else false -> return false
//   var isIgnore = isUidAllowed(user.userData.userId, flatData.docId! , blockedUsers, ignoredProfiles);
//   // log('~~~~~~~~~~~~ B ~~~~~~~~~~~~ ${blockedUsers?.length}');
//   // log('~~~~~~~~~~~~ I ~~~~~~~~~~~~ ${ignoredProfiles?.first.uid}');
//   // log('~~~~~~~~~~~~~~~~~~~~~~~~ $isIgnore');
//   // log('~~~~~~~~~~~~~~~~~~~~~~~~ $isIgnore');
//   // log('~~~~~~~~~~~~~~~~~~~~~~~~ $isIgnore');
//   if(isIgnore == false )return false;
//
//   // log("filterController.isFilterRequired.value ${filterController.isFilterFlatRequired.value}");
//   if (filterController.isFilterFlatRequired.value==false) return true;
//
//   // print("----------01-- $minRent $maxRent------ $minAge   $maxAge $male------ $female ------------>-----------");
//   // print("----------02-- $nonBinary ${genders.toString()}------ ${interests.toString()} ----------->-----------");
//   String flatType = filterController.selectedFlatType.value;
//   List<String> amenities = filterController.selectedAmenities;
//   int minRent = filterController.rentMinController.value.text == '' ? 0 : int.parse(filterController.rentMinController.value.text);
//   int maxRent = filterController.rentMaxController.value.text == '' ? 0 : int.parse(filterController.rentMaxController.value.text);
//   double minArea = filterController.locationMinController.value.text == '' ? 0 : double.parse(filterController.locationMinController.value.text);
//   double maxArea = filterController.locationMaxController.value.text == '' ? 0 : double.parse(filterController.locationMaxController.value.text);
//   // List<String> genders = [];
//
//
//   double latA = double.parse(currentUserController.currentUserData.value!.tellUsAboutYourself.latitude);
//   double lonA = double.parse(currentUserController.currentUserData.value!.tellUsAboutYourself.longitude);
//
//   // int userAge = int.parse(calculateAge(int.parse(user.tellUsAboutYourself.dayOfBirth),int.parse(user.tellUsAboutYourself.monthOfBirth),int.parse(user.tellUsAboutYourself.yearOfBirth)));
//   // String location = user.tellUsAboutYourself.location;
//   int rent = int.parse(flatData.rentPerPerson ?? "0");
//   // String userGender = user.tellUsAboutYourself.gender;
//   List<String>? userInterests = user.listYourFlat.selectedAmenities?? ['Bathroom',];
//   double latB = double.parse(user.tellUsAboutYourself.latitude);
//   double lonB = double.parse(user.tellUsAboutYourself.longitude);
//   bool result = (flatType == flatData.flatType) ;
//   // log("-----------*************************************------------------");
//   // log(" ");
//   // log(" ");
//   // log("$latA $lonA $latB $lonB $minArea $maxArea");
//
//   if(result && minRent != 0 && maxRent != 20000 ) {
//     result = rent>= minRent && rent <= maxRent  ;
//     // log("----------${flatData.docId}--minRent $minRent rent $rent maxRent $maxRent------ minAge---------$result--->-----------------------");
//   }
//   // log("----------01-- $minRent $maxRent------ $result ----------->----------");
//
//
//
//   // log("-----------isInRange ----------------- $result");
//   // log("----------02-- $minAge $maxAge------ $result ----------->----------");
//
//   // // log("----------03----${genders.toString()}---- $result -----------.>----------");
//
//   if(result && amenities.isNotEmpty){
//     for(String e in amenities){
//       bool checker =  userInterests.contains(e);
//       if(checker == false){
//         result =  false;
//         log("----------interests----${amenities.toString()}---- $result-------------.>--------");
//         break;
//       }
//     }
//   }
//
//   if(result){
//     result = isInRange(latA: latA, lonA: lonA, latB: latB, lonB: lonB, minDistance: minArea, maxDistance: maxArea);
//     // log("-----------InisInRange ----------------- $result");
//   }
//
//   log("");
//
//   log("---------FILTERED USER : ${ flatData.docId } :  $result ${flatData.flatType}");
//   return result;
//
// }
//
// bool isUidAllowed(String uid, String docId, List<BlockUserModel>? blockedUsers, List<FlatModel>? ignoredProfiles) {
//   // Check in blockedUsers list
//   if (blockedUsers != null) {
//     for (var blockedUser in blockedUsers) {
//
//       if (blockedUser.blockedUserUid == uid) {
//         return false; // UID found in blocked users
//       }
//
//     }
//   }
//
//   // Check in ignoredProfiles list
//   if (ignoredProfiles != null) {
//
//     for (var ignoredProfile in ignoredProfiles) {
//       // log("~~~~~~~~~~~blockeduser~~~~ ${ignoredProfile.uid} == ${uid}");
//       if (ignoredProfile.docId == docId) {
//         return false; // UID found in ignored profiles
//       }
//     }
//   }
//
//   return true; // UID not found in either list
// }