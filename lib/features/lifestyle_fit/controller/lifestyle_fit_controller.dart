import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/common/common_method.dart';
import 'package:roomate/core/components/appbar/inner_app_bar.dart';

import '../../../core/routes/route_constant.dart';
import '../lifestyle_fit_repo/lifestyle_fit_repository.dart';

// class LifestyleFitController extends GetxController {
//   // Use RxString for reactive values
//   var drinking = ''.obs;
//   var smoking = ''.obs;
//   var diet = ''.obs;
//   var cleanliness = ''.obs;
//   var outgoingness = ''.obs;
//   var relationshipStatus = ''.obs;
//   var musicLover = ''.obs;
//   var sleepingSchedule = ''.obs;
//   var spendingHabits = ''.obs;
//   final LifestyleFitRepository _repository = LifestyleFitRepository();
//
//   // Methods to update selected values
//   void updateDrinking(String value) {
//     drinking.value = value;
//   }
//
//   void updateSmoking(String value) {
//     smoking.value = value;
//   }
//
//   void updateDiet(String value) {
//     diet.value = value;
//   }
//
//   void updateCleanliness(String value) {
//     cleanliness.value = value;
//   }
//
//   void updateOutgoingness(String value) {
//     outgoingness.value = value;
//   }
//
//   void updateRelationshipStatus(String value) {
//     relationshipStatus.value = value;
//   }
//
//   void updateMusicLover(String value) {
//     musicLover.value = value;
//   }
//   void updatesleepingSchedule(String value) {
//     sleepingSchedule.value = value;
//   }
//   void updatespendingHabits(String value) {
//     spendingHabits.value = value;
//   }
//
//   Future<void> saveLifestyleData(BuildContext context) async {
//     try {
//       await _repository.saveLifestyleData(
//         drinking: drinking.value,
//         smoking: smoking.value,
//         diet: diet.value,
//         cleanliness: cleanliness.value,
//         outgoingness: outgoingness.value,
//         relationshipStatus: relationshipStatus.value,
//         musicLover: musicLover.value,
//         sleepingSchedule: sleepingSchedule.value,
//         spendingHabits: spendingHabits.value,
//       );
//       CM.showSnackBar(message : "Lifestyle data saved successfully!", context:  context);
//     } catch (e) {
//       CM.showSnackBar(message : "Failed to save lifestyle data: $e", context:  context);
//     }
//   }
// }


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

  var isSaved = false.obs;

  final LifestyleFitRepository _repository = LifestyleFitRepository();

  // Methods to update selected values
  void updateDrinking(String value) => drinking.value = value;
  void updateSmoking(String value) => smoking.value = value;
  void updateDiet(String value) => diet.value = value;
  void updateCleanliness(String value) => cleanliness.value = value;
  void updateOutgoingness(String value) => outgoingness.value = value;
  void updateRelationshipStatus(String value) => relationshipStatus.value = value;
  void updateMusicLover(String value) => musicLover.value = value;
  void updatesleepingSchedule(String value) => sleepingSchedule.value = value;
  void updatespendingHabits(String value) => spendingHabits.value = value;

  // Check if all fields are filled
  bool get isFormComplete {
    return drinking.isNotEmpty &&
        smoking.isNotEmpty &&
        diet.isNotEmpty &&
        cleanliness.isNotEmpty &&
        outgoingness.isNotEmpty &&
        relationshipStatus.isNotEmpty &&
        musicLover.isNotEmpty &&
        sleepingSchedule.isNotEmpty &&
        spendingHabits.isNotEmpty;
  }

  Future<void> saveLifestyleData(BuildContext context) async {
    try {
      isSaved.value = true;
      await _repository.saveLifestyleData(
        drinking: drinking.value,
        smoking: smoking.value,
        diet: diet.value,
        cleanliness: cleanliness.value,
        outgoingness: outgoingness.value,
        relationshipStatus: relationshipStatus.value,
        musicLover: musicLover.value,
        sleepingSchedule: sleepingSchedule.value,
        spendingHabits: spendingHabits.value,
        isSaved: isSaved.value,
        context: context
      );
      CM.showSnackBar(message: "Lifestyle data saved successfully!", context: context);

      // context.pushNamed(RouteConstants.what_are_you_looking_for_screen);


    } catch (e) {
      CM.showSnackBar(message: "Failed to save lifestyle data: $e", context: context);
    }finally{
      isSaved.value = false;
    }
  }

}