// import 'dart:math';
//
//
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'dart:io';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:google_sign_in/google_sign_in.dart';
//
//
// import '../../core/common/common_method.dart';
//
// import '../data sources/local/storage_utility.dart';
// import '../exceptions/firebase_auth_exception.dart';
// import '../exceptions/firebase_exception.dart';
// import '../exceptions/format_exception.dart';
// import '../exceptions/platform_exception_handler.dart';
//
// class AuthRepository extends GetxController {
//   static AuthRepository get instance => Get.find();
//   static final GoogleSignIn _googleSignIn = GoogleSignIn();
//   //final userController = Get.put(SignInController());
//   // -- Variables
//   final deviceStorage = GetStorage();
//   static final _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _db = FirebaseFirestore.instance;
//
//   User? get authUser => _auth.currentUser;
//
//   // -- Called from main.dart  on app launch
//   @override
//   void onReady() {
//     // Redirect to the appropriate screen
//    // SplashController.manageSession();
//     super.onReady();
//   }
//
//   // -- Function to share the Relevant Screen
//   screenRedirect() async {
//     final user = FirebaseAuth.instance.currentUser;
//     if (user != null) {
//       print(1);
//       // FirebaseAuth.instance.authStateChanges().listen((User? user){
//       //   // User is signed in
//       //   if (!user!.emailVerified) {
//       //     sendEmailVerification(!);
//       //   }
//       //  else {
//       // // No user is signed in
//       // print("No user currently signed in.");
//       // }
//       // });
//       // If the user is logged in
//       if (user.emailVerified) {
//         // userController.fetchUserData();
//         print(2);
//         // Initialize User Specific Data
//         if (deviceStorage.read("isFirstTime") == false)
//         //  await AppLocalStorage.init(user.uid);
//         // If the user's email is verified, navigate to the Navigation Menu
//         //Get.offAllNamed(AppRoutes.navigationMenu);
//       } else {
//         print(3);
//
//         // If the user's email is not verified, navigate to the VerifyEmailScreen
//
//         // await EmailVerificationController.sendEmail(email, generatedCode);
//         // Get.toNamed(AppRoutes.emailVerification, arguments: {
//         //   'email': _auth.currentUser?.email,
//         // });
//         print(4);
//         await FirebaseAuth.instance.signOut();
//
//         // Show Warning Message
//
//         //   _auth.currentUser!.sendEmailVerification(ActionCodeSettings(url: url));
//
//         // If the user's email is not verified, navigate to the VerifyEmailScreen
//         // Get.offAllNamed(AppRoutes.signin);
//       }
//     } else {
//       // Local Storage
//
//       // Check if it's the first time launching the app
//       print("this is local storage ${deviceStorage.read('isFirstTime')}");
//      // deviceStorage.read("isFirstTime") == true
//           // ? Get.offAllNamed(AppRoutes.signin)
//           // : Get.offAllNamed(AppRoutes.onboarding);
//
//       deviceStorage.writeIfNull("isFirstTime", true);
//     }
//   }
//
//   //? ----------------------- Email & Password sign-in -------------------------------*/
//
//   // [EmailAuthentication] - SignIn
//   Future<UserCredential> signinWithEmailAndPassword(
//     String email,
//     String password,
//   ) async {
//     try {
//       return await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//     } on FirebaseAuthException catch (e) {
//       throw AppFirebaseAuthException(e.code).message;
//     } on FirebaseException catch (e) {
//       throw AppFirebaseException(e.code).message;
//     } on FormatException catch (_) {
//       throw const FormatExceptionHandler();
//     } on PlatformException catch (e) {
//       throw PlatformExceptionHandler(e.code).message;
//     } catch (e) {
//       throw 'An unknown error occurred: $e';
//     }
//   }
//
//   // [EmailAuthentication] - REGISTER
//   Future<UserCredential> registerWithEmailAndPassword(
//       String email, String password) async {
//     try {
//       return await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//     } on FirebaseAuthException catch (e) {
//       throw AppFirebaseAuthException(e.code).message;
//     } on FirebaseException catch (e) {
//       throw AppFirebaseException(e.code).message;
//     } on FormatException catch (_) {
//       throw const FormatExceptionHandler();
//     } on PlatformException catch (e) {
//       throw PlatformExceptionHandler(e.code).message;
//     } catch (e) {
//       throw 'An unknown error occurred: $e';
//     }
//   }
//
//   // [ReAuthentication] - ReAuthenticate User
//   Future<void> reAuthenticate(String email, String password) async {
//     try {
//       // Create a credential
//       AuthCredential credential = EmailAuthProvider.credential(
//         email: email,
//         password: password,
//       );
//       // Reauthenticate
//       await _auth.currentUser?.reauthenticateWithCredential(credential);
//     } on FirebaseAuthException catch (e) {
//       throw AppFirebaseAuthException(e.code).message;
//     } on FirebaseException catch (e) {
//       throw AppFirebaseException(e.code).message;
//     } on FormatException catch (_) {
//       throw const FormatExceptionHandler();
//     } on PlatformException catch (e) {
//       throw PlatformExceptionHandler(e.code).message;
//     } catch (e) {
//       throw 'An unknown error occurred: $e';
//     }
//   }
//
//   // [Email Verification] - MAIL VERIFICATION
//   Future<void> sendEmailVerification() async {
//     try {
//       await _auth.currentUser?.sendEmailVerification();
// print(e);
//     } on FirebaseAuthException catch (e) {
//       print(e);
//       throw AppFirebaseAuthException(e.code).message;
//     } on FirebaseException catch (e) {
//       print(e);
//       throw AppFirebaseException(e.code).message;
//     } on FormatException catch (_) {
//       print(e);
//       throw const FormatExceptionHandler();
//     } on PlatformException catch (e) {
//       print(e);
//       throw PlatformExceptionHandler(e.code).message;
//     } catch (e) {
//       throw 'An unknown error occurred: $e';
//     }
//   }
//
//   // [Email Authentication] - FORGET PASSWORD
//   Future<void> sendPasswordResetEmail(String email) async {
//     try {
//       await _auth.sendPasswordResetEmail(email: email);
//     } on FirebaseAuthException catch (e) {
//       throw AppFirebaseAuthException(e.code).message;
//     } on FirebaseException catch (e) {
//       throw AppFirebaseException(e.code).message;
//     } on FormatException catch (_) {
//       throw const FormatExceptionHandler();
//     } on PlatformException catch (e) {
//       throw PlatformExceptionHandler(e.code).message;
//     } catch (e) {
//       throw 'An unknown error occurred: $e';
//     }
//   }
//
//   //? ----------------------- Socail sign-in ------------------------------------------------*/
//
//    Future<User?> signInWithGoogleMedia() async {
//     try {
//       final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
//       if (googleUser == null) {
//         CM.showSnackBar(message: "Please register first to proceed");
//         return null; // The user canceled the sign-in
//       }
//       final GoogleSignInAuthentication googleAuth =
//           await googleUser.authentication;
//
//
//       final AuthCredential credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );
//
//       final UserCredential userCredential =
//           await _auth.signInWithCredential(credential);
//       final User? user = userCredential.user;
//       print(user);
//       print(userCredential);
//       print(googleAuth);
//       print(credential);
//
//       // Check if the user's email is registered
//
//       if (user != null) {
//         print(6);
//         // Check if the user exists in Firestore
//         final userDoc = await _db.collection("Users").doc(AuthRepository.instance.authUser?.uid).get();
//         if (userDoc.exists) {
//           // User exists, proceed to the app
//           CM.showSnackBar(message: 'Successfully Login');
//           //Get.offAllNamed(AppRoutes.navigationMenu);
//           // Navigate to the main part of your app
//         } else {
//           print(7);
//           // User does not exist, sign out
//           await _auth.signOut();
//           CM.showSnackBar(
//               message:
//               'To proceed, please complete the registration process first');
//         }
//       }
//       // final List<String> registeredEmails = [
//       //   'example1@gmail.com',
//       //   'example2@gmail.com'
//       // ]; // Add your registered emails here
//       // if (user != null && registeredEmails.contains(user.email)) {
//       //   return user;
//       // } else {
//       //   // await signOut();
//       //   return null;
//       // }
//     } catch (e) {
//       print(e.toString());
//       return null;
//     }
//   }
//
//   // [Google Authentication] - GOOGLE
//   Future<UserCredential?> signInWIthGoogle() async {
//     try {// Initiate the Google sign-in process
//
//       // Trigger the authentication flow
//       final GoogleSignInAccount? userAccount = await GoogleSignIn().signIn();
//
//
//       if (userAccount == null) {
//         // The user canceled the sign-in
//         CM.showSnackBar(message: "Please register first to proceed");
//       }
//
//       // Obtain the auth details form the request
//       final GoogleSignInAuthentication? googleAccount =
//           await userAccount?.authentication;
//
//       // Create a new credential
//       final credentials = GoogleAuthProvider.credential(
//         accessToken: googleAccount?.accessToken,
//         idToken: googleAccount?.idToken,
//       );
//
//       final UserCredential userCredential =
//           await _auth.signInWithCredential(credentials);
//       final User? user = userCredential.user;
//
//       if (user != null) {
//
//         // Check if the user exists in Firestore
//         final userDoc = await _db.collection("Users").doc(AuthRepository.instance.authUser?.uid).get();
//         if (userDoc.exists) {
//           // User exists, proceed to the app
//
//
//          CM.showSnackBar(message: 'Successfully Login');
//          // Get.offAllNamed(AppRoutes.navigationMenu);
//           // Navigate to the main part of your app
//         } else {
//
//           // User does not exist, sign out
//           print(1);
//           await _auth.signOut();
//           print(2);
//           await GoogleSignIn().signOut();
//
//           print(3);
//           await FirebaseAuth.instance.signOut();
//           print(4);
//          // await user.delete();
//         //  await _deleteUser(user);
//
//           CM.showSnackBar(
//               message:
//                   'To proceed, please complete the registration process first');
//         }
//       }
//
//       // Once signed in return the UserCredential
//       return await _auth.signInWithCredential(credentials);
//     } on FirebaseAuthException catch (e) {
//       throw AppFirebaseAuthException(e.code).message;
//     } on FirebaseException catch (e) {
//       throw AppFirebaseException(e.code).message;
//     } on FormatException catch (_) {
//       throw const FormatExceptionHandler();
//     } on PlatformException catch (e) {
//       throw PlatformExceptionHandler(e.code).message;
//     } catch (e) {
//       throw 'An unknown error occurred: $e';
//     }
//   }
//
//   // [Facebook Authentication] - FACEBOOK
//
//   //? ------------------------ END sign-in ---------------------------------------------------*/
//
//   Future<void> _deleteUser(User user) async {
//     try {
//       // Delete user data from Firestore
//       await AuthRepository.instance._db.collection('Users').doc(user.uid).delete();
//
//       // Delete user from Firebase Authentication
//       await user.delete();
//
//       // Sign out from Google Sign-In and Firebase Authentication
//       await GoogleSignIn().signOut();
//       await FirebaseAuth.instance.signOut();
//     } catch (e) {
//       throw 'Error during user deletion: $e';
//     }
//   }
//   // [LogoutUser] - valid for any authentication.
//   Future<void> logout() async {
//     try {
//       await GoogleSignIn().signOut();
//       print(1);
//       // Remove the user data from the local storage
//       //await AppLocalStorage.instance().clearAll();
//
//
//       await FirebaseAuth.instance.signOut();
//
//       //Get.offAllNamed(AppRoutes.signin);
//
//     } on FirebaseAuthException catch (e) {
//       throw AppFirebaseAuthException(e.code).message;
//     } on FirebaseException catch (e) {
//       throw AppFirebaseException(e.code).message;
//     } on FormatException catch (_) {
//       throw const FormatExceptionHandler();
//     } on PlatformException catch (e) {
//       throw PlatformExceptionHandler(e.code).message;
//     } catch (e) {
//       throw 'An unknown error occurred: $e';
//     }
//   }
//
//   Future<void> logoutFromVirfyScreen() async {
//     try {
//       await GoogleSignIn().signOut();
//       await FirebaseAuth.instance.signOut();
//      /// Get.offAll(() => const SignInScreen());
//     } on FirebaseAuthException catch (e) {
//       throw AppFirebaseAuthException(e.code).message;
//     } on FirebaseException catch (e) {
//       throw AppFirebaseException(e.code).message;
//     } on FormatException catch (_) {
//       throw const FormatExceptionHandler();
//     } on PlatformException catch (e) {
//       throw PlatformExceptionHandler(e.code).message;
//     } catch (e) {
//       throw 'An unknown error occurred: $e';
//     }
//   }
//
//   // [Delete User] - Remove user auth & Firebase account.
//   Future<void> deleteAccount() async {
//     try {
//      // await UserRepository.instance.removeUserRecord(_auth.currentUser!.uid);
//       await _auth.currentUser?.delete();
//     //  Get.offAll(() => const SignInScreen());
//     } on FirebaseAuthException catch (e) {
//       throw AppFirebaseAuthException(e.code).message;
//     } on FirebaseException catch (e) {
//       throw AppFirebaseException(e.code).message;
//     } on FormatException catch (_) {
//       throw const FormatExceptionHandler();
//     } on PlatformException catch (e) {
//       throw PlatformExceptionHandler(e.code).message;
//     } catch (e) {
//       throw 'An unknown error occurred: $e';
//     }
//   }
//
//   // [Change Password] - Change user password
//   Future<void> changePassword(String oldPassword, newPassword) async {
//     try {
//       // Create a credential
//       AuthCredential credential = EmailAuthProvider.credential(
//         email: _auth.currentUser!.email!,
//         password: oldPassword,
//       );
//       // Verifing User and If Verified Updating Password
//       await _auth.currentUser?.reauthenticateWithCredential(credential).then(
//             (value) =>
//                 _auth.currentUser?.updatePassword(newPassword).then((value) {
//               // Redirecting
//               Get.back();
//             }),
//           );
//     } on FirebaseAuthException catch (e) {
//       throw AppFirebaseAuthException(e.code).message;
//     } on FirebaseException catch (e) {
//       throw AppFirebaseException(e.code).message;
//     } on FormatException catch (_) {
//       throw const FormatExceptionHandler();
//     } on PlatformException catch (e) {
//       throw PlatformExceptionHandler(e.code).message;
//     } catch (e) {
//       throw 'An unknown error occurred: $e';
//     }
//   }
// }
