import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:roomate/features/what_are_you_looking_for/controller/what_are_you_looking_for_controller.dart';

class WhatAreYouLookingForRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  Future<void> saveWhatAreYouLookingFor(String selectedOption, bool hasFlat,
      bool isRegistered, BuildContext context) async {
    try {
      // Get the current Firebase user
      final User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Firestore document path: Users -> uid
      final docRef = _firestore.collection('Users').doc(currentUser.uid);

      // Save data to the `whatAreYouLookingFor` field inside the main user document
      await docRef.update({
        'whatAreYouLookingFor': selectedOption,
        'hasFlat': hasFlat,
        'isRegistered': isRegistered,
        'updatedAt': FieldValue.serverTimestamp(), // Add timestamp for tracking
      }).catchError((error) async {
        // Handle case where the document might not exist
        await docRef.set({
          'whatAreYouLookingFor': selectedOption,
          'hasFlat': hasFlat,
          'isRegistered': isRegistered,
          'updatedAt': FieldValue.serverTimestamp(),
        });

        print('-------->>>><<<<<<--------- $isRegistered');
      });
      // commented by tushar
      // context.pushNamed(RouteConstants.list_your_flat_screen);
    } catch (e) {
      throw Exception('Failed to save data to Firestore: $e');
    }
  }
}

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:go_router/go_router.dart';
// import '../../../core/routes/route_constant.dart';
// class WhatAreYouLookingForRepository {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//
//   Future<void> saveWhatAreYouLookingFor(String selectedOption, BuildContext context) async {
//     try {
//       // Get the current Firebase user
//       final User? currentUser = FirebaseAuth.instance.currentUser;
//       if (currentUser == null) {
//         throw Exception('User not authenticated');
//       }
//
//       // Firestore document path: Users -> uid -> whatAreYouLookingFor
//       final docRef = _firestore
//           .collection('Users')
//           .doc(currentUser.uid)
//           .collection('Preferences')
//           .doc('whatAreYouLookingFor');
//
//       print("------------------------__-__-------------------------------");
//       print(currentUser.uid);
//       // Save data
//       await docRef.set({
//         'selectedOption': selectedOption,
//         'updatedAt': FieldValue.serverTimestamp(), // Add timestamp for tracking
//       });
//
//       context.pushNamed(RouteConstants.list_your_flat_screen);
//
//     } catch (e) {
//       throw Exception('Failed to save data to Firestore: $e');
//     }
//   }
// }
