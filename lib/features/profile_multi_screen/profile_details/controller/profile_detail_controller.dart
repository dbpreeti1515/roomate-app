// import 'package:get/get.dart';
// import 'package:roomate/core/constant/app_images.dart';
//
// class ProfileDetailController extends GetxController {
//   // Form fields
//   var fullName = ''.obs;
//   var dateOfBirth = DateTime.now().obs;
//   var gender = ''.obs;
//   var bio = ''.obs;
//   var location = ''.obs;
//   var personalImages = <String>[].obs; // Store image paths
//
//   var selectedServiceTypes = <String>[].obs;
//
//   // Methods to update fields
//   void updateFullName(String name) {
//     fullName.value = name;
//   }
//
//   void updateGender(String selectedGender) {
//     gender.value = selectedGender;
//   }
//
//   void updateBio(String bioText) {
//     bio.value = bioText;
//   }
//
//   void updateLocation(String loc) {
//     location.value = loc;
//   }
//
//   void addImage(String imagePath) {
//     if (personalImages.length < 2) {
//       personalImages.add(imagePath);
//     }
//   }
//
//   void toggleServiceType(String type) {
//     if (selectedServiceTypes.contains(type)) {
//       selectedServiceTypes.remove(type);
//     } else {
//       selectedServiceTypes.add(type);
//     }
//   }
//
//    var services = [
//     {'title': 'Skin Care', 'icon': AppImage.skin_care},
//     {'title': 'Drawing', 'icon': AppImage.drawing},
//     {'title': 'Gardening', 'icon': AppImage.gardening},
//     {'title': 'Movie/Web Series', 'icon': AppImage.movie_and_web},
//     {'title': 'Photography', 'icon': AppImage.photography},
//     {'title': 'Traveling', 'icon': AppImage.traveling},
//     {'title': 'Camping', 'icon': AppImage.camping},
//     {'title': 'Gym', 'icon': AppImage.gym},
//     {'title': 'Writing', 'icon': AppImage.reading_video_game},
//     {'title': 'Reading', 'icon': AppImage.reading_video_game},
//     {'title': 'cooking', 'icon': AppImage.cooking},
//     {'title': ' Video Game', 'icon': AppImage.reading_video_game},
//     {'title': 'Trading', 'icon': AppImage.trading},
//     {'title': 'Card Game', 'icon': AppImage.card_game},
//     {'title': 'Music', 'icon': AppImage.music},
//     {'title': 'Socializing', 'icon': AppImage.socializing},
//     {'title': 'Shoping', 'icon': AppImage.shoping},
//     {'title': 'Dancing', 'icon': AppImage.dancing},
//     {'title': 'Board Game', 'icon': AppImage.board_game},
//     {'title': 'Long Drive', 'icon': AppImage.long_drive},
//     {'title': 'Riding', 'icon': AppImage.riding},
//     {'title': 'Fashion', 'icon': AppImage.fashion},
//     // {'title': 'Carpenter', 'icon': AppSvg.carpenter},
//     // {'title': 'CCTV/Satellite/Alarms', 'icon': AppSvg.cctv},
//     // {'title': 'Cleaner', 'icon': AppSvg.clean},
//     // {'title': 'Curtains', 'icon': AppSvg.curtains},
//     // {'title': 'Mobility Service', 'icon': AppSvg.mobilityService},
//     // {'title': 'Drainage Specialist', 'icon': AppSvg.drainageSpecialist},
//     // {'title': 'Driveway', 'icon': AppSvg.driveway},
//     // {'title': 'Electrician', 'icon': AppSvg.electrician},
//     // {'title': 'Electrical Installation', 'icon': AppSvg.electricalInstallation},
//     // {'title': 'Energy Efficiency', 'icon': AppSvg.energyEfficiency},
//     // {'title': 'Fire Systems', 'icon': AppSvg.fireSystem},
//     // {'title': 'Flooring', 'icon': AppSvg.flooring},
//     // {'title': 'Future Assembly', 'icon': AppSvg.futureAssembly},
//     // {'title': 'Gardener', 'icon': AppSvg.gardening},
//     // {
//     //   'title': 'Installation & Maintenance',
//     //   'icon': AppSvg.installationMaintainence
//     // },
//     // {'title': 'Handyman', 'icon': AppSvg.handyman},
//     // {'title': 'Heat Pump', 'icon': AppSvg.heatPump},
//     // {'title': 'Heating', 'icon': AppSvg.heating},
//     // {'title': 'Home Accessibility', 'icon': AppSvg.homeAccessibility},
//     // {'title': 'Home Safety', 'icon': AppSvg.houseSafety},
//     // {'title': 'Interior Designer', 'icon': AppSvg.interiorDesigner},
//     // {'title': 'Kitchen Specialist', 'icon': AppSvg.kitchenSpecialist},
//     // {'title': 'Locksmith', 'icon': AppSvg.locksmith},
//     // {'title': 'Loft Conversion Specialist', 'icon': AppSvg.loftConversion},
//     // {'title': 'Metal Fabricator', 'icon': AppSvg.metalFabricator},
//     // {'title': 'Packers & Movers', 'icon': AppSvg.packersMovers},
//     // {'title': 'Painting', 'icon': AppSvg.painter},
//     // {'title': 'Personal Security', 'icon': AppSvg.personalSecurity},
//     // {'title': 'Pest Control', 'icon': AppSvg.pestControl},
//
//   ].obs;
//
//
//
//
//
//
//
//
// }

import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:roomate/core/common/common_method.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:roomate/features/tell_us_about_yourself/repository/tell_me_about_ur_repository.dart';

import '../../../../core/common/controller/current_user_controller.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../data/firebase/firebase_storage/firebase_storage_setup.dart';
import '../view/widget/profile_updated_dialog.dart';

class ProfileDetailController extends GetxController {
  static ProfileDetailController get instance => Get.find();
  // Form fields
  // var fullName = ''.obs;
  var dayOfBirth = ''.obs;
  var monthOfBirth = ''.obs;
  var yearOfBirth = ''.obs;
  var gender = ''.obs;
  var bio = ''.obs;
  var location = 'Location'.obs;

  var latitude = ''.obs;
  var longitude = ''.obs;

  var personalImages = <String>[].obs; // Store image paths
  var personalImagesUrls = <String>[].obs; // Store image paths

  var selectedServiceTypes = <String>[].obs;

  // Form validation key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  RxBool isInitialised = false.obs;

  // Error messages for validation
  var fullNameError = ''.obs;
  var bioError = ''.obs;
  // var dobError = ''.obs;
  var dayError = ''.obs;
  var monthError = ''.obs;
  var yearError = ''.obs;

  RxBool isSaved = false.obs;

  TextEditingController fullNameController = TextEditingController();

  // Firebase Auth instance to get current user's UID
  final TellUsAboutYourselfRepository _repository =
      TellUsAboutYourselfRepository();
  final currentUserController = Get.put(CurrentUserController());

  // Validation logic
  bool validateFullName() {
    final regex = RegExp(r'^[a-zA-Z\s]+$');
    if (fullNameController.text.trim().isEmpty) {
      fullNameError.value = 'Full name is required';
      return false;
    } else if (fullNameController.text.trim().length < 3) {
      fullNameError.value = 'Full name must be at least 3 characters long';
      return false;
    } else if (!regex.hasMatch(fullNameController.text.trim())) {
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
    print("----------------------------------");
    bool val = dayOfBirth.value.isEmpty ||
        monthOfBirth.value.isEmpty ||
        yearOfBirth.value.isEmpty;
    print("$dayOfBirth $monthOfBirth $yearOfBirth");
    print("------------- $val---------------------");

    if (dayOfBirth.value.isEmpty ||
        monthOfBirth.value.isEmpty ||
        yearOfBirth.value.isEmpty) {
      dayError.value = 'Invalid DOB';
      return false;
    }

    int? day = int.tryParse(dayOfBirth.value);
    int? month = int.tryParse(monthOfBirth.value);
    int? year = int.tryParse(yearOfBirth.value);

    if (day == null || month == null || year == null) {
      dayError.value = 'Invalid Date of Birth';
      return false;
    }

    if (day < 1 || day > 31) {
      dayError.value = 'Day must be between 1 and 31';
      return false;
    }
    if (month < 1 || month > 12) {
      monthError.value = 'Month must be between 1 and 12';
      return false;
    }
    if (year < 1900 || year > DateTime.now().year) {
      yearError.value = 'Enter a valid year';
      return false;
    }

    dayError.value = '';
    monthError.value = '';
    yearError.value = '';
    return true;
  }

  // Methods to update fields
  void updateFullName(String name) {
    fullNameController.text = name;
    validateFullName();
  }

  void updateGender(String selectedGender) {
    gender.value = selectedGender;
  }

  void updateBio(String bioText) {
    bio.value = bioText;
    validateBio();
  }

  // void updateLocation(String loc) {
  //   location.value = loc;
  // }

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

  void updateDayOfBirth(String day) {
    if (day.isNotEmpty && int.tryParse(day) != null && int.parse(day) <= 31) {
      dayOfBirth.value = day;
    }
  }

  void updateMonthOfBirth(String month) {
    if (month.isNotEmpty &&
        int.tryParse(month) != null &&
        int.parse(month) <= 12) {
      monthOfBirth.value = month;
    }
  }

  void updateYearOfBirth(String year) {
    if (year.isNotEmpty && int.tryParse(year) != null && year.length == 4) {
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
    {'title': 'Skin Care', 'icon': AppImage.skin_care, 'selected': false},
    {'title': 'Drawing', 'icon': AppImage.drawing, 'selected': false},
    {'title': 'Gardening', 'icon': AppImage.gardening, 'selected': false},
    {
      'title': 'Movie/Web Series',
      'icon': AppImage.movie_and_web,
      'selected': false
    },
    {'title': 'Photography', 'icon': AppImage.photography, 'selected': false},
    {'title': 'Traveling', 'icon': AppImage.traveling, 'selected': false},
    {'title': 'Camping', 'icon': AppImage.camping, 'selected': false},
    {'title': 'Gym', 'icon': AppImage.gym, 'selected': false},
    {'title': 'Writing', 'icon': AppImage.writing, 'selected': false},
    {
      'title': 'Reading',
      'icon': AppImage.reading_video_game,
      'selected': false
    },
    {'title': 'Cooking', 'icon': AppImage.cooking, 'selected': false},
    {'title': 'Video Game', 'icon': AppImage.video_game, 'selected': false},
    {'title': 'Trading', 'icon': AppImage.trading, 'selected': false},
    {'title': 'Card Game', 'icon': AppImage.card_game, 'selected': false},
    {'title': 'Music', 'icon': AppImage.music, 'selected': false},
    {'title': 'Socializing', 'icon': AppImage.socializing, 'selected': false},
    {'title': 'Shopping', 'icon': AppImage.shoping, 'selected': false},
    {'title': 'Dancing', 'icon': AppImage.dancing, 'selected': false},
    {'title': 'Board Game', 'icon': AppImage.board_game, 'selected': false},
    {'title': 'Long Drive', 'icon': AppImage.long_drive, 'selected': false},
    {'title': 'Riding', 'icon': AppImage.riding, 'selected': false},
    {'title': 'Fashion', 'icon': AppImage.fashion, 'selected': false},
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

    return validateFullName() &&
        validateBio() &&
        validateDOB() &&
        gender.isNotEmpty &&
        // location.isNotEmpty &&
        (personalImages.length == 2 || personalImagesUrls.length == 2) &&
        selectedServiceTypes.isNotEmpty;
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
    try {
      if(fullNameController.text.isEmpty){
        fullNameError.value = 'Full name is required';
        isSaved.value = false;
        return;
      }
      // Get the current Firebase user
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        MySnackBar.showError(
            message: "User not authenticated", context: context);
        print("User is not authenticated");
        return;
      }

      await currentUser.getIdToken(true);

      print("~~~~~~~~~ User token refreshed, now uploading...");

      if (personalImages.length != 2 && personalImagesUrls.isEmpty) {
        CM.showSnackBar(
            message: 'Please upload exactly 2 images.', context: context);
        return;
      }
      List<String> imageUrls = [];
      if (personalImagesUrls.length == 2) {
        await _repository.saveUserDataProfileUpdate(
            uid: currentUser.uid,
            fullName: fullNameController.text,
            dayOfBirth: dayOfBirth.value,
            monthOfBirth: monthOfBirth.value,
            yearOfBirth: yearOfBirth.value,
            gender: gender.value,
            bio: bio.value,
            location: location.value,
            latitude: latitude.value,
            longitude: longitude.value,
            personalImages: imageUrls,
            personalImagesUrls: personalImagesUrls,
            selectedServiceTypes: selectedServiceTypes,
            isSaved: isSaved.value);
        isSaved.value = false;
        showProfileUpdatedDialog(context, "Profile Updated !",
            "Your profile details have been successfully updated.");
        return;
      }

      // Upload images and get URLs

      for (var i = 0; i < personalImages.length; i++) {
        // print("----------------$imagePath -------------------");
        String imagePath = personalImages[i];
        File imageFile = File(imagePath);
        // print("----------------$imageFile -------------------");

        if (await imageFile.exists()) {
          String fileName =
              "userProfilePhotos/${currentUser.uid}/profilePhoto_$i";
          Reference ref = FirebaseStorage.instance.ref().child(fileName);

          // Upload the file and retrieve the download URL
          UploadTask uploadTask = ref.putFile(imageFile);
          String imageUrl = await uploadTask.then((taskSnapshot) async {
            return await taskSnapshot.ref.getDownloadURL();
          });

          imageUrls.add(imageUrl);
        } else {
          MySnackBar.showError(title: "Error", message: 'Image file does not exist: $imagePath' , context: context);
          return;
        }
      }

      if (imageUrls.length != 2) {
        throw Exception('Failed to upload one or more images.');
      }

      await _repository.saveUserDataProfileUpdate(
          uid: currentUser.uid,
          fullName: fullNameController.text.isNotEmpty ?fullNameController.text : "User" ,
          dayOfBirth: dayOfBirth.value,
          monthOfBirth: monthOfBirth.value,
          yearOfBirth: yearOfBirth.value,
          gender: gender.value,
          bio: bio.value,
          location: location.value,
          latitude: latitude.value,
          longitude: longitude.value,
          personalImages: imageUrls,
          personalImagesUrls: personalImagesUrls,
          selectedServiceTypes: selectedServiceTypes,
          isSaved: isSaved.value);

      showProfileUpdatedDialog(context, "Profile Updated !",
          "Your profile details have been successfully updated.");
    } catch (e, s) {
      print('Error saving user data: $e $s');
      CM.showSnackBar(message: 'Error ${e.toString()}', context: context);
    } finally {
      print("-------finally chal gaya ");//
      await currentUserController.fetchUserDataUid(context);
      isSaved.value = false;
    }
  }

// Usage Example in Widgets:
// Use Obx() to listen to changes in the controller fields and display validation messages.
// For example, to show an error message under the Full Name text field, use:
// Obx(() => Text(controller.fullNameError.value, style: TextStyle(color: Colors.red)))
}
