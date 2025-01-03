import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import '../../../core/common/common_method.dart';
import '../what_are_you_looking_repository/what_are_you_looking_repository.dart';

class WhatAreYouLookingForController extends GetxController {
  var selectedOption = ''.obs;
  var isSaved = false.obs;
  var hasFlat = false.obs;
  var isRegistered = false.obs;
  var isInitialised = false.obs;
  final WhatAreYouLookingForRepository _repository =
      WhatAreYouLookingForRepository();

  void updateSelection(String option) {
    selectedOption.value = option;
  }

  void updateHasFlat(bool value) {
    hasFlat.value = value;
  }

  void updateIsRegistered(bool value) {
    isRegistered.value = value;
  }

  Future<void> saveWhatAreYouLookingFor(BuildContext context) async {
    if (selectedOption.value.isEmpty) {
      MySnackBar.showError(
          message: "Please select an option before proceeding",
          context: context);
      return;
    }
    try {
      isSaved.value = true;
      var isRegistered = selectedOption.value == 'Flat' ? true : false;
      print('isRegistered: $isRegistered');
      await _repository.saveWhatAreYouLookingFor(
          selectedOption.value, hasFlat.value, isRegistered, context);

      // commented by tushar
      // navigation logic
      if (selectedOption.value == 'Flat') {
        context.pushNamed(RouteConstants.room_preference_screen);
      } else if (selectedOption.value == 'Roomie' && hasFlat.value) {
        context.pushNamed(RouteConstants.list_your_flat_screen);
      } else if (selectedOption.value == 'Roomie' && !hasFlat.value) {
        context.pushNamed(RouteConstants.room_preference_screen);
      } else if (selectedOption.value == 'Both') {
        context.pushNamed(RouteConstants.room_preference_screen);
      }
    } catch (e) {
      CM.showSnackBar(
          message: "Failed to save lifestyle data: $e", context: context);
    } finally {
      isSaved.value = false;
    }
  }

  Future<void> updateWhatAreYouLookingFor(BuildContext context) async {
    if (selectedOption.value.isEmpty) {
      MySnackBar.showError(
          message: "Please select an option before proceeding",
          context: context);
      return;
    }
    try {
      isSaved.value = true;
      var isRegistered = selectedOption.value == 'Flat' ? true : false;

      await _repository.saveWhatAreYouLookingFor(
          selectedOption.value, hasFlat.value, isRegistered, context);


      CM.showSnackBar(message: "Save changes successfully", context: context);
    } catch (e) {
      CM.showSnackBar(
          message: "Failed to save lifestyle data: $e", context: context);
    } finally {
      isSaved.value = false;
    }
  }
}
