import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/common/my_popups/title_description_emoji_popup.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Import Firebase Firestore
import 'package:firebase_auth/firebase_auth.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart'; // Import Firebase Authentication
import 'package:google_sign_in/google_sign_in.dart'; // Import Google Sign In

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
                  Navigator.of(context).pop();
                  await showPasswordDialog(context);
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

Future<void> showPasswordDialog(BuildContext context) async {
  final theme = Theme.of(context);

  final passwordController = TextEditingController();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Re-authenticate to Confirm',
          style: theme.textTheme.bodyLarge?.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: TextField(
          controller: passwordController,
          obscureText: true,
          decoration: InputDecoration(
            labelText: 'Password',
            hintText: 'Enter your password',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            style: TextButton.styleFrom(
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
          ElevatedButton(
            onPressed: () async {
              // Check for OTP / Google / Apple authentication
              Navigator.pop(context);//
              await deleteUserAccount(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.primaryColor,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Confirm',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      );
    },
  );
}

Future<void> deleteUserAccount(BuildContext context) async {
  try {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      MySnackBar.showError(title: 'Error', message: 'User is not logged in.', context: context);
      return;
    }

    // Handle re-authentication depending on the authentication provider
    if (user.providerData.isNotEmpty) {
      final provider = user.providerData[0].providerId;

      if (provider == 'phone') {
        // Re-authenticate the user using the phone number (manual re-login logic)
        // You can prompt the user to enter OTP again.
        MySnackBar.showError(title: 'Re-authentication', message: 'Please log in again with OTP to proceed.', context: context);
        return;
      } else if (provider == 'google.com') {
        await _reauthenticateWithGoogle(user);
      } else if (provider == 'apple.com') {
        final OAuthProvider appleProvider = OAuthProvider('apple.com');
        await user.reauthenticateWithCredential(appleProvider.credential());
      }
    }

    final userId = user.uid;

    // Delete from Firestore
    await FirebaseFirestore.instance
        .collection('Users')
        .doc(userId)
        .update({'deactivate': true, 'tell_us_about_yourself.fullName': 'Account Deleted'});

    // Delete from Authentication
    await user.delete();

    Get.delete<CurrentUserController>(); // Navigate to login or initial screen
    MySnackBar.showError(
      title: 'Profile Deleted',
      message: 'Your account has been permanently deleted.',
      context: context,
    );
  } catch (e, s) {
    MySnackBar.showError(
      title: 'Error',
      message: 'Failed to delete account: $e',
      context: context,
    );
    print("_____ $e $s");
  }
}

Future<void> _reauthenticateWithGoogle(User user) async {
  try {
    final GoogleSignIn googleSignIn = GoogleSignIn();
    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

    if (googleUser == null) {
      throw FirebaseAuthException(message: 'Google sign-in failed.', code: 'ERROR_SIGN_IN_FAILED');
    }

    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    final OAuthCredential credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
      accessToken: googleAuth.accessToken,
    );
    await user.reauthenticateWithCredential(credential);
  } catch (e) {
    throw FirebaseAuthException(message: 'Failed to reauthenticate with Google: $e', code: 'ERROR_REAUTH_FAILED');
  }
}

// import 'dart:developer';
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:roomate/core/common/controller/current_user_controller.dart';
// import 'package:roomate/core/common/my_popups/title_description_emoji_popup.dart';
// import 'package:roomate/core/constant/app_svg.dart';
// import 'package:cloud_firestore/cloud_firestore.dart'; // Import Firebase Firestore
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:roomate/core/snackBar/mySncakBar.dart'; // Import Firebase Authentication
//
// void showDeleteAccountDialog(
//   BuildContext context, {
//   required String title,
//   required String subtitle,
//   required String description,
//   required VoidCallback onDelete,
// }) {
//   final theme = Theme.of(context);
//  CurrentUserController currentUserController = Get.put(CurrentUserController());
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return AlertDialog(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//         ),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Account Delete !',
//               style: theme.textTheme.bodyLarge?.copyWith(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: 8),
//             Text(
//               'Are you sure you want to delete your profile permanently?',
//               style: theme.textTheme.bodyLarge?.copyWith(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: 4),
//             Text(
//               'This action is permanent and you cannot reactivate your account',
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Colors.grey,
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           Row(
//             children: [
//               TextButton(
//                 onPressed: () {
//                   Navigator.of(context).pop();
//                 },
//                 style: TextButton.styleFrom(
//                   side: BorderSide(color: theme.primaryColor),
//                   backgroundColor: Colors.white,
//                   padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: Text(
//                   'Cancel',
//                   style: theme.textTheme.bodyLarge?.copyWith(
//                     color: theme.primaryColor,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 width: 18,
//               ),
//               ElevatedButton(
//                 onPressed: () async {
//
//                   deleteUserAccount(context);
//                   // Fetch current user ID from Firebase Authentication
//                   // User? currentUser = FirebaseAuth.instance.currentUser;
//                   // String? userId = currentUser?.uid;
//                   // log("--------------- $userId");
//                   // if (currentUser != null)
//                   // {
//                   //   try {
//                   //     // Delete the user's document from Firestore under Users -> uniqueId
//                   //     // await FirebaseFirestore.instance
//                   //     //     .collection('Users')
//                   //     //     .doc(userId) // Using the unique userId
//                   //     //     .delete();
//                   //
//                   //     await FirebaseFirestore.instance
//                   //         .collection('Users')
//                   //         .doc(userId) //         Using the unique userId
//                   //         .update({'deactivate': true , 'tell_us_about_yourself.fullName': 'Account Deleted'});
//                   //
//                   //     await currentUser.delete();
//                   //     // Show success message and confirmation popup
//                   //     Navigator.of(context).pop();
//                   //     titleDescriptionEmojiPopup(
//                   //       context,
//                   //       title: 'Account Deleted!',
//                   //       description:
//                   //           'Your profile has been successfully deleted. We are sorry to see you go!',
//                   //       emoji_path: AppSvg.sad_emoji,
//                   //     );
//                   //     Navigator.pop(context);
//                   //   } catch (e,s) {
//                   //     // Handle errors here, if any
//                   //     Navigator.of(context).pop();
//                   //     titleDescriptionEmojiPopup(
//                   //       context,
//                   //       title: 'Error!',
//                   //       description:
//                   //           'There was an error deleting your account. Please try again.',
//                   //       emoji_path: AppSvg.sad_emoji,
//                   //     );
//                   //     log("catch ======= $e $s");
//                   //   }
//                   // } else {
//                   //   // Handle case if userId is null (user is not authenticated)
//                   //   Navigator.of(context).pop();
//                   //   titleDescriptionEmojiPopup(
//                   //     context,
//                   //     title: 'Error!',
//                   //     description:
//                   //         'User not authenticated. Please log in again.',
//                   //     emoji_path: AppSvg.sad_emoji,
//                   //   );
//                   // }
//
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: theme.primaryColor,
//                   padding: EdgeInsets.symmetric(horizontal: 20, vertical: 27),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: Text(
//                   'Delete',
//                   style: theme.textTheme.bodyLarge?.copyWith(
//                     color: Colors.white,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       );
//     },
//   );
// }
// Future<void> deleteUserAccount(BuildContext context) async {
//
//
//   try {
//     final user = FirebaseAuth.instance.currentUser;
//
//     if (user == null) {
//       MySnackBar.showError(title : 'Error', message : 'User is not logged in.', context: context);
//       return;
//     }
//
//     final userId = user.uid;
//
// // Delete from Firestore
//     await FirebaseFirestore.instance
//         .collection('Users')
//         .doc(userId) //         Using the unique userId
//         .update({'deactivate': true , 'tell_us_about_yourself.fullName': 'Account Deleted'});
//
// // Delete from Authentication
//     await user?.delete();
//     // await SessionManager().clearUserSession();
//
//     Get.delete<CurrentUserController>(); // Navigate to login or initial screen
//     MySnackBar.showError(
//         title: 'Profile Deleted',
//         message: 'Your account has been permanently deleted.',
//         context: context
//     );
//   } catch (e,s) {
//     MySnackBar.showError(
//         title:'Error',
//         message: 'Failed to delete account: $e',
//         context: context
//     );
//     print("_____ $e $s");
//   }
// }
//
// // Future<void> deleteUserAccount() async {
// //   try {
// //     // Get the current Firebase user
// //     User? currentUser = FirebaseAuth.instance.currentUser;
// //
// //     if (currentUser == null) {
// //       print('No user is currently signed in.');
// //       return;
// //     }
// //
// //     // Get the UID of the current user
// //     final uid = currentUser.uid;
// //
// //     // Delete the user document from Firestore
// //     await FirebaseFirestore.instance
// //         .collection('Users')
// //         .doc(uid) // Assuming the document ID matches the UID
// //         .delete();
// //     print('User document deleted from Firestore.');
// //
// //     // Delete the user from Firebase Authentication
// //     await currentUser.delete();
// //     print('User deleted from Firebase Authentication.');
// //   } on FirebaseAuthException catch (e) {
// //     if (e.code == 'requires-recent-login') {
// //       print('The user must reauthenticate to delete their account.');
// //       // Handle reauthentication (you might prompt the user to sign in again)
// //     } else {
// //       print('FirebaseAuthException: ${e.message}');
// //     }
// //   } catch (e) {
// //     print('An error occurred: $e');
// //   }
// // }
//
//
//
