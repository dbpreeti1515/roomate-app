import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LifestyleFitRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Save lifestyle data to Firestore
  Future<void> saveLifestyleData({
    required String drinking,
    required String smoking,
    required String diet,
    required String cleanliness,
    required String outgoingness,
    required String relationshipStatus,
    required String musicLover,
    required String sleepingSchedule,
    required String spendingHabits,
  }) async {
    try {
      // Get the current Firebase user
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception("User not authenticated");
      }

      String uid = currentUser.uid;

      // Construct the lifestyle data
      Map<String, dynamic> lifestyleData = {
        "drinking": drinking,
        "smoking": smoking,
        "diet": diet,
        "cleanliness": cleanliness,
        "outgoingness": outgoingness,
        "relationshipStatus": relationshipStatus,
        "musicLover": musicLover,
        "sleepingSchedule": sleepingSchedule,
        "spendingHabits": spendingHabits,
        "timestamp": FieldValue.serverTimestamp(), // Add a timestamp for when data was saved
      };

      // Push data to Firestore under Users -> uid -> lifestyle
      await _firestore
          .collection("Users")
          .doc(uid)
          .collection("lifestyle")
          .add(lifestyleData);

      print("Lifestyle data saved successfully!");
    } catch (e) {
      print("Failed to save lifestyle data: $e");
      throw Exception("Error saving lifestyle data: $e");
    }
  }
}
