import 'dart:io';
import 'dart:math';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:roomate/features/flat_personal_profile_screen/controller/video_uploader_controller.dart';
import '../../../core/common/common_method.dart';
import '../../../core/routes/route_constant.dart';
import '../../../data/firebase/firebase_storage/firebase_storage_setup.dart';
import '../repo/list_your_flat_repository.dart';

class ListYourFlatController extends GetxController {
  final AuthListYourFlatRepository _repository = AuthListYourFlatRepository();

  var selectedFlatType = ''.obs;
  var flatDescription = ''.obs;
  var rentPerPerson = ''.obs;
  var selectedAmenities = <String>[].obs;
  var personalImages = <String>[].obs;
  var personalImagesUrls = <String>[].obs;
  RxString personalVideo = ''.obs;
  RxString personalVideoUrl = ''.obs;
  final TextEditingController rentPerPersonController = TextEditingController();
  var isReadyToSubmit = false.obs;
  var isSaved = false.obs;
  var isInitialized = false.obs;

  void updateFlatType(String value) {
    selectedFlatType.value = value;
  }
//
  void updateIsReadyToSubmit() {
    isReadyToSubmit.value = selectedFlatType.value.isNotEmpty &&
        rentPerPersonController.text.isNotEmpty &&
        selectedAmenities.isNotEmpty;
    print("----------------------------------------------");
    print(selectedFlatType.value.isNotEmpty);
    print(selectedAmenities.isNotEmpty);
  }

  void updateFlatDescription(String value) {
    flatDescription.value = value;
  }

  void updateRentPerPerson(String value) {
    rentPerPerson.value = value;
  }

  void toggleAmenity(String amenity) {
    if (selectedAmenities.contains(amenity)) {
      selectedAmenities.remove(amenity);
    } else {
      selectedAmenities.add(amenity);
    }
  }

  void updatePersonalVideo(String value) {
    personalVideo.value = value;
  }

  Future<void> saveFlatData(BuildContext context) async {
    isSaved.value = true;
    VideoUploaderController upController = Get.put(VideoUploaderController(context: context));
    if(personalImages.length == 1){
      MySnackBar.showError(message: "Upload 2 Profile Photos", context: context);
      return;
    }
    try {
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // if (personalImages.length != 2) {
      //   CM.showSnackBar(
      //       message: 'Please upload exactly 2 images.', context: context);
      //   return;
      // }

      List<String> imageUrls = [];
      for (var i = 0; i < personalImages.length; i++) {
        String imagePath = personalImages[i];
        File imageFile = File(imagePath);

        if (await imageFile.exists()) {
          String fileName = "flatImages/${currentUser.uid}/flatImage_$i";
          Reference ref = FirebaseStorage.instance.ref().child(fileName);

          // Upload the file and retrieve the download URL
          UploadTask uploadTask = ref.putFile(imageFile);
          String imageUrl = await uploadTask.then((taskSnapshot) async {
            return await taskSnapshot.ref.getDownloadURL();
          });

          imageUrls.add(imageUrl);

        } else {
          throw Exception('Image file does not exist: $imagePath');
        }
      }

      // if (imageUrls.length != 2) {
      //   throw Exception('Failed to upload one or more images.');
      // }

      var dummyFlatList  = ["https://firebasestorage.googleapis.com/v0/b/roomease-c67ab.firebasestorage.app/o/0Dummy%2Fflat1.jpg?alt=media&token=d672f1fb-5556-4c08-8193-7275e3bbefb6",
      "https://firebasestorage.googleapis.com/v0/b/roomease-c67ab.firebasestorage.app/o/0Dummy%2Fflat2.jpg?alt=media&token=2480d162-cb12-4c69-9297-6129d3affdbb"
      ];

      if (!isReadyToSubmit.value) {
        return MySnackBar.showError(message: 'Please complete all fields before submitting.', context: context);
      }
//
      personalVideo.value = await upController.uploadVideoToStorage2(currentUser.uid) ?? 'https://firebasestorage.googleapis.com/v0/b/roomease-c67ab.firebasestorage.app/o/0Dummy%2Fflatvideo.mp4?alt=media&token=bcd8efdb-85e3-42a5-ad63-2c81439cce94';
//
      String flatDocId = await _repository.saveFlatData(
        flatType: selectedFlatType.value,
        flatDescription: flatDescription.value,
        rentPerPerson: rentPerPersonController.text,
        selectedAmenities: selectedAmenities,
        personalImages: imageUrls.length !=2 ? dummyFlatList : imageUrls,
        personalVideo: personalVideo.value,
      );

      await _repository.updateUserData(flatDocId: flatDocId);

      CM.showSnackBar(message: 'Flat data saved successfully!', context: context);
      context.pushNamed(RouteConstants.room_preference_screen);
    } catch (e) {
      MySnackBar.showError(message: e.toString(), context: context);
      print('Failed to save flat data---------------------: $e');
    } finally {
      isSaved.value = false;
    }
  }


  Future<void> saveFlatDataForReList(BuildContext context) async {
    isSaved.value = true;
    VideoUploaderController upController = Get.put(VideoUploaderController(context: context));
    try {
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      if (personalImages.length != 2) {
        CM.showSnackBar(
            message: 'Please upload exactly 2 images.', context: context);
        return;
      }

      List<String> imageUrls = [];
      for (var i = 0; i < personalImages.length; i++) {
        String imagePath = personalImages[i];
        File imageFile = File(imagePath);

        if (await imageFile.exists()) {
          String fileName = "flatImages/${currentUser.uid}/flatImage_$i";
          Reference ref = FirebaseStorage.instance.ref().child(fileName);

          // Upload the file and retrieve the download URL
          UploadTask uploadTask = ref.putFile(imageFile);
          String imageUrl = await uploadTask.then((taskSnapshot) async {
            return await taskSnapshot.ref.getDownloadURL();
          });

          imageUrls.add(imageUrl);

        } else {
          throw Exception('Image file does not exist: $imagePath');
        }
      }

      if (imageUrls.length != 2) {
        throw Exception('Failed to upload one or more images.');
      }

      if (!isReadyToSubmit.value) {
        return MySnackBar.showError(message: 'Please complete all fields before submitting.', context: context);
      }

      personalVideo.value = await upController.uploadVideoToStorage(currentUser.uid) ?? 'null';

      String flatDocId = await _repository.saveFlatData(
        flatType: selectedFlatType.value,
        flatDescription: flatDescription.value,
        rentPerPerson: rentPerPersonController.text,
        selectedAmenities: selectedAmenities,
        personalImages: imageUrls,
        personalVideo: personalVideo.value,
      );

      await _repository.updateUserData(flatDocId: flatDocId);

      CM.showSnackBar(message: 'Flat data updated successfully!', context: context);
      context.pushNamed(RouteConstants.custom_bottom_bar);
    } catch (e) {
      MySnackBar.showError(message: e.toString(), context: context);
      print('Failed to save flat data---------------------: $e');
    } finally {
      isSaved.value = false;
    }
  }
}
