import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/common/my_popups/title_description_emoji_popup.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Import Firebase Firestore
import 'package:firebase_auth/firebase_auth.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart'; // Import Firebase Authentication
import 'package:google_sign_in/google_sign_in.dart';
import 'package:roomate/features/profile_screen/controller/profile_screen_controller.dart';
import 'package:roomate/features/sign_in/view/controller/signin_controller.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../../../data/repositories/auth_repository.dart'; // Import Google Sign In

void showDeleteAccountDialog(
    BuildContext context,
) {
  final theme = Theme.of(context);
  CurrentUserController currentUserController = Get.put(CurrentUserController());
  showDialog(
    context: context,
    builder: (BuildContext contextt) {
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
                   await deleteUserAccount(context);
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

// Future<void> showPasswordDialog(BuildContext context) async {
//   final theme = Theme.of(context);
//
//   final passwordController = TextEditingController();
//
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return AlertDialog(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//         ),
//         title: Text(
//           'Re-authenticate to Confirm',
//           style: theme.textTheme.bodyLarge?.copyWith(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         content: TextField(
//           controller: passwordController,
//           obscureText: true,
//           decoration: InputDecoration(
//             labelText: 'Password',
//             hintText: 'Enter your password',
//             border: OutlineInputBorder(),
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//             },
//             style: TextButton.styleFrom(
//               backgroundColor: Colors.white,
//               padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//             child: Text(
//               'Cancel',
//               style: theme.textTheme.bodyLarge?.copyWith(
//                 color: theme.primaryColor,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//           ElevatedButton(
//             onPressed: () async {
//               // Check for OTP / Google / Apple authentication
//               Navigator.pop(context);//
//               await deleteUserAccount(context);
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: theme.primaryColor,
//               padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//             child: Text(
//               'Confirm',
//               style: theme.textTheme.bodyLarge?.copyWith(
//                 color: Colors.white,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//         ],
//       );
//     },
//   );
// }

Future<void> deleteUserAccount(BuildContext context) async {
  try {
    context.loaderOverlay.show();
    print("🚀 Starting deleteUserAccount function");

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      MySnackBar.showError(title: 'Error', message: 'User is not logged in.', context: context);
      context.loaderOverlay.hide();
      print("❌ No user logged in");
      return;
    }

    // Handle re-authentication depending on the authentication provider
    if (user.providerData.isNotEmpty) {
      final provider = user.providerData[0].providerId;
      print("🔑 Checking provider: $provider");

      if (provider == 'phone') {
        print("📱 Phone provider detected");
        await reAuthenticateWithOTP(context);
        //     .then((_) {
        //   print("✅ Re-authenticated via OTP");
        //   return _deleteAccount(user, context);
        // }
        // );
      } else if (provider == 'google.com') {
        print("🌐 Google provider detected");
        await _reauthenticateWithGoogle(user,context).then((_) {
          print("✅ Re-authenticated via Google");
          return _deleteAccount(user, context);
        });
      } else if (provider == 'apple.com') {
        print("🍏 Apple provider detected");

        // Obtain the credentials from the previous Apple sign-in flow
        final appleAuthCredential = await _getAppleCredential();
        if (appleAuthCredential != null) {
          // Re-authenticate using the Apple OAuth credentials
          await user.reauthenticateWithCredential(appleAuthCredential).then((_) {
            print("✅ Re-authenticated via Apple");
            return _deleteAccount(user, context);
          });
        } else {
          MySnackBar.showError(title: 'Error', message: 'Apple re-authentication failed', context: context);
        }
      }
    }
  } catch (e, s) {
    context.loaderOverlay.hide();
    MySnackBar.showError(
      title: 'Error',
      message: 'Failed to delete account: $e',
      context: context,
    );
    print("💥 Error: $e $s");
  } finally {
    context.loaderOverlay.hide();
    print("🔚 Exiting deleteUserAccount function");
  }
}

// Delete the account from Firestore and Firebase Authentication
Future<void> _deleteAccount(User user, BuildContext context) async {
  try {
    final userId = user.uid;
    print("🔑 User ID: $userId");

    // Debug: Show that we're starting the Firestore update operation
    print("📝 Deleting account from Firestore...");

    // Delete from Firestore
    await FirebaseFirestore.instance
        .collection('Users')
        .doc(userId)
        .update({
      'deactivate': true,
      'user_data.phone': -1,  // Assuming you wanted to set a placeholder phone number
      'tell_us_about_yourself.fullName': 'Account Deleted'
    })
        .then((_) {
      print("✅ Firestore update successful!");
    }).catchError((e) {
      print("💥 Error during Firestore update: $e");
    });

    // Debug: Show that we're starting the Firebase Authentication delete operation
    print("🗑️ Deleting user from Firebase Authentication...");

    // Delete from Firebase Authentication
    await user.delete();
    print("✅ User deleted from Firebase Authentication");

    // Show success message
    MySnackBar.showSuccess(message: "Account Deleted Successfully", context: context);
    await AuthRepository().logout(context);
    // Get.delete<CurrentUserController>(); // Navigate to login or initial screen
    Get.deleteAll();
    // Debug: Show that we're about to navigate to the sign-in screen
    print("🔄 Navigating to sign-in screen...");
//
    // Hide loader overlay after successful deletion
    context.loaderOverlay.hide();
    print("✅ Account deletion process completed");

  } catch (e) {
    // Handle errors and show error message
    // MySnackBar.showError(
    //   title: 'Error',
    //   message: 'Failed to delete account: $e',
    //   context: context,
    // );
    print("💥 Error: $e");

    // Hide loader overlay if an error occurred
    context.loaderOverlay.hide();
  }
}

Future<void> _reauthenticateWithGoogle(User user, BuildContext context) async {
  try {
    context.loaderOverlay.show();
    final GoogleSignIn googleSignIn = GoogleSignIn();
    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

    if (googleUser == null) {
      context.loaderOverlay.hide();
      throw FirebaseAuthException(message: 'Google sign-in failed.', code: 'ERROR_SIGN_IN_FAILED');

    }

    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    final OAuthCredential credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
      accessToken: googleAuth.accessToken,
    );
    await user.reauthenticateWithCredential(credential);

  } catch (e) {
    context.loaderOverlay.hide();
    throw FirebaseAuthException(message: 'Failed to reauthenticate with Google: $e', code: 'ERROR_REAUTH_FAILED');
  }
}

Future<void> reAuthenticateWithOTP(BuildContext context) async {
  try {
    print("👀 Starting re-authentication process via OTP...");

    final FirebaseAuth auth = FirebaseAuth.instance;
    final User? user = auth.currentUser;

    if (user == null) {
      print("❌ User is not logged in.");
      context.loaderOverlay.hide();
      MySnackBar.showError(title: 'Error', message: 'User is not logged in.', context: context);
      return;
    }

    String phoneNumber = user.phoneNumber ?? '';
    if (phoneNumber.isEmpty) {
      print("❌ No phone number found for the user.");
      MySnackBar.showError(title: 'Error', message: 'No phone number found for the user.', context: context);
      context.loaderOverlay.hide();
      return;
    }

    // Send OTP to the user's phone number
    print("📞 Sending OTP to phone number: $phoneNumber...");
    context.loaderOverlay.show();
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
        print("✅ OTP automatically detected. Re-authenticating the user...");
        // This will automatically sign in the user if the OTP is automatically detected
        await user.reauthenticateWithCredential(credential);
        print("Add Snackbar");
        // Now proceed with the account deletion
        await deleteUserAccountt(user, context); // Delete the user account
        context.loaderOverlay.hide();
        return Future.value(); // Finish the OTP flow and return success
      },
      verificationFailed: (FirebaseAuthException e) {
        print("💥 Error during OTP verification: ${e.message}");
        MySnackBar.showError(title: 'Error', message: 'Failed to verify phone number: ${e.message}', context: context);
        context.loaderOverlay.hide();
        return;
      },
      codeSent: (String verificationId, int? resendToken) {
        print("📬 OTP sent to the phone number.");
        // Show dialog for OTP input
        Future.delayed(Duration(milliseconds: 100), () {
          context.loaderOverlay.hide();
          if (context.mounted) {
            print("📝 Showing OTP dialog...");
            showDialog(
              context: context,
              builder: (contextt) {
                TextEditingController otpController = TextEditingController();
                return AlertDialog(
                  title: Text('Enter OTP'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: otpController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(hintText: 'Enter the OTP sent to $phoneNumber'),
                      ),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () async {
                        context.loaderOverlay.show();
                        if (otpController.text.isEmpty) {
                          print("❌ OTP is empty.");
                          MySnackBar.showError(title: 'Error', message: 'Please enter the OTP', context: context);
                          context.loaderOverlay.hide();
                          return;
                        }
                        // Once OTP is entered, create a PhoneAuthCredential and verify it
                        print("🔑 OTP entered. Verifying...");
                        PhoneAuthCredential credential = PhoneAuthProvider.credential(
                          verificationId: verificationId,
                          smsCode: otpController.text,
                        );
  //
                        try {
                          await user.reauthenticateWithCredential(credential);
                          Navigator.of(contextt).pop(); // Close the dialog
                          print("Add Snackbar");
                          // Now proceed with the account deletion
                          await deleteUserAccountt(user, context); // Delete the user account
                          context.loaderOverlay.hide();
                          return Future.value(); // Successfully re-authenticated and deleted
                        } catch (e) {
                          print("💥 Invalid verification code.");
                          MySnackBar.showError(title: 'Error', message: 'Invalid OTP. Please try again.', context: context);
                          context.loaderOverlay.hide();
                          return;
                        }
                      },
                      child: Text('Submit'),
                    ),
                  ],
                );
              },
            );
          }
        });
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        print("⏳ OTP auto-retrieval timeout.");
        context.loaderOverlay.hide();
      },
    );
  } catch (e) {
    print("💥 Error during OTP re-authentication: $e");
    MySnackBar.showError(title: 'Error', message: 'Failed to re-authenticate via OTP: $e', context: context);
    context.loaderOverlay.hide();
  }
}

// Function to delete the user account after re-authentication
Future<void> deleteUserAccountt(User user, BuildContext context) async {
  try {
    print("🗑️ Deleting the user's account...");
   await _deleteAccount(user, context);
    // await user.delete(); // Deletes the user account


    // Ensure the controller is deleted properly after account deletion
    Get.delete<ProfileScreenController>();
    Get.delete<SigninController>();

    // Make sure context is still valid for navigation
    if (context.mounted) {
      await AuthRepository().logout(context);
      Get.deleteAll();
      MySnackBar.showSuccess(message: "Account Deleted Successfully", context: context);
      context.goNamed(RouteConstants.signin_screen); // Replace 'sign_in' with the correct route name for your sign-in screen
    }
    print("Add Snackbar");
    // You can add additional navigation here to show a confirmation or redirect user
  } catch (e) {
    print("💥 Error deleting account: $e");
    MySnackBar.showError(title: 'Error', message: 'Failed to delete account: $e', context: context);
  }
}

Future<AuthCredential?> _getAppleCredential() async {
  try {
    // Trigger the Apple sign-in process
    final result = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,      // Request email
        AppleIDAuthorizationScopes.fullName,   // Request full name
      ],
    );

    // Create an OAuth credential for Firebase Authentication
    final OAuthProvider appleProvider = OAuthProvider('apple.com');
    final AuthCredential credential = appleProvider.credential(
      idToken: result.identityToken!,
      accessToken: result.authorizationCode!,
    );

    return credential;
  } catch (e) {
    print("💥 Apple re-authentication failed: $e");
    return null;
  }
}

// Future<void> reAuthenticateWithOTP(BuildContext context) async  {
//   try {
//     print("👀 Starting re-authentication process via OTP...");
//
//     final FirebaseAuth auth = FirebaseAuth.instance;
//     final User? user = auth.currentUser;
//
//     if (user == null) {
//       print("❌ User is not logged in.");
//       context.loaderOverlay.hide();
//       MySnackBar.showError(title: 'Error', message: 'User is not logged in.', context: context);
//       return;
//     }
//
//     String phoneNumber = user.phoneNumber ?? '';
//     if (phoneNumber.isEmpty) {
//       print("❌ No phone number found for the user.");
//       MySnackBar.showError(title: 'Error', message: 'No phone number found for the user.', context: context);
//       context.loaderOverlay.hide();
//       return;
//     }
//
//     // Send OTP to the user's phone number
//     print("📞 Sending OTP to phone number: $phoneNumber...");
//     await FirebaseAuth.instance.verifyPhoneNumber(
//       phoneNumber: phoneNumber,
//       verificationCompleted: (PhoneAuthCredential credential) async {
//         print("✅ OTP automatically detected. Re-authenticating the user...");
//         // This will automatically sign in the user if the OTP is automatically detected
//         await user.reauthenticateWithCredential(credential);
//         MySnackBar.showToast(message: 'Re-authenticated successfully!');
//         // Now proceed with the account deletion
//         context.loaderOverlay.hide();
//         return Future.value(); // Finish the OTP flow and return success
//       },
//       verificationFailed: (FirebaseAuthException e) {
//         print("💥 Error during OTP verification: ${e.message}");
//         MySnackBar.showError(title: 'Error', message: 'Failed to verify phone number: ${e.message}', context: context);
//         context.loaderOverlay.hide();
//         return;
//       },
//       codeSent: (String verificationId, int? resendToken) {
//         print("📬 OTP sent to the phone number.");
//         // Show dialog for OTP input
//         Future.delayed(Duration(milliseconds: 100), () {
//           if (context.mounted) {
//             print("📝 Showing OTP dialog...");
//             showDialog(
//               context: context,
//               builder: (context) {
//                 TextEditingController otpController = TextEditingController();
//                 return AlertDialog(
//                   title: Text('Enter OTP'),
//                   content: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       TextField(
//                         controller: otpController,
//                         keyboardType: TextInputType.number,
//                         decoration: InputDecoration(hintText: 'Enter the OTP sent to $phoneNumber'),
//                       ),
//                     ],
//                   ),
//                   actions: [
//                     TextButton(
//                       onPressed: () async {
//                         if (otpController.text.isEmpty) {
//                           print("❌ OTP is empty.");
//                           MySnackBar.showError(title: 'Error', message: 'Please enter the OTP', context: context);
//                           context.loaderOverlay.hide();
//                           return;
//                         }
//                         // Once OTP is entered, create a PhoneAuthCredential and verify it
//                         print("🔑 OTP entered. Verifying...");
//                         PhoneAuthCredential credential = PhoneAuthProvider.credential(
//                           verificationId: verificationId,
//                           smsCode: otpController.text,
//                         );
//
//                         try {
//                           await user.reauthenticateWithCredential(credential);
//                           Navigator.of(context).pop(); // Close the dialog
//                           MySnackBar.showToast(message: 'Re-authenticated successfully!');
//                           // Now proceed with the account deletion
//                           context.loaderOverlay.hide();
//                           return Future.value(); // Successfully re-authenticated
//                         } catch (e) {
//                           print("💥 Invalid verification code.");
//                           MySnackBar.showError(title: 'Error', message: 'Invalid OTP. Please try again.', context: context);
//                           context.loaderOverlay.hide();
//                           return;
//                         }
//                       },
//                       child: Text('Submit'),
//                     ),
//                   ],
//                 );
//               },
//             );
//           }
//         });
//       },
//       codeAutoRetrievalTimeout: (String verificationId) {
//         print("⏳ OTP auto-retrieval timeout.");
//         context.loaderOverlay.hide();
//       },
//     );
//   } catch (e) {
//     print("💥 Error during OTP re-authentication: $e");
//     MySnackBar.showError(title: 'Error', message: 'Failed to re-authenticate via OTP: $e', context: context);
//     context.loaderOverlay.hide();
//   }
// }

// // Re-authenticate user via OTP
// Future<void> reAuthenticateWithOTP(BuildContext context) async {
//   try {
//     final FirebaseAuth auth = FirebaseAuth.instance;
//     final User? user = auth.currentUser;
//
//     if (user == null) {
//       MySnackBar.showError(title: 'Error', message: 'User is not logged in.', context: context);
//       return;
//     }
//
//     String phoneNumber = user.phoneNumber ?? '';
//     if (phoneNumber.isEmpty) {
//       MySnackBar.showError(title: 'Error', message: 'No phone number found for the user.', context: context);
//       return;
//     }
//
//     // Send OTP to the user's phone number
//     await FirebaseAuth.instance.verifyPhoneNumber(
//       phoneNumber: phoneNumber,
//       verificationCompleted: (PhoneAuthCredential credential) async {
//         // This will automatically sign in the user if the OTP is automatically detected
//         await user.reauthenticateWithCredential(credential);
//         MySnackBar.showToast(message: 'Re-authenticated successfully!');
//         // Now proceed with the account deletion
//         await deleteUserAccount(context);
//       },
//       verificationFailed: (FirebaseAuthException e) {
//         MySnackBar.showError(title: 'Error', message: 'Failed to verify phone number: ${e.message}', context: context);
//       },
//       codeSent: (String verificationId, int? resendToken) {
//         // Wait for user to input the OTP, show the dialog
//         Future.delayed(Duration(milliseconds: 500), () {
//           // Check if context is still valid and display the dialog
//           print("_______${context.mounted} context mount");
//           if (context.mounted) {
//             showDialog(
//               context: context,
//               builder: (context) {
//                 TextEditingController otpController = TextEditingController();
//                 return AlertDialog(
//                   title: Text('Enter OTP'),
//                   content: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       TextField(
//                         controller: otpController,
//                         keyboardType: TextInputType.number,
//                         decoration: InputDecoration(hintText: 'Enter the OTP sent to $phoneNumber'),
//                       ),
//                     ],
//                   ),
//                   actions: [
//                     TextButton(
//                       onPressed: () async {
//                         if (otpController.text.isEmpty) {
//                           MySnackBar.showError(title: 'Error', message: 'Please enter the OTP', context: context);
//                           return;
//                         }
//                         // Once OTP is entered, create a PhoneAuthCredential and verify it
//                         PhoneAuthCredential credential = PhoneAuthProvider.credential(
//                           verificationId: verificationId,
//                           smsCode: otpController.text,
//                         );
//                         await user.reauthenticateWithCredential(credential);
//                         Navigator.of(context).pop(); // Close the dialog
//                         MySnackBar.showToast(message: 'Re-authenticated successfully!');
//                         // Now proceed with the account deletion
//                         await deleteUserAccount(context);
//                       },
//                       child: Text('Submit'),
//                     ),
//                   ],
//                 );
//               },
//             );
//           }
//         });
//       },
//       codeAutoRetrievalTimeout: (String verificationId) {
//         // Handle timeout if needed
//       },
//     );
//   } catch (e) {
//     MySnackBar.showError(title: 'Error', message: 'Failed to re-authenticate via OTP: $e', context: context);
//   }
// }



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
