import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../core/snackBar/mySncakBar.dart';

class BlockUserController extends GetxController {
  var isLoading = false.obs;
  final TextEditingController reasonController = TextEditingController();

  // Function to store block user data to Firestore
  Future<void> blockUser(String blockedUserUid, String message, String timeStamp, BuildContext context) async {
    isLoading.value = true; // Show loading indicator

    try {
      final User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }
      // Get the reference to the user's document
      DocumentReference userDocRef = FirebaseFirestore.instance.collection('Users').doc(currentUser.uid);

      // Add block information as a new document in blocked_users subcollection
      final blockedUsers = {
        'blockedUserUid': blockedUserUid,
        'message': message,
        'timeStamp': timeStamp,
      };

      // Reference to the blocked_users subcollection inside that user's document
     userDocRef.update({
       'blocked_users' :FieldValue.arrayUnion([blockedUsers]), // Append new blocked user data to the array
     }

     );





    } catch (e) {
      // Handle error
    } finally {
      isLoading.value = false; // Hide loading indicator
      Navigator.pop(context); // Dismiss the bottom sheet
    }
  }
}
