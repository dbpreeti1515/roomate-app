import 'package:get/get.dart';

class ListYourFlatController extends GetxController {
  var selectedFlatType = ''.obs;
  var flatDescription = ''.obs;
  var rentPerPerson = ''.obs;

  // Dummy list of amenities
  var selectedAmenities = <String>[].obs;

  var personalImages = <String>[].obs;
  var personalVideo = <String>[].obs;

  void updateFlatType(String type) {
    selectedFlatType.value = type;
  }

  void updateFlatDescription(String description) {
    flatDescription.value = description;
  }

  void updateRent(String rent) {
    rentPerPerson.value = rent;
  }

  void toggleAmenity(String amenity) {
    if (selectedAmenities.contains(amenity)) {
      selectedAmenities.remove(amenity);
    } else {
      selectedAmenities.add(amenity);
    }
  }
}
