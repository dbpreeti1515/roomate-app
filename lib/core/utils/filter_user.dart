import 'dart:developer';

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/features/flat_personal_profile_screen/model/blocked_user_model.dart';

import '../../data/models/overrall_model.dart';
import '../../features/explore/widget/filter_explore_widget.dart';
import 'calculate_age.dart';
import 'is_in_range.dart';

bool filteredUser({required OverallModel user}) {

  late FilterExploreController filterController = Get.put(FilterExploreController());
  late CurrentUserController currentUserController = Get.put(CurrentUserController());

  var curUser = currentUserController.currentUserData.value;
  if(curUser == null) return false;

  List<BlockUserModel>? blockedUsers  = curUser.blockedUsers;
  List<Profile>? ignoredProfiles = curUser.ignoredList;

  // isIgnore = true -> this user is allowed for further checking else false -> return false
  var isIgnore = isUidAllowed(user.userData.userId, blockedUsers, ignoredProfiles);
  // log('~~~~~~~~~~~~ B ~~~~~~~~~~~~ ${blockedUsers?.length}');
  // log('~~~~~~~~~~~~ I ~~~~~~~~~~~~ ${ignoredProfiles?.first.uid}');
  // log('~~~~~~~~~~~~~~~~~~~~~~~~ $isIgnore');
  // log('~~~~~~~~~~~~~~~~~~~~~~~~ $isIgnore');
  // log('~~~~~~~~~~~~~~~~~~~~~~~~ $isIgnore');
  if(isIgnore == false )return false;

  if (filterController.isFilterRequired.value==false) return true;

  // print("----------01-- $minRent $maxRent------ $minAge   $maxAge $male------ $female ------------>-----------");
  // print("----------02-- $nonBinary ${genders.toString()}------ ${interests.toString()} ----------->-----------");
  int minRent = filterController.rentMinController.value.text == '' ? 0 : int.parse(filterController.rentMinController.value.text);
  int maxRent = filterController.rentMaxController.value.text == '' ? 0 : int.parse(filterController.rentMaxController.value.text);
  double minArea = filterController.locationMinController.value.text == '' ? 0 : double.parse(filterController.locationMinController.value.text);
  double maxArea = filterController.locationMaxController.value.text == '' ? 0 : double.parse(filterController.locationMaxController.value.text);
  int minAge =  filterController.minAgeController.text == '' ? 0 : int.parse(filterController.minAgeController.text);
  int maxAge =  filterController.maxAgeController.text == '' ? 0 : int.parse(filterController.maxAgeController.text);
  bool male = filterController.isMaleSelected.value;
  bool female = filterController.isFemaleSelected.value;
  bool nonBinary = filterController.isNonBinarySelected.value;
  List<String> genders = [];
  if(male)genders.add('Male');
  if(female)genders.add('Female');
  if(nonBinary)genders.add('Non Binary');
  List<String> interests = filterController.selectedServiceTypes;
  double latA = double.parse(currentUserController.currentUserData.value!.tellUsAboutYourself.latitude);
  double lonA = double.parse(currentUserController.currentUserData.value!.tellUsAboutYourself.longitude);

  int userAge = int.parse(calculateAge(int.parse(user.tellUsAboutYourself.dayOfBirth),int.parse(user.tellUsAboutYourself.monthOfBirth),int.parse(user.tellUsAboutYourself.yearOfBirth)));
  String location = user.tellUsAboutYourself.location;
  int rent = int.parse(user.listYourFlat?.rentPerPerson==null ? "0" : user.listYourFlat!.rentPerPerson!);
  String userGender = user.tellUsAboutYourself.gender;
  List<String> userInterests = user.tellUsAboutYourself.selectedServiceTypes;
  double latB = double.parse(user.tellUsAboutYourself.latitude);
  double lonB = double.parse(user.tellUsAboutYourself.longitude);


     bool result = true ;

  // log("-----------*************************************------------------");
  // log(" ");
  // log(" ");
  // log("$latA $lonA $latB $lonB $minArea $maxArea");

  if(minRent != 0 && maxRent != 20000 ) {
    result = rent>= minRent && rent <= maxRent  ;
    // log("----------01--minRent $minRent rent $rent maxRent $maxRent------ minAge---------$result--->-----------------------");
  }
  log("----------01 Rent : -- $minRent $rent $maxRent------ $result ----------->----------");

  if(result &&  minAge != 0 && maxAge != 0){
    result = userAge >= minAge && userAge <= maxAge  ;
    log("----------02 AGE --$minAge userAge $userAge  maxAge $maxAge -------$result----->-----------------------");
  }

  // log("-----------isInRange ----------------- $result");
  // log("----------02-- $minAge $maxAge------ $result ----------->----------");

  if(result && genders.isNotEmpty ){
    result = genders.contains(userGender)  ;
    log("----------01--result = genders.contains(userGender) $result------------>-----------------------");
  }

  // // log("----------03----${genders.toString()}---- $result -----------.>----------");

  if(result && interests.isNotEmpty){
    for(String e in interests){
      bool checker =  userInterests.contains(e);
      if(checker == false){
        result =  false;
        log("----------interests----${interests.toString()}---- $result-------------.>--------");
        break;
      }
    }
  }

  if(result){
    result = isInRange(latA: latA, lonA: lonA, latB: latB, lonB: lonB, minDistance: minArea, maxDistance: maxArea);
    log("-----------InisInRange -----$result  ---- ${user.tellUsAboutYourself.location}------------ ");
  }

  log("");

  log("---------FILTERED USER : ${ user.userData.userId } :  $result");
  return result;

}

bool isUidAllowed(String uid, List<BlockUserModel>? blockedUsers, List<Profile>? ignoredProfiles) {
  // Check in blockedUsers list
  if (blockedUsers != null) {
    for (var blockedUser in blockedUsers) {

      if (blockedUser.blockedUserUid == uid) {
        return false; // UID found in blocked users
      }

    }
  }

  // Check in ignoredProfiles list
  if (ignoredProfiles != null) {

    for (var ignoredProfile in ignoredProfiles) {
      // log("~~~~~~~~~~~blockeduser~~~~ ${ignoredProfile.uid} == ${uid}");
      if (ignoredProfile.uid == uid) {
        return false; // UID found in ignored profiles
      }
    }
  }

  return true; // UID not found in either list
}