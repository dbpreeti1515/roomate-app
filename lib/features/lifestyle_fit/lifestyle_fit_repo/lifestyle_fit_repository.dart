import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/route_constant.dart';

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
    required bool isSaved, // Keep this as a flag to handle additional logic
    required BuildContext context,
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
        "timestamp": Timestamp.now(), // Use Timestamp.now() instead of FieldValue.serverTimestamp()
      };

      // Update Firestore under Users -> uid
      await _firestore.collection("Users").doc(uid).update({
        "lifestyle_fit": FieldValue.arrayUnion([lifestyleData]), // Add to the list
        "updatedAt": FieldValue.serverTimestamp(), // Optional: track the latest update timestamp
      });

      // Handle the `isSaved` parameter to perform additional logic if needed
      if (isSaved) {
        print("Lifestyle data marked as saved!");
      } else {
        print("Lifestyle data saved without marking as saved.");
      }

      // Navigate to the next screen after successful save
      context.pushNamed(RouteConstants.what_are_you_looking_for_screen);

      print("Lifestyle data saved successfully!");
    } catch (e) {
      print("Failed to save lifestyle data: $e");
      throw Exception("Error saving lifestyle data: $e");
    }
  }
}
