import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/components/appbar/inner_app_bar.dart';
import '../../../core/components/snackbar/app_snackbar.dart';
import '../../../core/routes/route_constant.dart';

class SignupContactController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final TextEditingController contactController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  var isLoading = false.obs;
  var verificationId = ''.obs;

  // Method to send OTP
  // Method to send OTP
  Future<void> sendOtp() async {
    String contactNumber = contactController.text.trim();

    if (contactNumber.isEmpty) {
      print("Enter your contact number");
      return;
    }

    isLoading.value = true;

    await _auth.verifyPhoneNumber(
      phoneNumber: contactNumber, // Assuming Indian country code
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        isLoading.value = false;
        print(e.message ?? "Verification failed due to an unknown error.");
      },
      codeSent: (String verId, int? resendToken) {
        verificationId.value = verId;
        isLoading.value = false;
        print("OTP sent successfully.");

        // Only attempt to parse if the text is not empty and numeric
        if (otpController.text.isNotEmpty && int.tryParse(otpController.text) != null) {
          print(int.parse(otpController.text));
        } else {
          print("OTP is empty or not a valid integer.");
        }
      },
      codeAutoRetrievalTimeout: (String verId) {
        verificationId.value = verId;
        isLoading.value = false;
      },
    );
  }


  // Method to verify OTP and create user in Firestore
  Future<void> verifyOtpAndSignUp({required BuildContext context}) async {
    String otp = otpController.text.trim();

    if (otp.isEmpty) {
      print( "Enter the OTP.");
      return;
    }

    isLoading.value = true;

    try {
      // Create phone auth credential
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId.value,
        smsCode: otp,
      );
        print('_____________________________________');
        print(verificationId.value);
      // Sign in with the credential
      UserCredential userCredential = await _auth.signInWithCredential(credential);

      // Save user details in Firestore
      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'contactNumber': contactController.text.trim(),
        'createdAt': Timestamp.now(),
      });

      isLoading.value = false;

      // Navigate to the next screen after sign-up
      context.pushNamed(RouteConstants.tell_us_about_ur_screen);
      print( "Sign-up successful!");
    } catch (e) {
      isLoading.value = false;
      print("Invalid OTP or sign-up failed. $e" );
    }

  }

  // Dispose controllers when done
  @override
  void dispose() {
    contactController.dispose();
    otpController.dispose();
    super.dispose();
  }
}
