import 'package:get/get.dart';
import '../what_are_you_looking_repository/what_are_you_looking_repository.dart';

class WhatAreYouLookingForController extends GetxController {
  var selectedOption = ''.obs;
  final WhatAreYouLookingForRepository _repository = WhatAreYouLookingForRepository();

  void updateSelection(String option) {
    selectedOption.value = option;
  }

  Future<void> saveWhatAreYouLookingFor() async {
    if (selectedOption.value.isEmpty) {
      throw Exception('Please select an option before proceeding');
    }
    await _repository.saveWhatAreYouLookingFor(selectedOption.value);
  }
}
