import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:roomate/features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';

class UploadPicRepo {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Save user data to Firebase
  Future<void> saveUserData({
    required String uid, // Unique user ID
    required String profilePic,
    required bool isSaved
  }) async {
    try {

      // Construct user data
      Map<String, dynamic> userData = {
        'profilePic': profilePic,
        'createdAt': FieldValue.serverTimestamp(),
      };

      // Save to Firestore under Users -> uid -> user_detail
      await _firestore
          .collection('Users')
          .doc(uid) // Use UID to identify the user
          .update({
        "profile_pic": userData, // Add to the list
        "updatedAt": FieldValue.serverTimestamp(), // Optional: track the latest update timestamp
      });
      isSaved  = true;
    } catch (e) {
      print('Failed to save user data: $e');
    }
  }
}
