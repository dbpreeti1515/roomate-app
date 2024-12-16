import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../services/image_picker/file_picker.dart';

class FirebaseStorageSetup extends GetxController {
  static FilePickerController get instance => Get.find();

  // static final  image = FilePickerController.instance.image;
  // static final  taxClearanceSixMonthImage = FilePickerControllerTaxClearSixMonth.instance.image;

//  static final  profile_image = ProfileImageController.instance.image;

  // Upload a single image to Firebase Storage and get the download URL

  static Future<String?> uploadUserPersonalImages(String uid, File imageFile) async {
    try {
      // Create a reference to the Firebase Storage path
      String fileName = imageFile.path.split('/').last;

      // print("-------------------------");
      // print(fileName);

      Reference storageRef = FirebaseStorage.instance
          .ref()
          .child('$uid/personalImages/$fileName');

      print("-------------------------Storage full path ---------------");
      print(storageRef.fullPath);

      // Upload the file to Firebase Storage
      UploadTask uploadTask = storageRef.putFile(imageFile);

      // Wait for the upload to complete
      TaskSnapshot snapshot = await uploadTask.whenComplete(() => {});

      // Get the download URL
      String downloadUrl = await snapshot.ref.getDownloadURL();

      return downloadUrl;
    } catch (e) {
      print('Error uploading image: $e');
      return null;
    }
  }

  static Future<String?> uploadUserFlatImages(String uid, File imageFile) async {
    try {
      // Create a reference to the Firebase Storage path
      String fileName = imageFile.path.split('/').last;

      // print("-------------------------");
      // print(fileName);

      Reference storageRef = FirebaseStorage.instance
          .ref()
          .child('$uid/flatImages/$fileName');

      print("-------------------------Storage full path ---------------");
      print(storageRef.fullPath);

      // Upload the file to Firebase Storage
      UploadTask uploadTask = storageRef.putFile(imageFile);

      // Wait for the upload to complete
      TaskSnapshot snapshot = await uploadTask.whenComplete(() => {});

      // Get the download URL
      String downloadUrl = await snapshot.ref.getDownloadURL();

      return downloadUrl;
    } catch (e) {
      print('Error uploading image: $e');
      return null;
    }
  }

  static Future<String?> uploadProfileImage(String uid, File imageFile) async {
    try {
      // Create a reference to the Firebase Storage path
      String fileName = imageFile.path.split('/').last;

      // print("-------------------------");
      // print(fileName);

      Reference storageRef = FirebaseStorage.instance
          .ref()
          .child('$uid/profileImage/$fileName');

      // print("-------------------------Storage full path ---------------");
      // print(storageRef.fullPath);

      // Upload the file to Firebase Storage
      UploadTask uploadTask = storageRef.putFile(imageFile);

      // Wait for the upload to complete
      TaskSnapshot snapshot = await uploadTask.whenComplete(() => {});

      // Get the download URL
      String downloadUrl = await snapshot.ref.getDownloadURL();

      return downloadUrl;
    } catch (e) {
      print('Error uploading image: $e');
      return null;
    }
  }

  static Future<String?> uploadImageProfileImgae() async {
    final imageController = ProfileImageController.instance;
    XFile? profile_image = imageController.image;
    if (profile_image != null) {
      try {
        File imageFile = File(profile_image.path);
        // Create a reference to the Firebase Storage path "house_to_house/name/"
        String fileName = profile_image.name;
        log("***************************");
        log("Image file picked $fileName");

        Reference storageRef = FirebaseStorage.instance.ref().child('profile_images//$fileName');

        // Upload the file to Firebase Storage
        UploadTask uploadTask = storageRef.putFile(imageFile);

        // Wait for the upload to complete
        TaskSnapshot snapshot = await uploadTask.whenComplete(() => {});

        // Get the download URL
        String downloadUrl = await snapshot.ref.getDownloadURL();
        return downloadUrl;
      } catch (e) {
        print('Error uploading image: $e');
        return null;
      }
    }
    return null;
  }

}