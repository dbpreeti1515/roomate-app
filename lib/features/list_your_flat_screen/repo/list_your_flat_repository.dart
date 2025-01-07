import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthListYourFlatRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String> saveFlatData({
    required String flatType,
    required String flatDescription,
    required String rentPerPerson,
    required List<String> selectedAmenities,
    required List<String> personalImages,
    required String personalVideo,
  }) async {
    try {
      final User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      final docRefFlat = _firestore.collection('Flats').doc();

      final flatData = {
        'docId': docRefFlat.id,
        'uid': currentUser.uid,
        'flatType': flatType,
        'flatDescription': flatDescription,
        'rentPerPerson': rentPerPerson,
        'selectedAmenities': selectedAmenities,
        'personalImages': personalImages,
        'personalVideo': personalVideo,
        // 'updatedAt': FieldValue.serverTimestamp(),
      };

      // Firestore document path: Users -> uid -> ListYourFlat
      _firestore.collection('Users').doc(currentUser.uid).update({
        "list_your_flat": flatData, // Add to the list
      });

      await docRefFlat.set(flatData, SetOptions(merge: true));
      return docRefFlat.id;
    } catch (e) {
      log("Failed to save flat data: $e");
      throw Exception('Failed to save flat data: $e');
    }
  }

  Future<void> updateUserData({
    required String flatDocId,
  }) async {
    try {
      final User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      final docRefUser = _firestore.collection('Users').doc(currentUser.uid);

      final listOfMyFlats = {
        'docId': flatDocId,
        'uid': currentUser.uid,
        // 'timestamp': FieldValue.serverTimestamp(),
        // 'updatedAt': FieldValue.serverTimestamp(),
      };

      // Update the user's document in the 'Users' collection
      await docRefUser.set({
        "listOfMyFlats": FieldValue.arrayUnion([listOfMyFlats])
      }, SetOptions(merge: true));

      log("User's listOfMyFlats updated successfully.");
    } catch (e, stack) {
      log("----------------- list of my flats");
      log("----------------- $e");
    }
  }

  Future<void> updateFlatData(
      {required String flatType,
        required String flatDescription,
        required String rentPerPerson,
        required List<String> selectedAmenities,
        required List<String> personalImages,
        required String personalVideo,
        required String docId}) async {
    try {
      // Get the current Firebase user
      final User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Reference to the 'Flat' document
      // final flatDocRef = _firestore.collection('Flats').doc(docId);

      // Prepare data to save
      // final flatData = {
      //   'uid': currentUser.uid,
      //   'flatType': flatType,
      //   'flatDescription': flatDescription,
      //   'rentPerPerson': rentPerPerson,
      //   'selectedAmenities': selectedAmenities,
      //   'personalImages': personalImages,
      //   'personalVideo': personalVideo,
      //   // 'updatedAt': FieldValue.serverTimestamp(),
      // };

      // Update the flat data in the Flat collection
      // await flatDocRef.set(flatData, SetOptions(merge: true));

      // Reference to the 'Users' document
      final userDocRef = _firestore.collection('Users').doc(currentUser.uid);


      final updatedFlat = {
        'uid': currentUser.uid,
        'docId': docId,
        'flatType': flatType,
        'flatDescription': flatDescription,
        'rentPerPerson': rentPerPerson,
        'selectedAmenities': selectedAmenities,
        'personalImages': personalImages,
        'personalVideo': personalVideo,
      };

      // Firestore document path: Users -> uid -> ListYourFlat
      //  _firestore
      //     .collection('Users')
      //     .doc(currentUser.uid)
      //     .update({
      //   "list_your_flat": flatData, // Add to the list
      // });

      // Update the 'list_your_flat' field in the Users collection
      await userDocRef.update({
        'list_your_flat': updatedFlat,
      });
    } catch (e) {
      throw Exception('Failed to save flat data: $e');
    }
  }
}