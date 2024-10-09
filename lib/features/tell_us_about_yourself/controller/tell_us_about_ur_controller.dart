import 'package:get/get.dart';

class TellMeAboutUrController extends GetxController {
  // Form fields
  var fullName = ''.obs;
  var dateOfBirth = DateTime.now().obs;
  var gender = ''.obs;
  var bio = ''.obs;
  var location = ''.obs;
  var personalImages = <String>[].obs; // Store image paths
  var selectedInterests = <String>[].obs;

  // Methods to update fields
  void updateFullName(String name) {
    fullName.value = name;
  }

  void updateGender(String selectedGender) {
    gender.value = selectedGender;
  }

  void updateBio(String bioText) {
    bio.value = bioText;
  }

  void updateLocation(String loc) {
    location.value = loc;
  }

  void addImage(String imagePath) {
    if (personalImages.length < 2) {
      personalImages.add(imagePath);
    }
  }

  void selectInterest(String interest) {
    if (selectedInterests.contains(interest)) {
      selectedInterests.remove(interest);
    } else {
      selectedInterests.add(interest);
    }
  }
}
