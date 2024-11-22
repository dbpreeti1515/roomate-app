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
    required bool isSaved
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
        'personalImages': personalImages,
        'selectedServiceTypes': selectedServiceTypes,
        'createdAt': FieldValue.serverTimestamp(),
      };

      // Save to Firestore under Users -> uid -> user_detail
      await _firestore
          .collection('Users')
          .doc(uid) // Use UID to identify the user
          .collection('user_detail')
          .add(userData); // Add as a new document in the user_detail collection

       isSaved  = true;
    } catch (e) {
      throw Exception('Failed to save user data: $e');
    }
  }
}
