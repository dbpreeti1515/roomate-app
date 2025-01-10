import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:roomate/features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';

class TellUsAboutYourselfRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Save user data to Firebase
  Future<void> saveUserData({
    required String uid, // Unique user ID
    required String fullName,
    required String dayOfBirth,
    required String monthOfBirth,
    required String yearOfBirth,
    required String gender,
    required String bio,
    required String location,
    required List<String> personalImages,
    required List<String> selectedServiceTypes,
    required bool isSaved,
    required String latitude,
    required String longitude,
  }) async {
    try {

      // Construct user data
      Map<String, dynamic> userData = {
        'fullName': fullName,
        'dayOfBirth': dayOfBirth,
        'monthOfBirth': monthOfBirth,
        'yearOfBirth': yearOfBirth,
        'gender': gender,
        'bio': bio,
        'location': location,
        'latitude': latitude,
        'longitude': longitude,
        'personalImages': personalImages,
        'selectedServiceTypes': selectedServiceTypes,
        'createdAt': DateTime.now().toIso8601String(),
      };

      // Save to Firestore under Users -> uid -> user_detail
      await _firestore
          .collection('Users')
          .doc(uid) // Use UID to identify the user
          .update({
        "tell_us_about_yourself": userData, // Add to the list
        // "updatedAt": FieldValue.serverTimestamp(), // Optional: track the latest update timestamp
        "isRegistered": false, // Optional: track the latest update timestamp
      });
       isSaved  = true;
    } catch (e) {
       print('Failed to save user data: $e');
    }
  }


  Future<void> saveUserDataProfileUpdate({
    required String uid, // Unique user ID
    required String fullName,
    required String dayOfBirth,
    required String monthOfBirth,
    required String yearOfBirth,
    required String gender,
    required String bio,
    required String location,
    required List<String> personalImages,
    required List<String> personalImagesUrls,
    required List<String> selectedServiceTypes,
    required bool isSaved,
    required String latitude,
    required String longitude,
  }) async {
    try {
      if(personalImagesUrls.isNotEmpty){
        personalImages =personalImagesUrls;
      }
      // Construct user data
      Map<String, dynamic> userData = {
        'fullName': fullName,
        'dayOfBirth': dayOfBirth,
        'monthOfBirth': monthOfBirth,
        'yearOfBirth': yearOfBirth,
        'gender': gender,
        'bio': bio,
        'location': location,
        'latitude': latitude,
        'longitude': longitude,
        'personalImages': personalImages,
        'selectedServiceTypes': selectedServiceTypes,
        'createdAt': DateTime.now().toIso8601String(),
      };

      // Save to Firestore under Users -> uid -> user_detail
      await _firestore
          .collection('Users')
          .doc(uid) // Use UID to identify the user
          .update({
        "tell_us_about_yourself": userData, // Add to the list
        // "updatedAt": FieldValue.serverTimestamp(), // Optional: track the latest update timestamp
      });
      isSaved  = true;
    } catch (e) {
      print('Failed to save user data: $e');
    }
  }

}


