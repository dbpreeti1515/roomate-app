import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class WhatAreYouLookingForRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveWhatAreYouLookingFor(String selectedOption) async {
    try {
      // Get the current Firebase user
      final User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Firestore document path: Users -> uid -> whatAreYouLookingFor
      final docRef = _firestore
          .collection('Users')
          .doc(currentUser.uid)
          .collection('Preferences')
          .doc('whatAreYouLookingFor');

      // Save data
      await docRef.set({
        'selectedOption': selectedOption,
        'updatedAt': FieldValue.serverTimestamp(), // Add timestamp for tracking
      });
    } catch (e) {
      throw Exception('Failed to save data to Firestore: $e');
    }
  }
}
