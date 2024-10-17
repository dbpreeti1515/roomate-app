import 'package:get/get.dart';

class RoomiePreferenceController extends GetxController {
  // RxList for multiple checkbox selections
  var lookingFor = <String>[].obs;

  // Use RxString for reactive values
  var drinking = ''.obs;
  var smoking = ''.obs;
  var diet = ''.obs;
  var cleanliness = ''.obs;
  var outgoingness = ''.obs;
  var relationshipStatus = ''.obs;
  var musicLover = ''.obs;
  var sleepingSchedule = ''.obs;
  var spendingHabits = ''.obs;

  // Methods to update selected values
  void updateLookingFor(String value) {
    if (lookingFor.contains(value)) {
      lookingFor.remove(value);
    } else {
      lookingFor.add(value);
    }
  }

  void updateDrinking(String value) {
    drinking.value = value;
  }

  void updateSmoking(String value) {
    smoking.value = value;
  }

  void updateDiet(String value) {
    diet.value = value;
  }

  void updateCleanliness(String value) {
    cleanliness.value = value;
  }

  void updateOutgoingness(String value) {
    outgoingness.value = value;
  }

  void updateRelationshipStatus(String value) {
    relationshipStatus.value = value;
  }

  void updateMusicLover(String value) {
    musicLover.value = value;
  }

  void updatesleepingSchedule(String value) {
    sleepingSchedule.value = value;
  }

  void updatespendingHabits(String value) {
    spendingHabits.value = value;
  }
}
