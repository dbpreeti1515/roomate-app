import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';

class ExploreRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Add a profile to the user's liked profiles list
  Future<void> addToLikedProfiles({
    required String likedUserId,
    required BuildContext context,
  }) async {
    await _updateUserProfiles(
      key: 'likedProfiles',
      userId: likedUserId,
      context: context,
    );
    await _updateOtherUserData(key: 'likedByOther', userId: likedUserId, context: context);
    await _updateUserProfiles(key: 'ignoredList', userId: likedUserId, context: context);
    await _updateOtherUserProfiles(key: 'ignoredList', userId: likedUserId, context: context);

  }

  /// Add a profile to the user's viewed profiles list
  Future<void> addToViewedProfiles({
    required String viewedUserId,
    required BuildContext context,
  }) async {
    await _updateUserProfiles(
      key: 'viewedProfiles',
      userId: viewedUserId,
      context: context,
    );
  }

  /// Add a profile to the user's disliked profiles list
  Future<void> addToDislikedProfiles({
    required String dislikedUserId,
    required BuildContext context,
  }) async {
    await _updateUserProfiles(
      key: 'dislikedProfiles',
      userId: dislikedUserId,
      context: context,
    );
    await _updateUserProfiles(key: 'ignoredList', userId: dislikedUserId, context: context);
    // log("---------------------------- ignoredList ${dislikedUserId}");
  }

  /// Add a profile to the user's disliked profiles list
  Future<void> addToMatchListProfiles({
    required String likedUserId,
    required BuildContext context,
  }) async {
    await _updatetoMatchProfiles(
      key: 'matchedUserList',
      userId: likedUserId,
      context: context,
    );
    await _updateUserProfiles(key: 'ignoredList', userId: likedUserId, context: context);
  }

  /// Internal method to update the Firestore document for the user's profile lists
  Future<void> _updateUserProfiles({
    required String key,
    required String userId,
    required BuildContext context,
  }) async {
    try {
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;

      if (currentUser == null) {
        MySnackBar.showError(message: "User Not Authorised", context: context);
        return;
      }

      // Create a map to store both userId and timestamp
      Map<String, dynamic> profileData = {
        'uid': userId,
        'timestamp': DateTime.now().toIso8601String(),// Timestamp of when the user was added
      };

      // Update the Firestore document for the current user
      await _firestore.collection('Users').doc(currentUser.uid).update({
        key: FieldValue.arrayUnion([profileData]), // Add the map to the array
      });

    } catch (e) {
      MySnackBar.showError(message: "Error: $e", context: context, durationInSeconds: 2);
    }finally{

    }
  }

  /// Internal method to update the Firestore document for the user's profile lists
  Future<void> _updateOtherUserProfiles({
    required String key,
    required String userId,
    required BuildContext context,
  }) async {
    try {
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;

      if (currentUser == null) {
        MySnackBar.showError(message: "User Not Authorised", context: context);
        return;
      }

      // Create a map to store both userId and timestamp
      Map<String, dynamic> profileData = {
        'uid': currentUser.uid,
        'timestamp': DateTime.now().toIso8601String(),// Timestamp of when the user was added
      };

      // Update the Firestore document for the current user
      await _firestore.collection('Users').doc(userId).update({
        key: FieldValue.arrayUnion([profileData]), // Add the map to the array
      });

    } catch (e) {
      MySnackBar.showError(message: "Error: $e", context: context, durationInSeconds: 2);
    }finally{

    }
  }

  // Future<void> _updateUserProfiles({
  //   required String key,
  //   required String userId,
  //   required BuildContext context,
  // }) async {
  //   try {
  //     final FirebaseAuth _auth = FirebaseAuth.instance;
  //     User? currentUser = _auth.currentUser;
  //
  //     if (currentUser == null) {
  //       MySnackBar.showError(
  //         message: "Error: User does not exist",
  //         context: context,
  //         durationInSeconds: 2,
  //       );
  //       return; // Exit the method
  //     }
  //
  //     // Create a map for the new or updated profile data
  //     Map<String, dynamic> newProfileData = {
  //       'uid': userId,
  //       'timestamp': DateTime.now(), // Timestamp of when the user was added/updated
  //     };
  //
  //     // Reference to the Firestore document
  //     DocumentReference userDocRef = _firestore.collection('Users').doc(currentUser.uid);
  //
  //     // Use Firestore's `set` method with merge: true
  //     await _firestore.runTransaction((transaction) async {
  //       DocumentSnapshot userDoc = await transaction.get(userDocRef);
  //
  //       List<dynamic> currentProfiles = [];
  //       if (userDoc.exists && userDoc.data() != null) {
  //         currentProfiles = (userDoc.get(key) as List<dynamic>?) ?? [];
  //       }
  //
  //       // Check if the UID exists and update or add it
  //       bool isUpdated = false;
  //       for (var profile in currentProfiles) {
  //         if (profile['uid'] == userId) {
  //           profile['timestamp'] = DateTime.now(); // Update the timestamp
  //           isUpdated = true;
  //           break;
  //         }
  //       }
  //
  //       if (!isUpdated) {
  //         // Add the new profile if UID doesn't exist
  //         currentProfiles.add(newProfileData);
  //       }
  //
  //       // Use `set` with merge to ensure the key is created if it doesn't exist
  //       transaction.set(
  //         userDocRef,
  //         {
  //           key: currentProfiles,
  //           "updatedAt": FieldValue.serverTimestamp(),
  //         },
  //         SetOptions(merge: true),
  //       );
  //     });
  //   } catch (e) {
  //     MySnackBar.showError(
  //       message: "Error: $e",
  //       context: context,
  //       durationInSeconds: 2,
  //     );
  //   }
  // }

  /// Internal method to update the Firestore document for the user's profile lists
  Future<void> _updateOtherUserData({
    required String key,
    required String userId,
    required BuildContext context,
  }) async {
    try {
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;

      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Create a map to store both userId and timestamp
      Map<String, dynamic> profileData = {
        'uid': currentUser.uid,
        'timestamp': DateTime.now().toIso8601String(),// Timestamp of when the user was added
      };

      // Update the Firestore document for the current user
      await _firestore.collection('Users').doc(userId).update({
        key: FieldValue.arrayUnion([profileData]), // Add the map to the array
      });
    } catch (e) {
      MySnackBar.showError(message: "Error: $e", context: context, durationInSeconds: 5);
    }
  }

  /// Internal method to update the Firestore document for the user's profile lists
  Future<void> _updatetoMatchProfiles({
    required String key,
    required String userId,
    required BuildContext context,
  }) async {
    try {
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;

      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Update the Firestore document for the current user
      await _firestore.collection('Users').doc(currentUser.uid).update({
        key: FieldValue.arrayUnion([userId]), // Add the map to the array
        "updatedAt": DateTime.now().toIso8601String(), // Optional: update the document's timestamp
      });

      // Update the Firestore document for the liked user
      await _firestore.collection('Users').doc(userId).update({
        key: FieldValue.arrayUnion([currentUser.uid]), // Add the map to the array
        "updatedAt": DateTime.now().toIso8601String(), // Optional: update the document's timestamp
      });

    } catch (e) {
      MySnackBar.showError(message: "Error: $e", context: context, durationInSeconds: 2);
    }finally{

    }
  }

}
