import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:roomate/features/sign_in/view/controller/otp_user_exist_controller.dart';

import '../../../../core/routes/route_constant.dart';
import '../../../../core/snackBar/mySncakBar.dart';
import '../../../../data/services/notifications/notification_service.dart';

// Controller with additional validation logic
class SigninController extends GetxController {
  static SigninController get instance => Get.find();
  final TextEditingController contactController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var isLoadingContact = false.obs;
  var isLoadingGmail = false.obs;
  var isLoadingApple = false.obs;
  var verificationId = ''.obs;
  // var autoVerify = false.obs;
  // var verificationId = ''.obs;
  var contactError = ''.obs;
  RxString mobileNo = ''.obs;
 // var isRegistered = false.obs;

  // Method to validate contact number
  // void validateContactNumber() {
  //   String contactNumber = contactController.text.trim();

  //   if (!contactNumber.startsWith('+91')) {
  //     contactController.text = '+91' + contactNumber;
  //     // contactController.selection = TextSelection.fromPosition(
  //     //   TextPosition(offset: contactController.text.length),
  //     // );
  //   }

  //   if (contactNumber.length != 13 ||
  //       !RegExp(r'^\+91\d{10}$').hasMatch(contactController.text)) {
  //     contactError.value = 'Please enter a valid 10-digit number';
  //   } else {
  //     contactError.value = '';
  //   }
  // }

//   void validateContactNumber() {
//   String contactNumber = contactController.text.trim();
//
//   // Ensure the input always starts with +91
//   if (!contactNumber.startsWith('+91')) {
//     contactController.text = '+91';
//     contactController.selection = TextSelection.fromPosition(
//       TextPosition(offset: contactController.text.length),
//     );
//   }
//
//   // Validate the number length and format
//   if (contactNumber.length < 13) {
//     contactError.value = 'Please enter a valid 10-digit number';
//   } else if (!RegExp(r'^\+91\d{10}$').hasMatch(contactNumber)) {
//     contactError.value = 'Please enter a valid 10-digit number';
//   } else {
//     contactError.value = '';
//   }
// }

  void validateContactNumber() {
    String number = contactController.text.trim();
    if (number.length != 10) {
      contactError.value = 'Please enter a valid 10-digit number';
    } else {
      contactError.value = '';
    }
  }

  // Method to check if the user already exists
  Future<bool> checkIfUserExists(String contactNumber) async {
    String normalizedContact = contactNumber.replaceFirst('+91', '91');
    int contactNumberAsInt = int.tryParse(normalizedContact) ?? 0;

    print('Querying for phone number: $contactNumberAsInt');

    final QuerySnapshot result = await _firestore
        .collection('Users')
        .where('user_data.phone', isEqualTo: contactNumberAsInt)
        .get();

    if (result.docs.isNotEmpty) {
      // Phone number exists
      print('Phone number exists in the database.');
    } else {
      // Phone number does not exist
      print('Phone number does not exist.');
    }
    return result.docs.isNotEmpty;
  }

  Future<void>signinFuction({required BuildContext context})async{
    try {
      if (mobileNo.value.length != 13) return;

      isLoadingContact.value = true;
      context.loaderOverlay.show();
      bool userExists = await checkIfUserExists(
          contactController.text.trim());

      if (userExists) {
        // User exists, proceed with sending OTP

        await sendOtp(context: context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
                'User not found. Please sign up first.'),
            backgroundColor: Colors.red,
          ),
        );

      }
      isLoadingContact.value = false;
    }  catch (e) {
      // TODO
    }finally{

    }
  }

  // Method to send OTP
  Future<void> sendOtp({required BuildContext context}) async {
    // autoVerify.value = false;
    String contactNumber = ('+91${contactController.text.trim()}');

    if (contactNumber.isEmpty || contactError.value.isNotEmpty) {
      contactError.value = "Enter a valid contact number.";
      return;
    }

    isLoadingContact.value = true;

    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: contactNumber,

        // verificationCompleted: (PhoneAuthCredential credential) async {
        //   log('-----------Verification completed---------');
        //   /////
        //   UserCredential userCredential =
        //   await _auth.signInWithCredential(credential);
        //
        //   if (userCredential.user != null) {
        //     // User successfully logged in
        //     String userId = userCredential.user!.uid;
        //
        //   DocumentSnapshot userDoc =
        //   await _firestore.collection('Users').doc(userId).get();
        //
        //   if (userDoc.exists) {
        //     Map<String, dynamic> userData =
        //     userDoc.data() as Map<String, dynamic>;
        //
        //     await _firestore.collection('Users').doc(userCredential.user!.uid).set({
        //       'isAppleRegistered': false,
        //     }, SetOptions(merge: true));
        //     log("---------we are in otp verication auto");
        //     if (userData['isRegistered'] == true) {
        //       await saveFCMToken(context: context);
        //       // If the user is registered, navigate to the home screen
        //
        //       context.goNamed(RouteConstants.custom_bottom_bar);
        //     }else {
        //       context.goNamed(RouteConstants.tell_us_about_ur_screen);
        //     }
        //   } else {
        //     // If user document doesn't exist, show error
        //     contactError.value = "Account not exists. Please sign up instead.";
        //     _showSnackbar(message: contactError.value, context: context);
        //   }
        //
        //   }
        //
        //   context.loaderOverlay.hide();
        // },

        ///autoverify logics added ---
        verificationCompleted:(PhoneAuthCredential credential){
          // autoVerify.value = true;
          // whenAutoVerifyOtp(credential, context);
        },

        verificationFailed: (FirebaseAuthException e) {
          print('Verification failed: ${e.message}');
          isLoadingContact.value = false;
          context.loaderOverlay.hide();
          contactError.value =
              e.message ?? "Verification failed due to an unknown error.";
          _showSnackbar(message: contactError.value, context: context);
        },

        codeSent: (String verId, int? resendToken) {
          print('OTP code sent successfully $verId');
          verificationId.value = verId;
          isLoadingContact.value = false;
          context.loaderOverlay.hide();
          if (context.mounted) {
            context.push(AppRoutes.otp_user_exist_screen);
            return ;
          }
        },

        codeAutoRetrievalTimeout: (String verId) {
          print('OTP code auto retrieval timeout $verId');
          verificationId.value = verId;
          isLoadingContact.value = false;
          context.loaderOverlay.hide();
          // if (context.mounted) {
          //   context.push(AppRoutes.otp_user_exist_screen);
          // }
        },
      );
    } catch (e) {
      isLoadingContact.value = false;
      context.loaderOverlay.hide();
      contactError.value = "Error while sending OTP. $e";
      _showSnackbar(message: contactError.value, context: context);
    }

  }

  Future<void> verifyOtpAndLogin({
    required BuildContext context,
    required String otp,
  }) async {


    if (otp.isEmpty) {
      contactError.value = "Enter the OTP.";
      return;
    }

    isLoadingContact.value = true;
    var otpController2 = Get.put(OtpUserExistController());
    try {
      // Verify the OTP and get the credentials
      otpController2.showResendButton.value = false;

      // Check if OTP is already automatically verified
      if (verificationId.value.isEmpty) {
        log("--------------verificationId.value.isEmpty ${verificationId.value.isEmpty}");
        contactError.value = "OTP session expired, please try again.";
        _showSnackbar(message: contactError.value, context: context);
        otpController2.showResendButton.value = true;
        return;
      }

      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId.value,
        smsCode: otp,
      );

      // Sign in the user with the credentials
      UserCredential userCredential =
      await _auth.signInWithCredential(credential);

      if (userCredential.user != null) {
        // User successfully logged in
        String userId = userCredential.user!.uid;
        // Check if the user is registered in Firestore
        DocumentSnapshot userDoc =
        await _firestore.collection('Users').doc(userId).get();

        if (userDoc.exists) {
          Map<String, dynamic> userData =
          userDoc.data() as Map<String, dynamic>;

          await _firestore.collection('Users').doc(userCredential.user!.uid).set({
            'isAppleRegistered': false,
          }, SetOptions(merge: true));
          // isRegistered.value = userData['isRegistered'];
          if (userData['isRegistered'] == true) {
            await saveFCMToken(context: context);
            // If the user is registered, navigate to the home screen
            context.goNamed(RouteConstants.custom_bottom_bar);
          }else {
            context.goNamed(RouteConstants.tell_us_about_ur_screen);
          }
        } else {
          // If user document doesn't exist, show error
          contactError.value = "Account not exists. Please sign up instead.";
          _showSnackbar(message: contactError.value, context: context);
        }
      } else {
        // Handle case where userCredential.user is null
        _showSnackbar(message:"Failed to log in. User not found.", context: context);
        return;
      }

      isLoadingContact.value = false;
    } catch (e) {

      isLoadingContact.value = false;
      contactError.value = "Invalid OTP or login failed. $e";
      _showSnackbar(context: context, message: contactError.value);
      otpController2.showResendButton.value = true;
      otpController2.startTimer();
    }
  }

//   Future<void> whenAutoVerifyOtp(PhoneAuthCredential credential , BuildContext context) async {
//   log('-----------Verification completed---------');
//   print('-----------Verification completed---------');
//   /////
//   UserCredential userCredential =
//   await _auth.signInWithCredential(credential);
//
//   if (userCredential.user != null) {
//   // User successfully logged in
//   String userId = userCredential.user!.uid;
//
//   DocumentSnapshot userDoc =
//   await _firestore.collection('Users').doc(userId).get();
//
//   if (userDoc.exists) {
//   Map<String, dynamic> userData =
//   userDoc.data() as Map<String, dynamic>;
//
//   await _firestore.collection('Users').doc(userCredential.user!.uid).set({
//   'isAppleRegistered': false,
//   }, SetOptions(merge: true));
//   log("---------we are in otp verication auto");
//   print("---------we are in otp verication auto");
//   if (userData['isRegistered'] == true) {
//   await saveFCMToken(context: context);
//   // If the user is registered, navigate to the home screen
//
//   context.goNamed(RouteConstants.custom_bottom_bar);
//   }else {
//   context.goNamed(RouteConstants.tell_us_about_ur_screen);
//   }
//   } else {
//   // If user document doesn't exist, show error
//   contactError.value = "Account not exists. Please sign up instead.";
//   _showSnackbar(message: contactError.value, context: context);
//   }
//
//   }
//
//   context.loaderOverlay.hide();
// }

  // Method to show Snackbar
  void _showSnackbar({required String message, required BuildContext context}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  void dispose() {
    contactController.dispose();
    otpController.dispose();
    super.dispose();
  }

  Future<void> saveFCMToken({
    required BuildContext context,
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
            (docSnapshot.data() as Map<String, dynamic>)
                .containsKey('fcm_token')) {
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
      }, SetOptions(merge: true));
      // Navigate to the next screen
    } catch (e, stackT) {
      MySnackBar.showError(message: "Error : $e ", context: context);
    }
  }
}
