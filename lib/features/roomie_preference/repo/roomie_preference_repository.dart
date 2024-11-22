import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/routes/route_constant.dart';

class RoomiePreferenceRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveRoomiePreferences({
    required Map<String, dynamic> preferences,
    required BuildContext context
  }) async {
    try {

      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      await _firestore
          .collection('Users')
          .doc(currentUser.uid)
          .update({
        "roomie_preference": FieldValue.arrayUnion([preferences]), // Add to the list
        "updatedAt": FieldValue.serverTimestamp(), // Optional: track the latest update timestamp
      });

      context.pushNamed(RouteConstants.custom_bottom_bar);
    } catch (e) {
      throw Exception('Error saving roomie preferences: $e');
    }
  }
}
