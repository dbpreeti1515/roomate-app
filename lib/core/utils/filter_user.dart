import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../data/models/overrall_model.dart';
import '../../features/explore/widget/filter_explore_widget.dart';
import 'calculate_age.dart';

bool filteredUser({required OverallModel user}) {

  late FilterExploreController filterController = Get.put(FilterExploreController());

  // print("----------01-- $minRent $maxRent------ $minAge   $maxAge $male------ $female ------------>-----------");
  // print("----------02-- $nonBinary ${genders.toString()}------ ${interests.toString()} ----------->-----------");

  int minRent = filterController.rentMinController.value.text == '' ? 0 : int.parse(filterController.rentMinController.value.text);
  int maxRent = filterController.rentMaxController.value.text == '' ? 0 : int.parse(filterController.rentMaxController.value.text);
  int minArea = filterController.locationMinController.value.text == '' ? 0 : int.parse(filterController.locationMinController.value.text);
  int maxArea = filterController.locationMaxController.value.text == '' ? 0 : int.parse(filterController.locationMinController.value.text);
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



  int userAge = int.parse(calculateAge(int.parse(user.tellUsAboutYourself.dayOfBirth),int.parse(user.tellUsAboutYourself.monthOfBirth),int.parse(user.tellUsAboutYourself.yearOfBirth)));
  String location = user.tellUsAboutYourself.location;
  int rent = int.parse(user.listYourFlat.rentPerPerson);
  String userGender = user.tellUsAboutYourself.gender;
  List<String> userInterests = user.tellUsAboutYourself.selectedServiceTypes;

  print("----------01--minRent $minRent rent $rent maxRent $maxRent------ minAge $minAge userAge $userAge  maxAge $maxAge ------------>-----------------------");
  print("----------02--male $male------ female $female nonBinary $nonBinary genders ${genders.toString()}------interests ${interests.toString()} ---------");
  print("----------02--rent>= minRent ${rent>= minRent } rent <= maxRent ${rent <= maxRent}---------");
  print("----------02--userAge >= minAge ${userAge >= minAge } userAge <= maxAge ${userAge <= maxAge}---------");
  print("----------02--genders.contains(userGender) ${genders.contains(userGender) }  rent <= maxRent ${rent <= maxRent}---------");
  bool result = false ;
  if(minRent != 0 && maxRent != 20000 ) {
    result = rent>= minRent && rent <= maxRent  ;
  }
  // print("----------01-- $minRent $maxRent------ $result ----------->----------");
  if(result &&  minAge != 0 && maxAge != 0){
    result = userAge >= minAge && userAge <= maxAge  ;
  }
  // print("----------02-- $minAge $maxAge------ $result ----------->----------");
  if(result && genders.isNotEmpty ){
    result = genders.contains(userGender)  ;
  }
  // print("----------03----${genders.toString()}---- $result -----------.>----------");
  if(result && interests.isNotEmpty){
    for(String e in interests){
      bool checker =  userInterests.contains(e);
      if(checker == false){
        result =  false;
        break;
      }
    }
  }
  // print("----------04----${interests.toString()}---- $result-------------.>--------");

  return result;

}