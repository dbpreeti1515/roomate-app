import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/features/otp_screen/controller/otp_controller.dart';
import 'package:roomate/features/sign_in/view/controller/otp_user_exist_controller.dart';
import '../../../core/routes/route_constant.dart';

// Controller with additional validation logic
class SignupContactController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final TextEditingController contactController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  var isLoading = false.obs;
  var verificationId = ''.obs;
  var contactError = ''.obs;
  var mobileNo = ''.obs;

  // Method to validate contact number
  void validateContactNumber() {
    String number = contactController.text.trim();
    if (number.length != 10) {
      contactError.value = 'Please enter a valid 10-digit number';
    } else {
      contactError.value = '';
    }
  }

  // void validateContactNumber() {
  //   String contactNumber = contactController.text.trim();
  //
  //   if (!contactNumber.startsWith('+91')) {
  //     contactController.text = '+91' + contactNumber;
  //     contactController.selection = TextSelection.fromPosition(
  //       TextPosition(offset: contactController.text.length),
  //     );
  //   } else if (contactNumber.length != 13) {
  //     contactError.value = 'Please enter a valid 10-digit number';
  //   } else {
  //     contactError.value = '';
  //   }
  // }

  // Method to send OTP

  Future<void> sendOtp({
    required BuildContext context,
    bool skipUserCheck = false,
  }) async {
    String contactNumber = '+91${contactController.text.trim()}';

    if (contactNumber.isEmpty || contactError.value.isNotEmpty) {
      contactError.value = "Enter a valid contact number.";
      return;
    }

    isLoading.value = true;

    try {
      if (!skipUserCheck) {
        QuerySnapshot userQuery = await _firestore
            .collection('Users')
            .where('user_data.phone', isEqualTo: int.tryParse(contactNumber))
            .limit(1)
            .get();

        if (userQuery.docs.isNotEmpty) {
          isLoading.value = false;
          contactError.value = "User already exists. Please log in instead.";
          _showSnackbar(message: contactError.value, context: context);
          return;
        }
      }

      await _auth.verifyPhoneNumber(
        phoneNumber: contactNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          // await _auth.signInWithCredential(credential);
          print("--------auto verification off intentionally....");
        },
        verificationFailed: (FirebaseAuthException e) {
          isLoading.value = false;
          contactError.value =
              e.message ?? "Verification failed due to an unknown error.";
          _showSnackbar(message: contactError.value, context: context);
        },
        codeSent: (String verId, int? resendToken) {
          print('OTP code sent successfully $verId');
          verificationId.value = verId;
          isLoading.value = false;
        },
        codeAutoRetrievalTimeout: (String verId) {
          verificationId.value = verId;
          isLoading.value = false;
        },
      );
    } catch (e) {
      isLoading.value = false;
      contactError.value = "Error while sending OTP. $e";
      _showSnackbar(message: contactError.value, context: context);
    }
  }

  // Method to send OTP
  Future<void> sendOtpFromLogin(
      {required BuildContext context, bool skipUserCheck = false}) async {
    String contactNumber = contactController.text.trim();

    if (contactNumber.isEmpty || contactError.value.isNotEmpty) {
      contactError.value = "Enter a valid contact number.";
      return;
    }

    isLoading.value = true;

    try {
      if (!skipUserCheck) {
        QuerySnapshot userQuery = await _firestore
            .collection('Users')
            .where('user_data.phone', isEqualTo: int.tryParse(contactNumber))
            .limit(1)
            .get();

        if (userQuery.docs.isNotEmpty) {
          isLoading.value = false;
          contactError.value = "User already exists. Please log in instead.";
          _showSnackbar(message: contactError.value, context: context);
          return;
        }
      }

      await _auth.verifyPhoneNumber(
        phoneNumber: contactNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.signInWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          isLoading.value = false;
          contactError.value =
              e.message ?? "Verification failed due to an unknown error.";
          _showSnackbar(message: contactError.value, context: context);
        },
        codeSent: (String verId, int? resendToken) {
          print('OTP code sent successfully $verId');
          verificationId.value = verId;
          isLoading.value = false;
        },
        codeAutoRetrievalTimeout: (String verId) {
          verificationId.value = verId;
          isLoading.value = false;
        },
      );
    } catch (e) {
      isLoading.value = false;
      contactError.value = "Error while sending OTP. $e";
      _showSnackbar(message: contactError.value, context: context);
    }
  }

  // Method to verify OTP and create user in Firestore
  Future<void> verifyOtpAndSignUp(
      {required BuildContext context,
        required String otp,
        required bool alreadyExist}) async {
    if (otp.isEmpty) {
      contactError.value = "Enter the OTP.";
      return;
    }

    isLoading.value = true;
    var otpController2 = Get.put(OtpController());
    try {
      otpController2.showResendButton.value = false;
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId.value,
        smsCode: otp,
      );

      UserCredential userCredential =
      await _auth.signInWithCredential(credential);

      // Fetch the user's UID and contact number
      String userId = userCredential.user!.uid;
      // int? contactNumber = int.tryParse(contactController.text.trim());
      int? contactNumber = int.tryParse('91${contactController.text.trim()}');

      // if (contactNumber == null) {
      //   isLoading.value = false;
      //   contactError.value = "Invalid contact number.";
      //   _showSnackbar(context: context, message: contactError.value);
      //   return;
      // }

      await _firestore.collection('Users').doc(userCredential.user!.uid).set({
        'user_data': {
          'phone': contactNumber,
          'user_id': userId,
          'address': 'Unknown Address',
          'email': 'unknown@gmail.com',
          'name': 'Unknown',
          'user_image':
          'https://st3.depositphotos.com/6672868/13701/v/450/depositphotos_137014128-stock-illustration-user-profile-icon.jpg',
          'created_at': DateTime.now().toIso8601String(),
        },
        'isRegistered': false,
        'status': true,
        'deactivate': false,
        'isAppleRegistered': false,
      }, SetOptions(merge: true));
      isLoading.value = false;
      if (alreadyExist) {
        context.goNamed(RouteConstants.custom_bottom_bar);
      } else {
        context.goNamed(RouteConstants.tell_us_about_ur_screen);
      }
    } catch (e) {
      isLoading.value = false;
      contactError.value = "Invalid OTP or sign-up failed. $e";
      _showSnackbar(
          context: context, message: "Invalid OTP or sign-up failed."); //

      otpController2.showResendButton.value = true;
      otpController2.startTimer();
    }
  }

  Future<void> verifyOtpAndSignIn(
      {required BuildContext context,
        required String otp,
        required bool alreadyExist}) async {
    if (otp.isEmpty) {
      contactError.value = "Enter the OTP.";
      return;
    }

    isLoading.value = true;
    var otpController2 = Get.put(OtpUserExistController());
    try {
      otpController2.showResendButton.value = false;
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId.value,
        smsCode: otp,
      );

      UserCredential userCredential =
      await _auth.signInWithCredential(credential);

      // Fetch the user's UID and contact number
      String userId = userCredential.user!.uid;
      int? contactNumber = int.tryParse(contactController.text.trim());

      // if (contactNumber == null) {
      //   isLoading.value = false;
      //   contactError.value = "Invalid contact number.";
      //   _showSnackbar(context: context, message: contactError.value);
      //   return;
      // }

      await _firestore.collection('Users').doc(userCredential.user!.uid).set({
        'user_data': {
          'phone': contactNumber,
          'user_id': userId,
          'address': 'Unknown Address',
          'email': 'unknown@gmail.com',
          'name': 'Unknown',
          'user_image':
          'https://st3.depositphotos.com/6672868/13701/v/450/depositphotos_137014128-stock-illustration-user-profile-icon.jpg',
          'created_at': DateTime.now().toIso8601String(),
        },
        'isRegistered': false,
        'status': true,
        'isAppleRegistered': false,
      }, SetOptions(merge: true));

      isLoading.value = false;
      if (alreadyExist) {
        context.goNamed(RouteConstants.custom_bottom_bar);
      } else {
        context.goNamed(RouteConstants.tell_us_about_ur_screen);
      }
    } catch (e) {
      isLoading.value = false;
      contactError.value = "Invalid OTP or sign-up failed. $e";
      _showSnackbar(
          context: context, message: "Invalid OTP or sign-up failed."); //

      otpController2.showResendButton.value = true;
      otpController2.startTimer();
    } finally {}
  }

  @override
  void onInit() {
    super.onInit();
    clearData();
  }

  // Method to clear data
  void clearData() {
    contactController.clear();
    verificationId.value = '';
    contactError.value = '';
    isLoading.value = false;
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
}
