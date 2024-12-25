import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthListYourFlatRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveFlatData({
    required String flatType,
    required String flatDescription,
    required String rentPerPerson,
    required List<String> selectedAmenities,
    required List<String> personalImages,
    required String personalVideo,
  }) async {
    try {
      // Get the current Firebase user
      final User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Create a document reference to generate a unique document ID
      final docRefFlat = _firestore
          .collection('Flats')
          .doc();

      final docRefUser = _firestore
          .collection('Users')
          .doc(currentUser.uid);


      // Prepare data to save
      final flatData = {
        'docId': docRefFlat.id, // Add the unique document ID
        'uid': currentUser.uid, // Add the unique document ID
        'flatType': flatType,
        'flatDescription': flatDescription,
        'rentPerPerson': rentPerPerson,
        'selectedAmenities': selectedAmenities,
        'personalImages': personalImages,
        'personalVideo': personalVideo,
        // 'updatedAt': FieldValue.serverTimestamp(),
      };

      final listOfMyFlats = {
        'docId': docRefFlat.id, // Add the unique document ID
        'uid': currentUser.uid, // Add the unique document ID
        'timestamp': FieldValue.serverTimestamp(),
        // 'updatedAt': FieldValue.serverTimestamp(),
      };

      // Save flat data to the 'Flats' collection
      await docRefFlat.set(flatData, SetOptions(merge: true));

      // Update the user's document in the 'Users' collection
      await docRefUser.set({
        "listOfMyFlats": FieldValue.arrayUnion([listOfMyFlats])
      }, SetOptions(merge: true)); // Use `SetOptions(merge: true)` to create the field if it doesn't exist
      print("----------------- list of my flats");
    } catch (e) {
      log("----------------- list of my flats");
      log("----------------- $e");
    }
  }

  Future<void> updateFlatData({
    required String flatType,
    required String flatDescription,
    required String rentPerPerson,
    required List<String> selectedAmenities,
    required List<String> personalImages,
    required String personalVideo,
    required String docId
  }) async {
    try {
      // Get the current Firebase user
      final User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Create a document reference to generate a unique document ID
      final docRef = _firestore
          .collection('Users')
          .doc(currentUser.uid)
          .collection('list_your_flats')
          .doc(docId);

      // Prepare data to save
      final flatData = {
        'docId': docRef.id, // Add the unique document ID
        'flatType': flatType,
        'flatDescription': flatDescription,
        'rentPerPerson': rentPerPerson,
        'selectedAmenities': selectedAmenities,
        'personalImages': personalImages,
        'personalVideo': personalVideo,
        // 'updatedAt': FieldValue.serverTimestamp(),
      };

      // Firestore document path: Users -> uid -> ListYourFlat
      //  _firestore
      //     .collection('Users')
      //     .doc(currentUser.uid)
      //     .update({
      //   "list_your_flat": flatData, // Add to the list
      // });

      // Save the data to Firestore
      await docRef.set(flatData, SetOptions(merge: true));
    } catch (e) {
      throw Exception('Failed to save flat data: $e');
    }
  }
}
