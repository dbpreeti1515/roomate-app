import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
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
  final TextEditingController rentPerPersonController = TextEditingController() ;
  var isReadyToSubmit = false.obs;
  var isSaved = false.obs;
  var isInitialized = false.obs;

  void updateFlatType(String value) {
    selectedFlatType.value = value;
  }

  void updateIsReadyToSubmit() {
    isReadyToSubmit.value = selectedFlatType.value.isNotEmpty &&
        rentPerPersonController.text.isNotEmpty &&
        selectedAmenities.isNotEmpty ;
    print("----------------------------------------------");
    print(selectedFlatType.value.isNotEmpty);
    print(selectedAmenities.isNotEmpty);

    // print(selectedFlatType.isNotEmpty &&
    // flatDescription.isNotEmpty &&
    // rentPerPersonController.text.isNotEmpty &&
    // selectedAmenities.isNotEmpty );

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
      try {
        // Get the current Firebase user
        // final FirebaseAuth _auth = FirebaseAuth.instance;
        // User? currentUser = _auth.currentUser;

        final currentUser = FirebaseAuth.instance.currentUser;
        if (currentUser == null) {
          throw Exception('User not authenticated');
        }

        if (personalImages.length != 2) {
          CM.showSnackBar(
              message: 'Please upload exactly 2 images.', context: context);
          return;
        }

        // Upload images and get URLs
        List<String> imageUrls = [];
        for (String imagePath in personalImages) {

          // print("----------------$imagePath -------------------");
          File imageFile = File(imagePath);
          // print("----------------$imageFile -------------------");

          if (await imageFile.exists()) {
            String? imageUrl = await FirebaseStorageSetup
                .uploadUserFlatImages(
              currentUser.uid,
              imageFile,
            );
            if (imageUrl != null) {
              imageUrls.add(imageUrl);
            } else {
              throw Exception('Failed to upload image.');
            }
          } else {
            throw Exception('Image file does not exist: $imagePath');
          }
        }

        if (imageUrls.length != 2) {
          throw Exception('Failed to upload one or more images.');
        }


        personalVideo.value = await upController.uploadVideoToStorage(currentUser.uid) ?? 'null';

      if (!isReadyToSubmit.value) {
        return MySnackBar.showError(message : 'Please complete all fields before submitting.', context : context);
      }


      await _repository.saveFlatData(
        flatType: selectedFlatType.value,
        flatDescription: flatDescription.value,
        rentPerPerson: rentPerPersonController.text,
        selectedAmenities: selectedAmenities,
        personalImages: imageUrls,
        personalVideo: personalVideo.value,
      );

      CM.showSnackBar(message: 'Flat data saved successfully!', context: context);
      context.pushNamed(RouteConstants.room_preference_screen);

    } catch (e) {
      MySnackBar.showError(message: e.toString(), context: context) ;
    } finally{
      isSaved.value = false;
    }
  }
}
