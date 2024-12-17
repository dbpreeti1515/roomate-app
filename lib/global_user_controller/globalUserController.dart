
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:roomate/features/sign_in/view/screen/signin_screen.dart';

import '../commonModals/user_model/matchPreferencesModel.dart';
import '../commonModals/user_model/userModel.dart';
import '../core/snackBar/mySncakBar.dart';
import '../data/models/overrall_model.dart';
import '../repository/userRepository.dart';


class GlobalUserController extends GetxController {
  Rxn<OverallModel> currentUser = Rxn<OverallModel>();
  Rxn<MatchPreferenceModel> matchPreferences = Rxn<MatchPreferenceModel>();
  final UserRepository _userRepository = Get.put(UserRepository());

  @override
  void onInit() {
    super.onInit();
    // loadCurrentUser(context);
    // loadUserMatchPreferences();
  }

  // Fetch the current user and store it
  Future<void> loadCurrentUser(BuildContext context) async {
    try {
      print(
          "______________________*****************////////////////////////////////////////");
      OverallModel? user = await _userRepository.getCurrentUser(context);
      if (user != null) {
        currentUser.value = user; // Set the user data in the reactive variable
        currentUser.refresh();
      } else {
        Get.snackbar('Error', 'Failed to load user.');
      }
    } catch (e) {
      Get.snackbar('Error', 'Error loading user: $e');
    }
  }


  Future loadUserMatchPreferences(BuildContext context) async {
    MatchPreferenceModel? preferences =
    await _userRepository.fetchMatchPreferences(context).then((value) {
      return value;
    }).catchError((e) {
      MySnackBar.showToast(message: e.toString());
      return null;
    });


    matchPreferences.value  = preferences;
    matchPreferences.refresh();
    // if (preferences != null) {
    //   String heightString = preferences.heightFormat;
    //   RegExp regExp = RegExp(r'^(\d+)\s*(\w+)$');
    //   Match? match = regExp.firstMatch(heightString);
    //   if (match != null) {
    //     String heightValue = match.group(1) ?? '';
    //     String heightUnit = match.group(2) ?? '';
    //     height.text = heightValue;
    //     heightFormat.value = heightUnit;
    //   }
    //   print(preferences.heightFormat);
    //   minAgeRange.value = double.parse(preferences.minAgeRange);
    //   maxAgeRange.value = double.parse(preferences.maxAgeRange);
    //   distanceRange.value = double.parse(preferences.distanceRange);
    //   whomToConnectWidth.value = preferences.gender;
    //   whatAreYouSearchingFor.value = preferences.searchingFor;
    //   smoking.value = preferences.smoking;
    //   alcohol.value = preferences.alcohol;
    //   exercise.value = preferences.exercise;
    //   disability.value = preferences.disability;
    //
    //   Get.to(MatchPreferencesScreen(controller: controller));
    // }
    //
    //
    //
    // else {
    //   print('No match preferences found.');
    // }
  }

}


// class GlobalUserController extends GetxController {
//   Rxn<UserModel> currentUser = Rxn<UserModel>();
//   Rxn<MatchPreferenceModel> matchPreferences = Rxn<MatchPreferenceModel>();
//   final UserRepository _userRepository = Get.put(UserRepository());
//
//   @override
//   void onInit() {
//     super.onInit();
//     // loadCurrentUser(context);
//     // loadUserMatchPreferences();
//   }
//
//   // Fetch the current user and store it
//   Future<void> loadCurrentUser(BuildContext context) async {
//     try {
//       print(
//           "______________________*****************////////////////////////////////////////");
//       UserModel? user = await _userRepository.getCurrentUser(context);
//       if (user != null) {
//         currentUser.value = user; // Set the user data in the reactive variable
//         currentUser.refresh();
//       } else {
//         Get.snackbar('Error', 'Failed to load user.');
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Error loading user: $e');
//     }
//   }
//
//
//   Future loadUserMatchPreferences(BuildContext context) async {
//     MatchPreferenceModel? preferences =
//     await _userRepository.fetchMatchPreferences(context).then((value) {
//       return value;
//     }).catchError((e) {
//       MySnackBar.showToast(message: e.toString());
//       return null;
//     });
//
//
//     matchPreferences.value  = preferences;
//     matchPreferences.refresh();
//     // if (preferences != null) {
//     //   String heightString = preferences.heightFormat;
//     //   RegExp regExp = RegExp(r'^(\d+)\s*(\w+)$');
//     //   Match? match = regExp.firstMatch(heightString);
//     //   if (match != null) {
//     //     String heightValue = match.group(1) ?? '';
//     //     String heightUnit = match.group(2) ?? '';
//     //     height.text = heightValue;
//     //     heightFormat.value = heightUnit;
//     //   }
//     //   print(preferences.heightFormat);
//     //   minAgeRange.value = double.parse(preferences.minAgeRange);
//     //   maxAgeRange.value = double.parse(preferences.maxAgeRange);
//     //   distanceRange.value = double.parse(preferences.distanceRange);
//     //   whomToConnectWidth.value = preferences.gender;
//     //   whatAreYouSearchingFor.value = preferences.searchingFor;
//     //   smoking.value = preferences.smoking;
//     //   alcohol.value = preferences.alcohol;
//     //   exercise.value = preferences.exercise;
//     //   disability.value = preferences.disability;
//     //
//     //   Get.to(MatchPreferencesScreen(controller: controller));
//     // }
//     //
//     //
//     //
//     // else {
//     //   print('No match preferences found.');
//     // }
//   }
//
// }
