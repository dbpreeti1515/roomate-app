import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';

class VideoUploaderController extends GetxController {
  BuildContext context ;
   VideoUploaderController({required this.context});

  final FirebaseStorage _firebaseStorage = FirebaseStorage.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final RxString videoPath = ''.obs;
  final RxBool isUploading = false.obs;

  /// Method to pick a video from the gallery
  Future<void> pickVideo() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? video = await picker.pickVideo(source: ImageSource.gallery);

      if (video != null) {

        print("------------------ ${video.path} ------------------");
        videoPath.value = video.path;


      }
    } catch (e) {
      MySnackBar.showError(title: 'Error', message: 'Failed to pick video: $e', context: context);
    }
  }

  /// Method to upload video to Firebase Storage
  Future<String?> uploadVideoToStorage(String userId) async {
    if (videoPath.value.isEmpty) {
      MySnackBar.showError(message: 'No video selected', context: context);
      return null;
    }

    try {
      isUploading.value = true;
      final File videoFile = File(videoPath.value);

      final String videoFileName = "$userId/flatVideo/${DateTime.now().millisecondsSinceEpoch}.mp4";
      final UploadTask uploadTask = _firebaseStorage.ref(videoFileName).putFile(videoFile);

      final TaskSnapshot snapshot = await uploadTask;
      final String videoUrl = await snapshot.ref.getDownloadURL();

      return videoUrl;
    } catch (e) {
      MySnackBar.showError(message: 'Failed to upload video: $e', context: context);
      return null;
    } finally {
      isUploading.value = false;
    }
  }

  /// for the first time video upload --- 4 april 2025
  Future<String?> uploadVideoToStorage2(String userId) async {
    if (videoPath.value.isEmpty) {

      return 'https://firebasestorage.googleapis.com/v0/b/roomease-c67ab.firebasestorage.app/o/0Dummy%2F0_Animation_Dangling_1920x1080.mp4?alt=media&token=80cc291f-94e7-4415-851c-8048fa792bb9';
    }

    try {
      isUploading.value = true;
      final File videoFile = File(videoPath.value);

      final String videoFileName = "$userId/flatVideo/${DateTime.now().millisecondsSinceEpoch}.mp4";
      final UploadTask uploadTask = _firebaseStorage.ref(videoFileName).putFile(videoFile);

      final TaskSnapshot snapshot = await uploadTask;
      final String videoUrl = await snapshot.ref.getDownloadURL();

      return videoUrl;
    } catch (e) {
      MySnackBar.showError(message: 'Failed to upload video: $e', context: context);
      return null;
    } finally {
      isUploading.value = false;
    }
  }

  /// Method to save the video URL to Firestore
  Future<void> saveVideoUrlToFirestore(String userId, String videoUrl) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'video': videoUrl,
      });
      Get.snackbar('Success', 'Video URL saved successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to save video URL: $e');
    }
  }

}
