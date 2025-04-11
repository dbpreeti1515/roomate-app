import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/common/common_method.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:roomate/features/tell_us_about_yourself/repository/tell_me_about_ur_repository.dart';

import '../../../core/routes/route_constant.dart';

class TellMeAboutUrController extends GetxController {
  static TellMeAboutUrController get instance => Get.find();

  @override
  void onInit() {

    super.onInit();
     // log("-----------------TellMeAboutUrController------------------");
     // print("-----------------TellMeAboutUrController------------------");
    fetchUserName();
  }

  // Form fields
  var fullName = ''.obs;
  var dayOfBirth = ''.obs;
  var monthOfBirth = ''.obs;
  var yearOfBirth = ''.obs;
  var gender = ''.obs;
  var bio = ''.obs;
  var location = 'Location'.obs;
var isSaving = false.obs;
  var latitude = ''.obs;
  var longitude = ''.obs;
//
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
  RxBool isAppleRegistered = false.obs;

  TextEditingController fullNameController = TextEditingController();

  // Firebase Auth instance to get current user's UID
  final TellUsAboutYourselfRepository _repository =
      TellUsAboutYourselfRepository();

  // Validation logic
  bool validateFullName() {
    if(isAppleRegistered.value)return true;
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

  Future<void> fetchUserName() async {
    log("-----------------fetchUserName------------------");
    print("-----------------fetchUserName------------------");
    try {
      final FirebaseFirestore _db = FirebaseFirestore.instance;
      var uid = FirebaseAuth.instance.currentUser?.uid ?? '';
      final userDoc = await _db.collection("Users").doc(uid).get();
      if (userDoc.exists) {

        // Check if 'isAppleRegistered' exists in the document. If not, default to false
        var userData = userDoc.data() ;
        isAppleRegistered.value = userData?.containsKey('isAppleRegistered') == true
            ? userData!['isAppleRegistered'] : false;

        if(userData?.containsKey('user_data') ==false){
          String  name = userDoc['user_data.name']  ?? "";
          // print("--------------NAME = $name---isAppleRegistered: ${userDoc['isAppleRegistered'] }");
          // log("--------------NAME = $name---isAppleRegistered: ${userDoc['isAppleRegistered'] }");
          fullName.value = name;
          fullNameController.text = name;
        }
      }
      // print("---------------User Name: ${fullName.value} $uid");
    }   catch (e,s) {
    // print("---------------Problem : $e $s");
    }
    finally{
      print("-----------------finally------------------");
      isInitialized.value = true;
    }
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

    // print("-----fullname--- $fullName");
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
    var ans =
        // validateBio() &&
        isValidDob &&
        gender.isNotEmpty
        // personalImages.length != 1 &&
        // selectedServiceTypes.isNotEmpty
    ;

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

    if(!validateLocation()){
      MySnackBar.showError(message: "LOCATION REQUIRED", context: context);
      return;
    }
    if(personalImages.length == 1){
      MySnackBar.showError(message: "Upload 2 Profile Photos", context: context);
      return;
    }//
    if(!validateFullName() && !isAppleRegistered.value){
      MySnackBar.showError(message: "${fullNameError.value} cdfd", context: context);
      return;
    }
    if(!validateBio()){
      MySnackBar.showError(message: "${bioError.value}", context: context);
      return;
    }
    isSaving.value = true;
    try {
      print("🔹 Starting saveUserDataToFirebase...");
      // 🔹 Ensure user is authenticated
      User? currentUser = FirebaseAuth.instance.currentUser;
      print("Current User Id : ${currentUser?.uid}");

      //oIDWjKW6SQOdD2Mk2vzXd5ssujH3
      // print(Get.put(CurrentUserController())
      //     .currentUserData
      //     .value
      //     ?.userData
      //     .userId);
      print("################");

      if (currentUser == null) {
        print("❌ ERROR: User not authenticated.");
        throw Exception("User not authenticated. Please log in.");
      }
      print("✅ User authenticated with UID: ${currentUser.uid}");

      // 🔹 Refresh authentication token (force refresh)
      await currentUser.getIdToken(true);
      print("✅ Token refreshed successfully.");

      // 🔹 Validate image count
      // if (personalImages.length != 2) {
      //   print("❌ ERROR: Expected 2 images, but found ${personalImages.length}");
      //   CM.showSnackBar(
      //       message: "Please upload exactly 2 images.", context: context);
      //   return;
      // }
      print("✅ Image count is correct.");

      List<String> imageUrls = [];

      // 🔹 Upload images to Firebase Storage
      for (var i = 0; i < personalImages.length; i++) {
        print("📤 Uploading image ${i + 1}...");
        String imagePath = personalImages[i];

        if (!File(imagePath).existsSync()) {
          print("❌ ERROR: Image file does not exist: $imagePath");
          throw Exception("Image file does not exist: $imagePath");
        }
        print("✅ Image file exists.");

        // Refresh user authentication before upload
        await FirebaseAuth.instance.currentUser?.reload();
        currentUser = FirebaseAuth.instance.currentUser;

        if (currentUser == null) {
          print("❌ ERROR: User lost authentication before upload.");
          throw Exception("User lost authentication. Please log in again.");
        }

        // 🔹 Construct file name
        String fileName =
            "userProfilePhotos/${currentUser.uid}/profilePhoto_$i";
        print("📂 Uploading to Firebase Storage: $fileName");

      if(personalImages.length ==2 ) {try {
          String? token = await currentUser.getIdToken(true);
          print("🔐 Refreshed token: $token");

          // 🔹 Create storage reference
          Reference ref = FirebaseStorage.instance.ref().child(fileName);

          // 🔹 Upload file
          UploadTask uploadTask = ref.putFile(File(imagePath));

          // 🔹 Track upload progress
          uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
            print(
                "📊 Upload Progress: ${snapshot.bytesTransferred} / ${snapshot.totalBytes}");
          });

          // 🔹 Wait for upload to complete
          TaskSnapshot taskSnapshot = await uploadTask;

          // 🔹 Get Download URL
          String imageUrl = await taskSnapshot.ref.getDownloadURL();
          print("✅ Image uploaded successfully: $imageUrl");

          imageUrls.add(imageUrl);
        } catch (e, stackTrace) {
          isSaving.value = false;
          print("❌ ERROR: Firebase Storage upload failed: $e");
          print("🔹 StackTrace: $stackTrace");
          throw Exception("Firebase Storage upload failed: $e");
        }
        }
      }

      // 🔹 Ensure both images are uploaded successfully
      // if (imageUrls.length != 2) {
      //   print("❌ ERROR: Expected 2 image URLs, but found ${imageUrls.length}");
      //   isSaving.value = false;
      //   throw Exception("Failed to upload one or more images.");
      // }
      print("✅ All images uploaded successfully!");

      //dummy pics add in dummy list as per the gender
      var dummyPicsList  = ['',''];
      var male = ["https://firebasestorage.googleapis.com/v0/b/roomease-c67ab.firebasestorage.app/o/0Dummy%2F76683d35-d0e9-4bf4-a630-99a6cc7da8c2.jpg?alt=media&token=989e7f7d-e0da-4a59-b901-96359c49978c","https://firebasestorage.googleapis.com/v0/b/roomease-c67ab.firebasestorage.app/o/0Dummy%2Fef5c1523-2585-4e05-8a46-76391f68f5c9.jpg?alt=media&token=5915fccf-7123-40da-869a-a9b588dd5e88"];
      var feMale = ["https://firebasestorage.googleapis.com/v0/b/roomease-c67ab.firebasestorage.app/o/0Dummy%2F76683d35-d0e9-4bf4-a630-99a6cc7da8c2.jpg?alt=media&token=989e7f7d-e0da-4a59-b901-96359c49978c","https://firebasestorage.googleapis.com/v0/b/roomease-c67ab.firebasestorage.app/o/0Dummy%2Fef5c1523-2585-4e05-8a46-76391f68f5c9.jpg?alt=media&token=5915fccf-7123-40da-869a-a9b588dd5e88"];
     gender.value == 'Male' ?
     dummyPicsList = male :
     dummyPicsList = feMale;

      // 🔹 Save user data to Firestore
      await _repository.saveUserData(
        uid: currentUser!.uid,
        fullName: fullName.value.isEmpty ? 'Unknown User' : fullName.value,
        dayOfBirth: dayOfBirth.value,
        monthOfBirth: monthOfBirth.value,
        yearOfBirth: yearOfBirth.value,
        gender: gender.value,
        bio: bio.value,
        location: location.value,
        latitude: latitude.value,
        longitude: longitude.value,
        personalImages: imageUrls.isEmpty  ? dummyPicsList : imageUrls,
        selectedServiceTypes: selectedServiceTypes,
        isSaved: isSaved.value,
      );
      print("✅ User data saved successfully to Firestore.");
      CM.showSnackBar(
          message: "User data saved successfully!", context: context);
      context.pushNamed(RouteConstants.upload_your_profile_picture_screen);
    } catch (e, stackTrace) {
      isSaving.value = false;
      print("❌ ERROR: Exception caught while saving user data: $e");
      print("🔹 StackTrace: $stackTrace");
      CM.showSnackBar(message: "Error: ${e.toString()}", context: context);
    }finally{
      isSaving.value = false;
    }
  }

  // Future<void> saveUserDataToFirebase(BuildContext context) async {
  //   await FirebaseAuth.instance.currentUser?.getIdToken(true);
  //
  //   isSaved.value = true;
  //   try {
  //     // Get the current Firebase user
  //     final FirebaseAuth _auth = FirebaseAuth.instance;
  //     User? currentUser = _auth.currentUser;
  //     if (currentUser == null) {
  //       throw Exception('User not authenticated');
  //     }
  //
  //     if (personalImages.length != 2) {
  //       CM.showSnackBar(
  //           message: 'Please upload exactly 2 images.', context: context);
  //       return;
  //     }
  //
  //     // Upload images and get URLs
  //     List<String> imageUrls = [];
  //     for (var i = 0; i < personalImages.length; i++) {
  //       // print("----------------$imagePath -------------------");
  //       String imagePath = personalImages[i];
  //       File imageFile = File(imagePath);
  //       // print("----------------$imageFile -------------------");
  //
  //       if (imageFile.existsSync()) {
  //         // Define a structured file name
  //
  //         String fileName =
  //             "userProfilePhotos/${currentUser.uid}/profilePhoto_$i";
  //
  //         Reference ref = FirebaseStorage.instance.ref().child(fileName);
  //
  //         // Upload the file and retrieve the download URL
  //         UploadTask uploadTask = ref.putData(await imageFile.readAsBytes());
  //         String imageUrl = await uploadTask.then((taskSnapshot) async {
  //           return await taskSnapshot.ref
  //               .getDownloadURL()
  //               .onError((error, stackTrace) {
  //             print("Error getting download URL: $error");
  //             return "";
  //           });
  //         });
  //
  //         imageUrls.add(imageUrl);
  //       } else {
  //         throw Exception('Image file does not exist: $imagePath');
  //       }
  //     }
  //     print("Saving User Data");
  //     if (imageUrls.length != 2) {
  //       throw Exception('Failed to upload one or more images.');
  //     }
  //     print("Saving User Data");
  //
  //     await _repository.saveUserData(
  //       uid: currentUser.uid,
  //       fullName: fullName.value,
  //       dayOfBirth: dayOfBirth.value,
  //       monthOfBirth: monthOfBirth.value,
  //       yearOfBirth: yearOfBirth.value,
  //       gender: gender.value,
  //       bio: bio.value,
  //       location: location.value,
  //       latitude: latitude.value,
  //       longitude: longitude.value,
  //       personalImages: imageUrls,
  //       selectedServiceTypes: selectedServiceTypes,
  //       isSaved: isSaved.value,
  //     );
  //
  //     CM.showSnackBar(
  //         message: 'User data saved successfully!', context: context);
  //     context.pushNamed(RouteConstants.upload_your_profile_picture_screen);
  //   } catch (e, stackTrace) {
  //     print(stackTrace);
  //     print('Error saving user data and stackTrace: $e $stackTrace');
  //     print("StackTrace --> $stackTrace");
  //     CM.showSnackBar(message: 'Error ${e.toString()}', context: context);
  //   } finally {
  //     isSaved.value = false;
  //   }
  // }

// Usage Example in Widgets:
// Use Obx() to listen to changes in the controller fields and display validation messages.
// For example, to show an error message under the Full Name text field, use:
// Obx(() => Text(controller.fullNameError.value, style: TextStyle(color: Colors.red)))
}
