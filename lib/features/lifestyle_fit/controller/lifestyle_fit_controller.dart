import 'package:get/get.dart';

class LifestyleFitController extends GetxController {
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
