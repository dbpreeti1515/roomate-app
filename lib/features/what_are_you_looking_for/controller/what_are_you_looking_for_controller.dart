import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import '../../../core/common/common_method.dart';
import '../what_are_you_looking_repository/what_are_you_looking_repository.dart';

class WhatAreYouLookingForController extends GetxController {
  var selectedOption = ''.obs;
  var isSaved = false.obs;
  final WhatAreYouLookingForRepository _repository = WhatAreYouLookingForRepository();

  void updateSelection(String option) {
    selectedOption.value = option;
  }

  Future<void> saveWhatAreYouLookingFor(BuildContext context) async {
    if (selectedOption.value.isEmpty) {
      MySnackBar.showError(message: "Please select an option before proceeding", context: context);
      return;
    }
    try {
      isSaved.value = true;
      await _repository.saveWhatAreYouLookingFor(selectedOption.value, context);
    } catch (e) {
      CM.showSnackBar(message: "Failed to save lifestyle data: $e", context: context);
    }finally{
      isSaved.value = false;
    }
  }


}
