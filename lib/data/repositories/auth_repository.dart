import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:roomate/data/repositories/user_repository.dart';
import '../../commonModals/user_model/userModel.dart';
import '../../core/routes/route_constant.dart';
import '../../features/sign_in/view/controller/signin_controller.dart';
import '../../features/sign_up/controller/signup_controller.dart';
import '../../repository/userRepository.dart';
import '../data sources/local/app_local_storage.dart';
import '../exceptions/firebase_auth_exception.dart';
import '../exceptions/firebase_exception.dart';
import '../exceptions/format_exception.dart';
import '../exceptions/platform_exception_handler.dart';

class AuthRepository extends GetxController {
  static AuthRepository get instance => Get.find(); //singleton pattern
  static final GoogleSignIn _googleSignIn = GoogleSignIn();
  static final userController = Get.put(SignupController());
  // -- Variables
  final deviceStorage = GetStorage();
  static final _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final UserRepository2 userRepository = Get.put(UserRepository2());
  User? get authUser => _auth.currentUser;

  // -- Called from main.dart  on app launch
  @override
  void onReady() {
    // Redirect to the appropriate screen
    //SplashController.manageSession();
    super.onReady();
  }

  // -- Function to share the Relevant Screen
  // screenRedirect() async {
  //   final user = FirebaseAuth.instance.currentUser;
  //   if (user != null) {
  //     FirebaseAuth.instance.authStateChanges().listen((User? user) {
  //       // User is signed in
  //       if (!user!.emailVerified) {
  //         sendEmailVerification();
  //       } else {
  //         // No user is signed in
  //         print("No user currently signed in.");
  //       }
  //     });
  //     // If the user is logged in
  //     if (user.emailVerified) {
  //       await userController.fetchUserData();
  //
  //       bool? status = userController.user.value.status;
  //       if (status == true) {
  //         // Initialize User Specific Data
  //         if (deviceStorage.read("isFirstTime") == false)
  //           await AppLocalStorage.init(user.uid);
  //         // If the user's email is verified, navigate to the Navigation Menu
  //         // Get.offAllNamed(AppRoutes.navigationMenu);
  //         // Navigator.pu
  //       } else {}
  //     } else {
  //       // If the user's email is not verified, navigate to the VerifyEmailScreen
  //
  //       // await EmailVerificationController.sendEmail(email, generatedCode);
  //       // Get.toNamed(AppRoutes.emailVerification, arguments: {
  //       //   'email': _auth.currentUser?.email,
  //       // });
  //       print(4);
  //       await FirebaseAuth.instance.signOut();
  //
  //       // Show Warning Message
  //
  //       //   _auth.currentUser!.sendEmailVerification(ActionCodeSettings(url: url));
  //
  //       // If the user's email is not verified, navigate to the VerifyEmailScreen
  //       // Get.offAllNamed(AppRoutes.signin);
  //     }
  //   } else {
  //     // Local Storage
  //
  //     // Check if it's the first time launching the app
  //
  //     deviceStorage.read("isFirstTime") == true;
  //     // ? Get.offAllNamed(AppRoutes.signin)
  //     // : Get.offAllNamed(AppRoutes.onboarding);
  //
  //     deviceStorage.writeIfNull("isFirstTime", true);
  //   }
  // }

  //? ----------------------- Email & Password sign-in -------------------------------*/

  // [EmailAuthentication] - SignIn
  // Future<UserCredential> signinWithEmailAndPassword(
  //     String email,
  //     String password,
  //     ) async {
  //   try {
  //     return await _auth.signInWithEmailAndPassword(
  //       email: email,
  //       password: password,
  //     );
  //   } on FirebaseAuthException catch (e) {
  //     throw AppFirebaseAuthException(e.code).message;
  //   } on FirebaseException catch (e) {
  //     throw AppFirebaseException(e.code).message;
  //   } on FormatException catch (_) {
  //     throw const FormatExceptionHandler();
  //   } on PlatformException catch (e) {
  //     throw PlatformExceptionHandler(e.code).message;
  //   } catch (e) {
  //     throw 'An unknown error occurred: $e';
  //   }
  // }

  // [EmailAuthentication] - REGISTER
  Future<UserCredential> registerWithEmailAndPassword(
      String email, String password) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e, stacktrace) {
      print("Stacktrace auth: $stacktrace");
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  // [ReAuthentication] - ReAuthenticate User
  Future<void> reAuthenticate(String email, String password) async {
    try {
      // Create a credential
      AuthCredential credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );
      // Reauthenticate
      await _auth.currentUser?.reauthenticateWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  // [Email Verification] - MAIL VERIFICATION
  Future<void> sendEmailVerification() async {
    try {
      await _auth.currentUser?.sendEmailVerification();
      print(e);
    } on FirebaseAuthException catch (e) {
      print(e);
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      print(e);
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      print(e);
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      print(e);
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  // [Email Authentication] - FORGET PASSWORD
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e, stackTrace) {
      throw 'An unknown error occurred: $e ,$stackTrace';
    }
  }

  //? ----------------------- Socail sign-in ------------------------------------------------*/

  // Future<User?> signInWithGoogleMedia() async {
  //   try {
  //     final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
  //     if (googleUser == null) {
  //       //CM.showSnackBar(message: "Please register first to proceed");
  //       return null; // The user canceled the sign-in
  //     }
  //     final GoogleSignInAuthentication googleAuth =
  //     await googleUser.authentication;
  //
  //     final AuthCredential credential = GoogleAuthProvider.credential(
  //       accessToken: googleAuth.accessToken,
  //       idToken: googleAuth.idToken,
  //     );
  //
  //     final UserCredential userCredential =
  //     await _auth.signInWithCredential(credential);
  //     final User? user = userCredential.user;
  //     print(user);
  //     print(userCredential);
  //     print(googleAuth);
  //     print(credential);
  //
  //     // Check if the user's email is registered
  //
  //     if (user != null) {
  //       print(6);
  //       // Check if the user exists in Firestore
  //       final userDoc = await _db
  //           .collection("Users")
  //           .doc(AuthRepository.instance.authUser?.uid)
  //           .get();
  //       if (userDoc.exists) {
  //         // User exists, proceed to the app
  //         // CM.showSnackBar(message: 'Successfully Login');
  //         // Get.offAllNamed(AppRoutes.navigationMenu);
  //         // Navigate to the main part of your app
  //       } else {
  //         print(7);
  //         // User does not exist, sign out
  //         await _auth.signOut();
  //         // CM.showSnackBar(
  //         //  message:
  //         // 'To proceed, please complete the registration process first');
  //       }
  //     }
  //   } catch (e) {
  //     print(e.toString());
  //     return null;
  //   }
  // }

  Future<UserCredential?> signInWIthGoogle(
      GoRouter router, BuildContext context) async {
    try {
      // Trigger the Google sign-in process
      print(1);
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if (googleUser == null) {
        // The user canceled the sign-in
        SignupController.showSnackBar(context, "Registration/Login Failed",
            isError: true);

        SnackBar(
          content: Text("Please register first to proceed"),
        );

        return null;
      }
      print(3);

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;
      print(4);
      // Create a new credential
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      print(5);
      // Sign in the user with the credential
      final UserCredential userCredential =
      await _auth.signInWithCredential(credential);
      print(6);
      final User? user = userCredential.user;

      print(
          ' --------${user?.email} and ${user?.displayName} , ${user?.phoneNumber}');
      print(7);
      if (user != null) {
        // Fetch the FCM device token
        String? deviceToken = await FirebaseMessaging.instance.getToken();

        // Check if the user exists in Firestore
        final userDoc = await _db.collection("Users").doc(user.uid).get();
        print(8);
        if (userDoc.exists) {
          // User exists in Firestore
          // Check if the device token already exists
          List<dynamic> deviceTokens = userDoc['device_token'] ?? [];
          bool status = userDoc['status'] ?? true;
          if (status == true) {
            if (deviceToken != null && !deviceTokens.contains(deviceToken)) {
              // Store the new device token if it doesn't exist
              await _db.collection("Users").doc(user.uid).update({
                'device_token': FieldValue.arrayUnion([deviceToken]),
                'isAppleRegistered': false,
              });
            }

            // Navigate to the home screen only on successful login
            //CM.showSnackBar(message: 'Successfully Logged In');
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Account Logged in Successfully...'),
                duration: Duration(seconds: 4),
              ),
            );

            router.goNamed(RouteConstants.tell_us_about_ur_screen);
            return userCredential;
          } else {
            // CM.showSnackBar(
            //     message:
            //     'Your account has been blocked. For support, kindly reach out to the Mostly Event Team.',
            //     duration: Duration(seconds: 4));
          }
        } else {
          final newUser = UserModal(
            status: true,
            isRegistered: false,
            userData: UserData(
              userId: userCredential.user!.uid.toString(),
              name: user.displayName ?? '',
              email: user.email ?? '',
              phone: 0,
              userImage: user.photoURL ?? '',
              address: '',
              createdAt: DateTime.now(),
            ),
            deviceToken: <String>[],
          );

          await _db
              .collection("Users")
              .doc(newUser.userData.userId)
              .set(newUser.toJson());
          print(5);
          router.goNamed(RouteConstants.tell_us_about_ur_screen);
          // User does not exist in Firestore, sign out and prompt registration

          // CM.showSnackBar(
          //   message:
          //   'To proceed, please complete the registration process first',
          // );
        }
      }
    } on FirebaseAuthException catch (e) {
      // Handle FirebaseAuth-specific exceptions
      //CM.showSnackBar(message: 'Authentication error: ${e.message}');
    } on FirebaseException catch (e) {
      // Handle Firestore-specific exceptions
      // CM.showSnackBar(message: 'Firestore error: ${e.message}');
    } catch (e, stackTrace) {
      // Handle any other generic errors
      print('google sigin error ${e} and $stackTrace ');
      // CM.showSnackBar(message: 'An error occurred: $e');
    }

    // Return null if the login process fails
    return null;
  }

  Future<UserCredential?> signInWIthGoogleUserExistOrNot(
      BuildContext context) async {
    final SigninController controller = Get.put(SigninController());
    try {

      // Set loading state to true
      controller.isLoadingGmail.value = true;

      print("-------------Logout first");
      await _googleSignIn.signOut();
      await _auth.signOut();

      // Trigger the Google sign-in process
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if (googleUser == null) {
        // The user canceled the sign-in
        SignupController.showSnackBar(context, "Registration/Login Failed",
            isError: true);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please register first to proceed"),
          ),
        );

        // Set loading state to false
        controller.isLoadingGmail.value = false;

        return null;
      }

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      // Create a new credential
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in the user with the credential
      final UserCredential userCredential =
      await _auth.signInWithCredential(credential);
      final User? user = userCredential.user;

      if (user != null) {
        // Fetch the FCM device token
        String? deviceToken = await FirebaseMessaging.instance.getToken();

        // Check if the user exists in Firestore
        final userDoc = await _db.collection("Users").doc(user.uid).get();

        if (userDoc.exists) {
          // User exists in Firestore, fetch the user data and update token
          UserModal fetchedUser = await userRepository.fetchUserDetails();
          userController.user.value = fetchedUser;

          List<dynamic> deviceTokens = userDoc['device_token'] ?? [];
          bool isRegistered = userDoc['isRegistered'] ?? false;
          bool status = userDoc['status'] ?? true;

          controller.saveFCMToken(context: context);

          if (status == true) {
            if (deviceToken != null && !deviceTokens.contains(deviceToken)) {
              // Store the new device token if it doesn't exist
              await _db.collection("Users").doc(user.uid).update({
                'device_token': FieldValue.arrayUnion([deviceToken]),
              });
            }
            await _db.collection("Users").doc(user.uid).update({
              'isAppleRegistered': false,
              "deactivate": false,
            });
            // Navigate to the home screen only on successful login
            // ScaffoldMessenger.of(context).showSnackBar(
            //   const SnackBar(
            //     content: Text('Account Logged in Successfully...'),
            //     duration: Duration(seconds: 4),
            //   ),
            // );

            isRegistered ?
            context.goNamed(RouteConstants.custom_bottom_bar) : context.goNamed(RouteConstants.tell_us_about_ur_screen);
            return userCredential;
          } else {
            // Handle account blocked scenario
            SignupController.showSnackBar(
              context,
              'Please Create an account...',
              isError: true,
            );
          }
        } else {
          // If the user does not exist in Firestore, add new user data to Firestore
          final newUser = UserModal(
            status: true,
            userData: UserData(
              userId: userCredential.user!.uid.toString(),
              name: user.displayName ?? '',
              email: user.email ?? '',
              phone: 0,
              userImage: user.photoURL ?? '',
              address: '',
              createdAt: DateTime.now(),
            ),
            deviceToken: deviceToken != null ? [deviceToken] : [],
            isRegistered: false,
          );

          await _db
              .collection("Users")
              .doc(newUser.userData.userId)
              .set(newUser.toJson());

          // Navigate to tell us about yourself screen
          // SignupController.showSnackBar(
          //   context,
          //   'Account Created Successfully...',
          //   isError: false,
          // );
          context.goNamed(RouteConstants.tell_us_about_ur_screen);
        }
      }
    } on FirebaseAuthException catch (e) {
      // Handle FirebaseAuth-specific exceptions
      SignupController.showSnackBar(
          context, 'Authentication error: ${e.message}',
          isError: true);
    } on FirebaseException catch (e) {
      // Handle Firestore-specific exceptions
      SignupController.showSnackBar(context, 'Firestore error: ${e.message}',
          isError: true);
    } catch (e, stackTrace) {
      // Handle any other generic errors
      print('google sign-in error: $e and $stackTrace');
      SignupController.showSnackBar(context, 'An error occurred: $e',
          isError: true);
    } finally {
      // Set loading state to false
      controller.isLoadingGmail.value = false;
    }

    // Return null if the login process fails
    return null;
  }

  // -- Apple Login
  // Future<UserCredential?> signInWIthApple(BuildContext context) async {
  //   final SigninController controller = Get.put(SigninController());
  //   try {
  //     controller.isLoadingApple.value = true;
  //     final appleCredential = await SignInWithApple.getAppleIDCredential(
  //       scopes: [
  //         AppleIDAuthorizationScopes.email,
  //         AppleIDAuthorizationScopes.fullName,
  //       ],
  //     );
  //     //  print("----------------apple name : ${appleCredential.givenName} -------apple email : ${appleCredential.email} -----------${appleCredential.authorizationCode}${appleCredential.identityToken}${appleCredential.familyName}------");
  //     // AppleNameEmailController appleNameEmailController = Get.put(AppleNameEmailController());
  //     // appleNameEmailController.name.value = appleCredential.givenName ?? "";
  //     // appleNameEmailController.email.value = appleCredential.email ?? "";
  //
  //     final oauthCredential = OAuthProvider("apple.com").credential(
  //       idToken: appleCredential.identityToken,
  //       accessToken: appleCredential.authorizationCode,
  //     );
  //
  //     // Sign in to Firebase
  //     final userCredential =
  //     await FirebaseAuth.instance.signInWithCredential(oauthCredential);
  //
  //     final User? user = userCredential.user;
  //
  //     print(
  //         'User Details --------${user?.email} and ${user?.displayName} , ${user?.phoneNumber} , ${user?.uid}');
  //
  //     if (user != null) {
  //       // Fetch the FCM device token
  //       String? deviceToken = await FirebaseMessaging.instance.getToken();
  //
  //       // Check if the user exists in Firestore
  //       final userDoc = await _db.collection("Users").doc(user.uid).get();
  //
  //       if (userDoc.exists) {
  //         // User exists in Firestore, fetch the user data and update token
  //         UserModal fetchedUser = await userRepository.fetchUserDetails();
  //         userController.user.value = fetchedUser;
  //
  //
  //
  //         // List<dynamic> deviceTokens = userDoc['device_token'] ?? [];
  //         bool isRegistered = userDoc['isRegistered'] ?? false;
  //
  //         controller.saveFCMToken(context: context);
  //
  //         // if (isRegistered == true) {
  //         //   if (deviceToken != null && !deviceTokens.contains(deviceToken)) {
  //         //     // Store the new device token if it doesn't exist
  //         //     await _db.collection("Users").doc(user.uid).update({
  //         //       'device_token': FieldValue.arrayUnion([deviceToken]),
  //         //     });
  //         //   }
  //         //
  //         //   context.goNamed(RouteConstants.apple_name_email_screen);
  //         //   return userCredential;
  //         // } else if (isRegistered == false) {
  //         //   context.goNamed(RouteConstants.tell_us_about_ur_screen);
  //         // }
  //         // else {
  //         //   // Handle account blocked scenario
  //         //   SignupController.showSnackBar(
  //         //     context,
  //         //     'Please Create an account...',
  //         //     isError: true,
  //         //   );
  //         // }
  //
  //
  //         if (userDoc.exists) {
  //           isRegistered
  //               ? context.goNamed(RouteConstants.custom_bottom_bar)
  //               : context.goNamed(RouteConstants.tell_us_about_ur_screen);
  //         }
  //
  //       } else {
  //         // If the user does not exist in Firestore, add new user data to Firestore
  //         final newUser = UserModal(
  //           status: true,
  //           userData: UserData(
  //             userId: userCredential.user!.uid.toString(),
  //             name: user.displayName ?? '',
  //             email: user.email ?? '',
  //             phone: 0,
  //             userImage: user.photoURL ?? '',
  //             address: '',
  //             createdAt: DateTime.now(),
  //           ),
  //           deviceToken: deviceToken != null ? [deviceToken] : [],
  //           isRegistered: false,
  //         );
  //
  //         final isAppleRegistered = {
  //           'isAppleRegistered': true,
  //         };
  //         await _db
  //             .collection("Users")
  //             .doc(newUser.userData.userId)
  //             .set(newUser.toJson(), );
  //         await _db
  //             .collection("Users")
  //             .doc(newUser.userData.userId)
  //             .set(isAppleRegistered, SetOptions(merge: true));
  //
  //
  //         context.goNamed(RouteConstants.tell_us_about_ur_screen);
  //       }
  //     }
  //   } catch (e, stackTrace) {
  //     print('Apple sign-in error: ${e} and $stackTrace ');
  //   } finally {
  //     controller.isLoadingApple.value = false;
  //   }
  //
  //   // Return null if the login process fails
  //   return null;
  // }

  // [LogoutUser] - valid for any authentication.

  Future<void> logout(BuildContext context) async {
    try {
      // Fetch the current user
      final User? user = FirebaseAuth.instance.currentUser;

      // Fetch the current FCM device token
      // print(1);
      String? deviceToken = await FirebaseMessaging.instance.getToken();
      // print(2);
      if (user != null && deviceToken != null) {
        // Remove the device token from Firestore
        final userDocRef =
        FirebaseFirestore.instance.collection('Users').doc(user.uid);
        // print(3);
        await userDocRef.update({
          'device_token': FieldValue.arrayRemove([deviceToken])
        });
        await userDocRef.update({
          'fcm_token': FieldValue.arrayRemove([deviceToken])
        });
        await FirebaseMessaging.instance.deleteToken();
      }
      // print(4);
      // Sign out from Google Sign-In if applicable
      await GoogleSignIn().signOut();

      // Sign out from Firebase Auth
      await FirebaseAuth.instance.signOut();
      // print(6);

      // Navigate to the login screen
      if (context.mounted) {
        context.goNamed(RouteConstants.signin_screen);
        SignupController.showSnackBar(
          context,
          "Successfully Logged Out",
          isError: false,
        );
      } else {
        _showSnackbar(
            message: 'Navigation context is not valid.', context: context);
        debugPrint("Navigation context is not valid.");
      }

      // Navigate to the sign-in screen
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e, s) {
      _showSnackbar(message: 'An unknown error occurred: $e', context: context);
      print("Logout Error:  $e and $s");
      throw 'An unknown error occurred: $e';
    }
  }

  // Method to show Snackbar
  void _showSnackbar({required String message, required BuildContext context}) {
    context != null
        ? ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    )
        : null;
  }

  Future<void> logoutFromVerifyScreen() async {
    try {
      await GoogleSignIn().signOut();
      await FirebaseAuth.instance.signOut();
      // Get.offAll(() => const SignInScreen());
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  // [Change Password] - Change user password
  Future<void> changePassword(String oldPassword, newPassword) async {
    try {
      // Create a credential
      AuthCredential credential = EmailAuthProvider.credential(
        email: _auth.currentUser!.email!,
        password: oldPassword,
      );
      // Verifing User and If Verified Updating Password
      await _auth.currentUser?.reauthenticateWithCredential(credential).then(
            (value) =>
            _auth.currentUser?.updatePassword(newPassword).then((value) {
              // Redirecting
              Get.back();
            }),
      );
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }
}