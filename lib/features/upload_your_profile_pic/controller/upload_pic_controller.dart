import 'dart:developer';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:roomate/core/common/common_method.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:roomate/features/tell_us_about_yourself/repository/tell_me_about_ur_repository.dart';
import 'package:roomate/features/upload_your_profile_pic/repo/upload_pic_repo.dart';

import '../../../core/routes/route_constant.dart';
import '../../../data/firebase/firebase_storage/firebase_storage_setup.dart';
import '../../profile_multi_screen/profile_details/controller/profile_detail_controller.dart';

class UploadPicController extends GetxController {
  var personalImage = ''.obs; // Store image paths

  var selectedServiceTypes = <String>[].obs;
  ProfileDetailController profileDetailController = Get.put(ProfileDetailController());
  RxBool isSaved = false.obs;

  // Firebase Auth instance to get current user's UID
  final UploadPicRepo _repository = UploadPicRepo();

  void addImage(String imagePath) {
    personalImage.value = imagePath;
  }

  void removeImage(int index) {
    personalImage.value = '';
  }

  // Update the profile pic
  Future<void> saveUserDataToFirebase(BuildContext context,
      {required VoidCallback onComplete}) async
  {
    isSaved.value = true;
    try {
      // Get the current Firebase user
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Upload images and get URLs
      String imageUrls = '';

      File imageFile = File(personalImage.value);

      if (await imageFile.exists()) {
        String? imageUrl = await FirebaseStorageSetup.uploadProfileImage(
          currentUser.uid,
          imageFile,
        );
        if (imageUrl != null) {
          imageUrls = imageUrl;
          personalImage.value = imageUrl;
        } else {
          MySnackBar.showError(message: 'Failed to upload image.', context:context);
          return;
        }
      } else {
        MySnackBar.showError(message: 'Image file does not exist: $personalImage', context:context);
        return;
      }

      await _repository.saveUserData(
          uid: currentUser.uid, profilePic: imageUrls, isSaved: isSaved.value);

      CM.showSnackBar(
          message: 'User data saved successfully!', context: context);

      // comment by me
      // context.pushNamed(RouteConstants.lifestyle_fit_screen);

      //added by me
      onComplete();

      // can try this----
      // if (onComplete != null) {
      //   onComplete();
      // }
    } catch (e,s) {//
      log('Error saving user data: $e $s');
      CM.showSnackBar(message: 'Error ${e.toString() } $s', context: context);
    } finally {
      await Get.put(CurrentUserController()).fetchUserDataUid(context);
//
      isSaved.value = false;
    }
  }

  // Save user data to Firebase for the first time
  Future<void> saveUserDataToFirebase2(BuildContext context,
      {required VoidCallback onComplete}) async
  {
    isSaved.value = true;
    try {
      // Get the current Firebase user
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Upload images and get URLs
      String imageUrls = '';

      File imageFile = File(personalImage.value);

      if (await imageFile.exists()) {
        String? imageUrl = await FirebaseStorageSetup.uploadProfileImage(
          currentUser.uid,
          imageFile,
        );
        if (imageUrl != null) {
          imageUrls = imageUrl;
          personalImage.value = imageUrl;
        } else {
          MySnackBar.showError(message: 'Failed to upload image.', context:context);
          return;
        }
        await _repository.saveUserData(
            uid: currentUser.uid, profilePic: imageUrls, isSaved: isSaved.value);//
      } else {
        await _repository.saveUserData(
            uid: currentUser.uid, profilePic: 'https://firebasestorage.googleapis.com/v0/b/roomease-c67ab.firebasestorage.app/o/0Dummy%2Fprofile_image_360.png?alt=media&token=ddeb399e-769a-48fd-826b-59fa68fc6b1e', isSaved: isSaved.value);
        // MySnackBar.showError(message: 'Image file does not exist: $personalImage', context:context);
      }
      CM.showSnackBar(
          message: 'User data saved successfully!', context: context);

      print("@@@@@@@@@@@@@@@@@@@@@");
      // comment by me
      // context.pushNamed(RouteConstants.lifestyle_fit_screen);

      //added by me
      onComplete();

      // can try this----
      // if (onComplete != null) {
      //   onComplete();
      // }
    } catch (e,s) {//
      log('Error saving user data: $e $s');
      CM.showSnackBar(message: 'Error ${e.toString() } $s', context: context);
    } finally {

      isSaved.value = false;
    }
  }
}
