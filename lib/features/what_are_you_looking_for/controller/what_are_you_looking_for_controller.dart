import 'package:get/get.dart';

class WhatAreYouLookingForController extends GetxController {
  var selectedOption = ''.obs;

  void updateSelection(String option) {
    selectedOption.value = option;
  }
}
