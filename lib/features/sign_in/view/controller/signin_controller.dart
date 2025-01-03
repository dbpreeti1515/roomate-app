import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/components/appbar/inner_app_bar.dart';


import 'package:flutter/cupertino.dart';
import 'package:roomate/features/sign_up/controller/signup_controller.dart';

import '../../../../core/routes/route_constant.dart';
import '../../../signup_contact/controller/signup_contact_controller.dart';

// Controller with additional validation logic
class SigninController extends GetxController {
    static SigninController get instance => Get.find();
  final TextEditingController contactController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final SignupController signupController = Get.put(SignupController());
  final SignupContactController signupContactController = Get.put(SignupContactController());

  var isLoadingContact = false.obs;
  var isLoadingGmail = false.obs;
  // var verificationId = ''.obs;
  var contactError = ''.obs;

  // Method to validate contact number
  void validateContactNumber() {
    String contactNumber = contactController.text.trim();

    if (!contactNumber.startsWith('+91')) {
      contactController.text = '+91' + contactNumber;
      // contactController.selection = TextSelection.fromPosition(
      //   TextPosition(offset: contactController.text.length),
      // );
    }

    if (contactNumber.length != 13 || !RegExp(r'^\+91\d{10}$').hasMatch(contactController.text)) {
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



  // Method to send OTP
  Future<void> sendOtp() async {
    String contactNumber = contactController.text.trim();

    if (contactNumber.isEmpty || contactError.value.isNotEmpty) {
      contactError.value = "Enter a valid contact number.";
      return;
    }

    isLoadingContact.value = true;

    await _auth.verifyPhoneNumber(
      phoneNumber: contactNumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        isLoadingContact.value = false;
        contactError.value = e.message ?? "Verification failed due to an unknown error.";
        _showSnackbar(message: contactError.value);
      },
      codeSent: (String verId, int? resendToken) {
        signupContactController.verificationId.value = verId;
        isLoadingContact.value = false;
      },
      codeAutoRetrievalTimeout: (String verId) {
        signupContactController.verificationId.value = verId;
        isLoadingContact.value = false;
      },
    );
  }
  // Method to show Snackbar
  void _showSnackbar({required String message}) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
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
}
