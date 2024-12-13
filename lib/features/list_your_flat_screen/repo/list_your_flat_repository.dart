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
      // Prepare data to save
      final flatData = {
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

      _firestore
          .collection('Users')
          .doc(currentUser.uid)
          .collection('list_your_flats')
          .doc()
          .set({
        "list_your_flat": flatData, // Add to the list
      },SetOptions(merge: true));

    } catch (e) {
      throw Exception('Failed to save flat data: $e');
    }
  }
}
