import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/common/common_method.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/features/tell_us_about_yourself/repository/tell_me_about_ur_repository.dart';

import '../../../core/routes/route_constant.dart';
import '../../../core/snackBar/mySncakBar.dart';

class TellMeAboutUrController extends GetxController {
  static TellMeAboutUrController get instance => Get.find();

  // Form fields
  var fullName = ''.obs;
  var dayOfBirth = ''.obs;
  var monthOfBirth = ''.obs;
  var yearOfBirth = ''.obs;
  var gender = ''.obs;
  var bio = ''.obs;
  var location = 'Location'.obs;

  var latitude = ''.obs;
  var longitude = ''.obs;

  var personalImages = <String>[].obs; // Store image paths

  var selectedServiceTypes = <String>[].obs;

  // Form validation key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Error messages for validation
  var fullNameError = ''.obs;
  var bioError = ''.obs;
  // var dobError = ''.obs;
  var dayError = ''.obs;
  var monthError = ''.obs;
  var yearError = ''.obs;
  var locationError = ''.obs;

  RxBool isSaved = false.obs;
  RxBool isInitialized = false.obs;
  RxBool isLocationLoading = false.obs;


  TextEditingController fullNameController = TextEditingController();

  // Firebase Auth instance to get current user's UID
  final TellUsAboutYourselfRepository _repository =
      TellUsAboutYourselfRepository();

  // Validation logic
  bool validateFullName() {
    final regex = RegExp(r'^[a-zA-Z\s]+$');
    if (fullName.value.trim().isEmpty) {
      fullNameError.value = 'Full name is required';
      return false;
    } else if (fullName.value.trim().length < 3) {
      fullNameError.value = 'Full name must be at least 3 characters long';
      return false;
    } else if (!regex.hasMatch(fullName.value.trim())) {
      fullNameError.value = 'Full name must only contain alphabets and spaces';
      return false;
    }
    fullNameError.value = '';
    return true;
  }

  bool validateBio() {
    if (bio.value.trim().isEmpty) {
      bioError.value = 'Bio is required';
      return false;
    } else if (bio.value.trim().length < 10) {
      bioError.value = 'Bio must be at least 10 characters long';
      return false;
    }
    bioError.value = '';
    return true;
  }

  bool validateDOB() {
    // print("----------------------------------");
    // bool val = dayOfBirth.value.isEmpty ||
    //     monthOfBirth.value.isEmpty ||
    //     yearOfBirth.value.isEmpty;
    // print("$dayOfBirth $monthOfBirth $yearOfBirth");
    // print("------------- $val---------------------");
    //
    // if (dayOfBirth.value.isEmpty ||
    //     monthOfBirth.value.isEmpty ||
    //     yearOfBirth.value.isEmpty) {
    //     dayError.value = 'Invalid DOB';
    //     return false;
    // }
    //
    // int? day = int.tryParse(dayOfBirth.value);
    // int? month = int.tryParse(monthOfBirth.value);
    // int? year = int.tryParse(yearOfBirth.value);
    //
    // if (day == null || month == null || year == null) {
    //   dayError.value = 'Invalid Date of Birth';
    //   return false;
    // }
    //
    // if (day < 1 || day > 31) {
    //   dayError.value = 'Day must be between 1 and 31';
    //   return false;
    // }
    // if (month < 1 || month > 12) {
    //   monthError.value = 'Month must be between 1 and 12';
    //   return false;
    // }
    // if (year < 1900 || year > DateTime
    //     .now()
    //     .year) {
    //   yearError.value = 'Enter a valid year';
    //   return false;
    // }
    //
    // dayError.value = '';
    // monthError.value = '';
    // yearError.value = '';
    return true;
  }

  bool validateLocation() {
    if (location.value.trim().isEmpty || location.value == "Location") {
      locationError.value = 'Location is required';
      return false;
    }
    locationError.value = '';
    return true;
  }

  // Methods to update fields
  void updateFullName(String name) {
    fullName.value = name;

    print("-----fullname--- $fullName");
    validateFullName();
  }

  void updateGender(String selectedGender) {
    gender.value = selectedGender;
  }

  // Method to update location, latitude, and longitude
  void updateLocation({
    required String locality,
    required String city,
    required String lat,
    required String lng,
  }) {
    location.value = "$locality";
    latitude.value = lat;
    longitude.value = lng;

    // log('----------ff----------- ${location.value}');
  }

  void updateBio(String bioText) {
    bio.value = bioText;
    validateBio();
  }

  void updateDayOfBirth(String day) {
    if (day.length <= 2 && int.parse(day) <= 31) {
      dayOfBirth.value = day;
    }
  }

  void updateMonthOfBirth(String month) {
    if (month.length <= 2 && int.parse(month) <= 12) {
      monthOfBirth.value = month;
    }
  }

  void updateYearOfBirth(String year) {
    if (year.length == 4 && int.parse(year) <= DateTime.now().year) {
      yearOfBirth.value = year;
    }
  }

  void toggleServiceType(String type) {
    if (selectedServiceTypes.contains(type)) {
      selectedServiceTypes.remove(type);
    } else {
      selectedServiceTypes.add(type);
    }
  }

  var services = [
    {'title': 'Skin Care', 'icon': AppImage.skin_care},
    {'title': 'Drawing', 'icon': AppImage.drawing},
    {'title': 'Gardening', 'icon': AppImage.gardening},
    {'title': 'Movie/Web Series', 'icon': AppImage.movie_and_web},
    {'title': 'Photography', 'icon': AppImage.photography},
    {'title': 'Traveling', 'icon': AppImage.traveling},
    {'title': 'Camping', 'icon': AppImage.camping},
    {'title': 'Gym', 'icon': AppImage.gym},
    {'title': 'Writing', 'icon': AppImage.writing},
    {'title': 'Reading', 'icon': AppImage.reading_video_game},
    {'title': 'Cooking', 'icon': AppImage.cooking},
    {'title': 'Video Game', 'icon': AppImage.video_game},
    {'title': 'Trading', 'icon': AppImage.trading},
    {'title': 'Card Game', 'icon': AppImage.card_game},
    {'title': 'Music', 'icon': AppImage.music},
    {'title': 'Socializing', 'icon': AppImage.socializing},
    {'title': 'Shopping', 'icon': AppImage.shoping},
    {'title': 'Dancing', 'icon': AppImage.dancing},
    {'title': 'Board Game', 'icon': AppImage.board_game},
    {'title': 'Long Drive', 'icon': AppImage.long_drive},
    {'title': 'Riding', 'icon': AppImage.riding},
    {'title': 'Fashion', 'icon': AppImage.fashion},
  ].obs;

  // Method to check if the profile is complete
  bool isProfileComplete() {
    // print("---------  1--------- $validateFullName() ----------------");
    // print("---------- 2-------- $validateBio() ----------------");
    // print("---------- 3-------- ${gender.isNotEmpty} ----------------");
    // print("-----------4------- ${location.isNotEmpty} ----------------");
    // print("-----------5------- ${personalImages.isNotEmpty} ----------------");
    // print("-----------6------- ${selectedServiceTypes.isNotEmpty} ----------------");
    //
    var isValidDob = validateDOB();
    // var isValidLocation = validateLocation();
    var ans = validateFullName() &&
        validateBio() &&
        isValidDob &&
        gender.isNotEmpty &&
        // isValidLocation &&
        personalImages.length == 2 &&
        selectedServiceTypes.isNotEmpty;
    isInitialized.value = true;
    return ans;
  }

  void addImage(String imagePath) {
    if (personalImages.length < 2) {
      personalImages.add(imagePath);
    }
  }

  void removeImage(int index) {
    if (index >= 0 && index < personalImages.length) {
      personalImages.removeAt(index);
    }
  }

  // Save user data to Firebase
  Future<void> saveUserDataToFirebase(BuildContext context) async {
    isSaved.value = true;
    if(!validateLocation()){
      MySnackBar.showError(message: "LOCATION REQUIRED", context: context);
      return;
    }
    try {
      // Get the current Firebase user
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      if (personalImages.length != 2) {
        CM.showSnackBar(
            message: 'Please upload exactly 2 images.', context: context);
        return;
      }

      // Upload images and get URLs
      List<String> imageUrls = [];
      for (var i = 0; i < personalImages.length; i++) {
        // print("----------------$imagePath -------------------");
        String imagePath = personalImages[i];
        File imageFile = File(imagePath);
        // print("----------------$imageFile -------------------");

        if (imageFile.existsSync()) {
          // Define a structured file name

          String fileName =
              "userProfilePhotos/${currentUser.uid}/profilePhoto_$i";

          Reference ref = FirebaseStorage.instance.ref().child(fileName);

          // Upload the file and retrieve the download URL
          UploadTask uploadTask = ref.putData(await imageFile.readAsBytes());
          String imageUrl = await uploadTask.then((taskSnapshot) async {
            return await taskSnapshot.ref
                .getDownloadURL()
                .onError((error, stackTrace) {
              print("Error getting download URL: $error");
              return "";
            });
          });

          imageUrls.add(imageUrl);
        } else {
          throw Exception('Image file does not exist: $imagePath');
        }
      }
      print("Saving User Data");
      if (imageUrls.length != 2) {
        throw Exception('Failed to upload one or more images.');
      }
      print("Saving User Data");

      await _repository.saveUserData(
        uid: currentUser.uid,
        fullName: fullName.value,
        dayOfBirth: dayOfBirth.value,
        monthOfBirth: monthOfBirth.value,
        yearOfBirth: yearOfBirth.value,
        gender: gender.value,
        bio: bio.value,
        location: location.value,
        latitude: latitude.value.isEmpty ? "0": latitude.value,
        longitude: longitude.value.isEmpty ? "0": longitude.value,
        personalImages: imageUrls,
        selectedServiceTypes: selectedServiceTypes,
        isSaved: isSaved.value,
      );

      CM.showSnackBar(
          message: 'User data saved successfully!', context: context);
      context.pushNamed(RouteConstants.upload_your_profile_picture_screen);
    } catch (e, stackTrace) {
      print('Error saving user data and stackTrace: $e $stackTrace');
      print("StackTrace --> $stackTrace");
      CM.showSnackBar(message: 'Error ${e.toString()}', context: context);
    } finally {
      isSaved.value = false;
    }
  }

// Usage Example in Widgets:
// Use Obx() to listen to changes in the controller fields and display validation messages.
// For example, to show an error message under the Full Name text field, use:
// Obx(() => Text(controller.fullNameError.value, style: TextStyle(color: Colors.red)))
}
