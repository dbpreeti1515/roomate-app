import 'dart:developer';

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:roomate/features/explore/controller/explore_controller.dart';
import 'package:roomate/features/flat_personal_profile_screen/model/blocked_user_model.dart';

import '../../data/models/overrall_model.dart';
import '../../features/explore/widget/filter_explore_widget.dart';
import 'calculate_age.dart';
import 'calculate_distance.dart';
import 'is_in_range.dart';

bool filteredUser({required OverallModel user}) {//

  late FilterExploreController filterController = Get.put(FilterExploreController());
  late CurrentUserController currentUserController = Get.put(CurrentUserController());
  late ExploreController exploreController = Get.put(ExploreController());

  var curUser = currentUserController.currentUserData.value;
  if(curUser == null) return false;

  List<BlockUserModel>? blockedUsers  = curUser.blockedUsers;
  List<Profile>? ignoredProfiles = curUser.ignoredList;

  // isIgnore = true -> this user is allowed for further checking else false -> return false
  var isUidAllow = isUidAllowed(user.userData.userId, blockedUsers, ignoredProfiles);
  // log('~~~~~~~~~~~~ B ~~~~~~~~~~~~ ${blockedUsers?.length}');
  // log('~~~~~~~~~~~~ I ~~~~~~~~~~~~ ${ignoredProfiles?.first.uid}');
  // log('~~~~~~~~~~~~~~~~~~~~~~~~ $isIgnore');
  // log('~~~~~~~~~~~~~~~~~~~~~~~~ $isIgnore');
  // if(user.userData.userId == "2bCQ1QBddmZxPsrCbM5fQIsCRCO2")
  // log('~~~~~~~~~~~~~~~~~~~~~~~~${user.userData.userId} $isUidAllow');
  if(isUidAllow == false )return false;

  // log("isFilterRequired =================== ${filterController.isFilterRequired.value}");
  // print("isFilterRequired =================== ${filterController.isFilterRequired.value}");
  if (filterController.isFilterRequired.value==false ){
    return filteredByRoomiePreference(user: user, curUser: curUser);
  }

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
  double latB = user.tellUsAboutYourself.latitude.isEmpty ? 0 : double.parse(user.tellUsAboutYourself.latitude);
  double lonB = user.tellUsAboutYourself.latitude.isEmpty ? 0 : double.parse(user.tellUsAboutYourself.longitude);


     bool result = true ;


  // log("----------uid === -${user.userData.userId}------------------");
  // print("----------uid === -${user.userData.userId}------------------");//

  // if(user.userData.userId == 'wZ3nVtfuIGZkm7cKZ2cxwHqyUeH2'){
  //   print("-----------*************************************------------------");
  //   print("-----------*************************************------------------");
  //   print("-----------*************************************------------------");
  // }
  // log(" ");
  // log(" ");
  // log("$latA $lonA $latB $lonB $minArea $maxArea");

  if(minRent != 0 && maxRent != 20000 && rent != 0 ) {
    result = rent>= minRent && rent <= maxRent  ;
    // log("----------01--minRent $minRent rent $rent maxRent $maxRent------ minAge---------$result--->-----------------------");
  }
  // log("----------01 Rent : -- $minRent $rent $maxRent------ $result ----------->----------");
  // print("----------01 Rent : -- $minRent $rent $maxRent------ $result ----------->----------");

  if(result &&  minAge != 0 && maxAge != 0){
    result = userAge >= minAge && userAge <= maxAge  ;
    // log("----------02 AGE --$minAge userAge $userAge  maxAge $maxAge -------$result----->-----------------------");
    // print("----------02 AGE --$minAge userAge $userAge  maxAge $maxAge -------$result----->-----------------------");
  }
//
//   log("-----------isInRange ----------------- $result");
  // log("----------02-- $minAge $maxAge------ $result ----------->----------");

  if(result && genders.isNotEmpty ){
    result = genders.contains(userGender)  ;
    // log("----------01--result = genders.contains(userGender) $result------------>-----------------------");
    // print("----------01--result = genders.contains(userGender) $result------------>-----------------------");
  }


  // log("----------03----${genders.toString()}---- $result -----------.>----------");

  if(result && interests.isNotEmpty){
    for(String e in interests){
      bool checker =  userInterests.contains(e);
      if(checker == false){
        result =  false;
        // log("----------interests----${interests.toString()}---- $result-------------.>--------");
        // print("----------interests----${interests.toString()}---- $result-------------.>--------");
        break;
      }

    }

  }


  if(result){

    result = isInRange(latA: latA, lonA: lonA, latB: latB, lonB: lonB, minDistance: minArea, maxDistance: maxArea);
    // log("----------my location ${currentUserController.currentUserData.value!.tellUsAboutYourself.location}-----InisInRange -----$result  ----User Name ${user.tellUsAboutYourself.fullName} ${user.userData.userId}");
  }
  // print("-------CHECKING FALSE CONDITION---interests----InisInRange -----$result  ---- ${user.tellUsAboutYourself.location}-------------.>--------");
  log("");

  // log("---------FILTERED USER : ${ user.userData.userId } :  $result");
  // print("---------FILTERED USER : ${ user.userData.userId } :  $result");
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

bool filteredByRoomiePreference({required OverallModel user,required OverallModel curUser}) {

  // late FilterExploreController filterController = Get.put(FilterExploreController());
  late CurrentUserController currentUserController = Get.put(CurrentUserController());

  double latA = double.parse(currentUserController.currentUserData.value!.tellUsAboutYourself.latitude);
  double lonA = double.parse(currentUserController.currentUserData.value!.tellUsAboutYourself.longitude);
  double latB = user.tellUsAboutYourself.latitude.isEmpty ? 0 : double.parse(user.tellUsAboutYourself.latitude);
  double lonB = user.tellUsAboutYourself.latitude.isEmpty ? 0 : double.parse(user.tellUsAboutYourself.longitude);

  var curUser = currentUserController.currentUserData.value;
  if(curUser == null) return false;

  var roomiePreference = curUser.roomiePreference;

  //current user data
  int minAge = roomiePreference.minPreferredValue == '' ? 0 : int.parse(roomiePreference.minPreferredValue);
  int maxAge = roomiePreference.maxPreferredValue == '' ? 0 : int.parse(roomiePreference.maxPreferredValue);
  List<String> lookingForGenderList = roomiePreference.lookingFor;
  // String drinking = roomiePreference.drinking;
  // String smoking = roomiePreference.smoking;
  // String diet = roomiePreference.diet;
  // String cleanliness = roomiePreference.cleanliness;
  // String outgoingness = roomiePreference.outgoingness;
  // String relationshipStatus = roomiePreference.relationshipStatus;
  // String musicLover = roomiePreference.musicLover;
  // String sleepingSchedule = roomiePreference.sleepingSchedule;
  // String spendingHabits = roomiePreference.spendingHabits;

  //other user data

   var tellUsOther = user.tellUsAboutYourself;
   int ageOther = 22 ;
   try{
     ageOther=  int.parse (calculateAge(int.parse(tellUsOther.dayOfBirth), int.parse(tellUsOther.monthOfBirth), int.parse(tellUsOther.yearOfBirth)) );
   }catch(e){
     print("DOB issue  uid = ${user.userData.userId}--------- ${tellUsOther.dayOfBirth}");
   }
  String genderOther = tellUsOther.gender;
  // String drinkingOther = roomiePreferenceOther.drinking;
  // String smokingOther = roomiePreferenceOther.smoking;
  // String dietOther = roomiePreferenceOther.diet;
  // String cleanlinessOther = roomiePreferenceOther.cleanliness;
  // String outgoingnessOther = roomiePreferenceOther.outgoingness;
  // String relationshipStatusOther = roomiePreferenceOther.relationshipStatus;
  // String musicLoverOther = roomiePreferenceOther.musicLover;
  // String sleepingScheduleOther = roomiePreferenceOther.sleepingSchedule;
  // String spendingHabitsOther = roomiePreferenceOther.spendingHabits;



  // int userAge = int.parse(calculateAge(int.parse(user.tellUsAboutYourself.dayOfBirth),int.parse(user.tellUsAboutYourself.monthOfBirth),int.parse(user.tellUsAboutYourself.yearOfBirth)));
  // String location = user.tellUsAboutYourself.location;
  // int rent = int.parse(user.listYourFlat?.rentPerPerson==null ? "0" : user.listYourFlat!.rentPerPerson!);
  // String userGender = user.tellUsAboutYourself.gender;
  // List<String> userInterests = user.tellUsAboutYourself.selectedServiceTypes;
  // double latB = double.parse(user.tellUsAboutYourself.latitude);
  // double lonB = double.parse(user.tellUsAboutYourself.longitude);

  bool result = true ;


  if(result &&  minAge != 0 && maxAge != 0){
    result = ageOther >= minAge && ageOther <= maxAge  ;
    // log("----------02 AGE  OTHER --$minAge userAge $ageOther  maxAge $maxAge -------$result----->-----------------------");
    // print("----------02 AGE  OTHER --$minAge userAge $ageOther  maxAge $maxAge -------$result----->-----------------------");
  }

  // log("-----------isInRange ----------------- $result");
  // log("----------02-- $minAge $maxAge------ $result ----------->----------");

  if(result && lookingForGenderList.isNotEmpty ){
    result = lookingForGenderList.contains(genderOther)  ;
    // log("----------01--result OTHER = genders.contains(userGender) $result------------>-----------------------");
    // print("----------01--result OTHER = genders.contains(userGender) $result------------>-----------------------");
  }

  if(result){


    if(currentUserController.isFullDataFetchRqd.value){
      result = isInRange(latA: latA, lonA: lonA, latB: latB, lonB: lonB, minDistance: 0, maxDistance: 10.0*(currentUserController.rangeFactor.value));
    }else{
      result = isInRange(latA: latA, lonA: lonA, latB: latB, lonB: lonB, minDistance: 0, maxDistance: 10.0);
    }
    // log("----------my location ${currentUserController.currentUserData.value!.tellUsAboutYourself.location}-----InisInRange -----$result  ----User Name ${user.tellUsAboutYourself.fullName} ${user.userData.userId}");
    //  if(result) log("${user.userData.userId} : ${user.tellUsAboutYourself.location}");
  }

  // log("------userid - ${user.userData.userId}----01--result OTHER = genders.contains(userGender) $result------------>-----------------------");
  return result;

}