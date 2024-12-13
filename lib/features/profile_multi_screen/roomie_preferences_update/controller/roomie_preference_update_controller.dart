import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import '../../../roomie_preference/repo/roomie_preference_repository.dart';


class RoomiePreferenceUpdateController extends GetxController {
  final RoomiePreferenceRepository repository = RoomiePreferenceRepository();

  // RxList for multiple checkbox selections
  var lookingFor = <String>[].obs;
  // Use RxString for reactive values
  var drinking = ''.obs;

  var minAgeValue = TextEditingController();
  var maxAgeValue = TextEditingController();
  var smoking = ''.obs;
  var diet = ''.obs;
  var cleanliness = ''.obs;
  var outgoingness = ''.obs;
  var relationshipStatus = ''.obs;
  var musicLover = ''.obs;
  var sleepingSchedule = ''.obs;
  var spendingHabits = ''.obs;
  var isSaved = false.obs;
  var isInitialised = false.obs;

  void updateMinValue(String minValue) {
    if (minValue.length <= 2) {
      minAgeValue.text = minValue;
    }
  }

  void updateMaxValue(String maxValue) {
    if (maxValue.length <= 2) {
      maxAgeValue.text = maxValue;
    }
  }

  // Validation function
  bool validatePreferredAge() {
    final minAge = int.tryParse(minAgeValue.text) ?? 0;
    final maxAge = int.tryParse(maxAgeValue.text) ?? 0;

    if (minAge < 13 || maxAge > 99 || minAge > maxAge) {
      return false;
    }

    return true;
  }

  // Validation function
  bool validateForm() {

    return validatePreferredAge() && lookingFor.isNotEmpty &&
        drinking.isNotEmpty &&
        smoking.isNotEmpty &&
        diet.isNotEmpty &&
        cleanliness.isNotEmpty &&
        outgoingness.isNotEmpty &&
        relationshipStatus.isNotEmpty &&
        musicLover.isNotEmpty &&
        sleepingSchedule.isNotEmpty &&
        spendingHabits.isNotEmpty;
  }

  // Method to save preferences to Firestore
  Future<void> savePreferences(BuildContext context,) async {
    isSaved.value =true;
    if (!validatePreferredAge()) {
      MySnackBar.showError(message: "Please enter valid preferred age ", context: context);

      isSaved.value = false;
      return;
    }
    if (!validateForm()) {
      MySnackBar.showError(message: "Please fill all the fields", context: context);
      // print("---------------------------------------------");
      isSaved.value =false;
      return;
    }

    final preferences = {
      "lookingFor": lookingFor,
      "minPreferredValue": minAgeValue.text,
      "maxPreferredValue": maxAgeValue.text,
      "drinking": drinking.value,
      "smoking": smoking.value,
      "diet": diet.value,
      "cleanliness": cleanliness.value,
      "outgoingness": outgoingness.value,
      "relationshipStatus": relationshipStatus.value,
      "musicLover": musicLover.value,
      "sleepingSchedule": sleepingSchedule.value,
      "spendingHabits": spendingHabits.value,
    };
    await repository.saveRoomiePreferencesUpdate(preferences: preferences, context: context, isSaved :isSaved);
    isSaved.value =false;
  }

  // Methods to update selected values
  void updateLookingFor(String value) {
    if (lookingFor.contains(value)) {
      lookingFor.remove(value);
    } else {
      lookingFor.add(value);
    }
  }

  void updateDrinking(String value) => drinking.value = value;
  void updateSmoking(String value) => smoking.value = value;
  void updateDiet(String value) => diet.value = value;
  void updateCleanliness(String value) => cleanliness.value = value;
  void updateOutgoingness(String value) => outgoingness.value = value;
  void updateRelationshipStatus(String value) => relationshipStatus.value = value;
  void updateMusicLover(String value) => musicLover.value = value;
  void updatesleepingSchedule(String value) => sleepingSchedule.value = value;
  void updatespendingHabits(String value) => spendingHabits.value = value;

}
