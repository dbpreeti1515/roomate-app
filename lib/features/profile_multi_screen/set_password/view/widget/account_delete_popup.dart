import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/common/my_popups/title_description_emoji_popup.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Import Firebase Firestore
import 'package:firebase_auth/firebase_auth.dart'; // Import Firebase Authentication

void showDeleteAccountDialog(
  BuildContext context, {
  required String title,
  required String subtitle,
  required String description,
  required VoidCallback onDelete,
}) {
  final theme = Theme.of(context);
 CurrentUserController currentUserController = Get.put(CurrentUserController());
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Account Delete !',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Are you sure you want to delete your profile permanently?',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'This action is permanent and you cannot reactivate your account',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          Row(
            children: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                style: TextButton.styleFrom(
                  side: BorderSide(color: theme.primaryColor),
                  backgroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Cancel',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(
                width: 18,
              ),
              ElevatedButton(
                onPressed: () async {
                  // Fetch current user ID from Firebase Authentication
                  User? currentUser = FirebaseAuth.instance.currentUser;
                  String? userId = currentUser?.uid;
                  log("--------------- $userId");
                  if (currentUser != null)
                  {
                    try {
                      // Delete the user's document from Firestore under Users -> uniqueId
                      await FirebaseFirestore.instance
                          .collection('Users')
                          .doc(userId) // Using the unique userId
                          .delete();
                      await currentUser.delete();
                      // Show success message and confirmation popup
                      Navigator.of(context).pop();
                      titleDescriptionEmojiPopup(
                        context,
                        title: 'Account Deleted!',
                        description:
                            'Your profile has been successfully deleted. We are sorry to see you go!',
                        emoji_path: AppSvg.sad_emoji,
                      );
                      Navigator.pop(context);
                    } catch (e,s) {
                      // Handle errors here, if any
                      Navigator.of(context).pop();
                      titleDescriptionEmojiPopup(
                        context,
                        title: 'Error!',
                        description:
                            'There was an error deleting your account. Please try again.',
                        emoji_path: AppSvg.sad_emoji,
                      );
                      log("catch ======= $e $s");
                    }
                  } else {
                    // Handle case if userId is null (user is not authenticated)
                    Navigator.of(context).pop();
                    titleDescriptionEmojiPopup(
                      context,
                      title: 'Error!',
                      description:
                          'User not authenticated. Please log in again.',
                      emoji_path: AppSvg.sad_emoji,
                    );
                  }

                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primaryColor,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 27),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Delete',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}



Future<void> deleteUserAccount() async {
  try {
    // Get the current Firebase user
    User? currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      print('No user is currently signed in.');
      return;
    }

    // Get the UID of the current user
    final uid = currentUser.uid;

    // Delete the user document from Firestore
    await FirebaseFirestore.instance
        .collection('Users')
        .doc(uid) // Assuming the document ID matches the UID
        .delete();
    print('User document deleted from Firestore.');

    // Delete the user from Firebase Authentication
    await currentUser.delete();
    print('User deleted from Firebase Authentication.');
  } on FirebaseAuthException catch (e) {
    if (e.code == 'requires-recent-login') {
      print('The user must reauthenticate to delete their account.');
      // Handle reauthentication (you might prompt the user to sign in again)
    } else {
      print('FirebaseAuthException: ${e.message}');
    }
  } catch (e) {
    print('An error occurred: $e');
  }
}

