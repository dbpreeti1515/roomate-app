import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';

import '../../../core/common/common_method.dart';
import '../../../core/routes/route_constant.dart';
import '../repo/list_your_flat_repository.dart';

class ListYourFlatController extends GetxController {
  final AuthListYourFlatRepository _repository = AuthListYourFlatRepository();

  var selectedFlatType = ''.obs;
  var flatDescription = ''.obs;
  var rentPerPerson = ''.obs;
  var selectedAmenities = <String>[].obs;
  var personalImages = <String>[].obs;
  RxString personalVideo = 'null'.obs;
  final TextEditingController rentPerPersonController = TextEditingController() ;
  var isReadyToSubmit = false.obs;
  var isSaved = false.obs;

  void updateFlatType(String value) {
    selectedFlatType.value = value;
  }

  void updateIsReadyToSubmit() {
    isReadyToSubmit.value = selectedFlatType.value.isNotEmpty &&
        rentPerPersonController.text.isNotEmpty &&
        selectedAmenities.isNotEmpty ;
    print("----------------------------------------------");
    print(selectedFlatType.value.isNotEmpty);
    print(selectedAmenities.isNotEmpty);

    // print(selectedFlatType.isNotEmpty &&
    // flatDescription.isNotEmpty &&
    // rentPerPersonController.text.isNotEmpty &&
    // selectedAmenities.isNotEmpty );

  }

  void updateFlatDescription(String value) {
    flatDescription.value = value;
  }

  void updateRentPerPerson(String value) {
    rentPerPerson.value = value;
  }

  void toggleAmenity(String amenity) {
    if (selectedAmenities.contains(amenity)) {
      selectedAmenities.remove(amenity);
    } else {
      selectedAmenities.add(amenity);
    }
  }
  void updatePersonalVideo(String value) {
    personalVideo.value = value;
  }


  Future<void> saveFlatData(BuildContext context) async {
    isSaved.value = true;
    try {
      if (!isReadyToSubmit.value) {
        return MySnackBar.showError(message : 'Please complete all fields before submitting.', context : context);
      }

      await _repository.saveFlatData(
        flatType: selectedFlatType.value,
        flatDescription: flatDescription.value,
        rentPerPerson: rentPerPersonController.text,
        selectedAmenities: selectedAmenities,
        personalImages: personalImages,
        personalVideo: personalVideo.value,
      );

      CM.showSnackBar(message: 'Flat data saved successfully!', context: context);
      context.pushNamed(RouteConstants.room_preference_screen);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally{
      isSaved.value = false;
    }
  }
}
