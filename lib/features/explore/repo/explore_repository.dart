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
        throw Exception('User not authenticated');
      }

      // Create a map to store both userId and timestamp
      Map<String, dynamic> profileData = {
        'uid': userId,
        'timestamp': DateTime.now(),// Timestamp of when the user was added
      };

      // Update the Firestore document for the current user
      await _firestore.collection('Users').doc(currentUser.uid).update({
        key: FieldValue.arrayUnion([profileData]), // Add the map to the array
        "updatedAt": FieldValue.serverTimestamp(), // Optional: update the document's timestamp
      });

    } catch (e) {
      MySnackBar.showError(message: "Error: $e", context: context, durationInSeconds: 2);
    }finally{

    }
  }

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
        'timestamp': DateTime.now(),// Timestamp of when the user was added
      };

      // Update the Firestore document for the current user
      await _firestore.collection('Users').doc(userId).update({
        key: FieldValue.arrayUnion([profileData]), // Add the map to the array
        "updatedAt": FieldValue.serverTimestamp(), // Optional: update the document's timestamp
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
        "updatedAt": FieldValue.serverTimestamp(), // Optional: update the document's timestamp
      });

      // Update the Firestore document for the liked user
      await _firestore.collection('Users').doc(userId).update({
        key: FieldValue.arrayUnion([currentUser.uid]), // Add the map to the array
        "updatedAt": FieldValue.serverTimestamp(), // Optional: update the document's timestamp
      });

    } catch (e) {
      MySnackBar.showError(message: "Error: $e", context: context, durationInSeconds: 2);
    }finally{

    }
  }

}
