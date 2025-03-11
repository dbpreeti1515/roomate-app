import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:roomate/data/services/notifications/notification_service.dart';

class RoomiePreferenceRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Future<void> saveRoomiePreferences(
  //     {required Map<String, dynamic> preferences,
  //     required BuildContext context,
  //     required RxBool isSaved}) async {
  //   try {
  //     final FirebaseAuth _auth = FirebaseAuth.instance;
  //     User? currentUser = _auth.currentUser;
  //
  //     if (currentUser == null) {
  //       throw Exception('User not authenticated');
  //     }
  //
  //     String? fcm_token = await NotificationService().getToken();
  //     // Directly update the `roomie_preference` field with the preferences map
  //     await _firestore.collection('Users').doc(currentUser.uid).update({
  //       "roomie_preference": preferences, // Save the object directly
  //       //"updatedAt": FieldValue.serverTimestamp(),
  //       "isRegistered": true, // Optional: track the latest update timestamp
  //       "fcm_token": fcm_token
  //     });
  //
  //     // Navigate to the next screen
  //     context.goNamed(RouteConstants.custom_bottom_bar);
  //   } catch (e, stackT) {
  //     log('---------------/- $e $stackT');
  //     MySnackBar.showError(message: "Error : $e ", context: context);
  //     isSaved.value = false;
  //   }
  // }
  Future<void> saveRoomiePreferences({
    required Map<String, dynamic> preferences,
    required BuildContext context,
    required RxBool isSaved,
  }) async {
    try {
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;

      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      String? newToken = await NotificationService().getToken();
      final userDoc = _firestore.collection('Users').doc(currentUser.uid);

      // Get the existing document data
      DocumentSnapshot docSnapshot = await userDoc.get();

      List<dynamic> existingTokens = [];

      if (docSnapshot.exists) {
        // Check if 'fcm_token' field exists before accessing it
        if (docSnapshot.data() != null &&
            (docSnapshot.data() as Map<String, dynamic>).containsKey('fcm_token')) {
          existingTokens = List<String>.from(docSnapshot.get('fcm_token'));
        }
      }

      // Add new token if it doesn't already exist
      if (newToken != null && !existingTokens.contains(newToken)) {
        existingTokens.add(newToken);
      }

      // Update Firestore document (merge to avoid overwriting)
      await userDoc.set({
        "fcm_token": existingTokens,
        "isRegistered": true,
        "roomie_preference": preferences,
      }, SetOptions(merge: true));
      // Navigate to the next screen
      context.goNamed(RouteConstants.custom_bottom_bar);
    } catch (e, stackT) {
      log('---------------/- $e $stackT');
      MySnackBar.showError(message: "Error : $e ", context: context);
      isSaved.value = false;
    }
  }


  Future<void> saveRoomiePreferencesUpdate(
      {required Map<String, dynamic> preferences,
      required BuildContext context,
      required RxBool isSaved}) async {
    try {
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;

      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Directly update the `roomie_preference` field with the preferences map
      await _firestore.collection('Users').doc(currentUser.uid).update({
        "roomie_preference": preferences, // Save the object directly
       // "updatedAt": FieldValue.serverTimestamp(),
        "isRegistered": true 
      });

      // Navigate to the next screen
      Navigator.pop(context);
    } catch (e, stackT) {
      log('---------------/- $e $stackT');
      MySnackBar.showError(message: "Error : $e ", context: context);
      isSaved.value = false;
    }
  }
}
