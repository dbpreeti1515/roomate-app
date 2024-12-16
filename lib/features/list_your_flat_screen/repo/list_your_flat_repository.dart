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
      final docRef = _firestore
          .collection('Users')
          .doc(currentUser.uid)
          .collection('list_your_flats')
          .doc();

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
