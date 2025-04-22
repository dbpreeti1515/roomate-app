import 'dart:developer';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:roomate/features/flat_personal_profile_screen/controller/video_uploader_controller.dart';
import '../../../../core/common/common_method.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../data/firebase/firebase_storage/firebase_storage_setup.dart';
import '../../../list_your_flat_screen/repo/list_your_flat_repository.dart';
import '../../gallery/controller/video_uploader_update_controller.dart';


class ListYourFlatDocUpdateController extends GetxController {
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
  RxBool isFlatDataNull = true.obs;
  CurrentUserController currentUserController = Get.put(CurrentUserController());
  final TextEditingController bioController  = TextEditingController()  ;
  // var isInitialized = false.obs;

  void updateFlatType(String value) {
    selectedFlatType.value = value;
  }

  void updateIsReadyToSubmit() {


    log("selectedFlatType.isNotEmpty: ${selectedFlatType.value.isNotEmpty}");
    log("rentPerPersonController.text.isNotEmpty: ${rentPerPersonController.text.isNotEmpty}");
    log("selectedAmenities.isNotEmpty: ${selectedAmenities.isNotEmpty}");
    log("personalImagesUrls.length == 2: ${personalImages.length == 2 || personalImagesUrls.length==2}");
    // log("personalVideo.isNotEmpty: ${(personalVideo.isNotEmpty || personalVideoUrl.isNotEmpty)}");

    // log("Final Condition: ${selectedFlatType.value.isNotEmpty && rentPerPersonController.text.isNotEmpty && selectedAmenities.isNotEmpty && (personalImages.length == 2 || personalImagesUrls.length == 2) && (personalVideo.isNotEmpty || personalVideoUrl.isNotEmpty

    isReadyToSubmit.value = selectedFlatType.value.isNotEmpty &&
        rentPerPersonController.text.isNotEmpty &&
        selectedAmenities.isNotEmpty && (personalImages.length == 2 || personalImagesUrls.length==2);
    // &&  (personalVideo.isNotEmpty || personalVideoUrl.isNotEmpty);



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

  Future<void> saveFlatData(BuildContext context, {required String docId}) async {
    isSaved.value = true;
    VideoUploaderUpdateController upController = Get.put(VideoUploaderUpdateController(context: context));
    try {

      log("----------------upController.videoPath.isEmpty ===== ${upController.videoPath.value.isEmpty}");
      log("----------------personalVideoUrl.isNotEmpty ===== ${personalVideoUrl.isEmpty}");
      log("-------------------value of video path ${upController.videoPath.value}");
      print("----------------personalVideoUrl.isNotEmpty ${upController.videoPath.isEmpty}");
      if(personalVideoUrl.isEmpty){
        if(upController.videoPath.value.isEmpty){
          MySnackBar.showError(message: "Please Upload an video", context: context);
          return;
        }
      }
      // Get the current Firebase user
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;
      List<String> imageUrls = [];
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      if(personalImagesUrls.length == 2){
        imageUrls = personalImagesUrls;
      }
      else{
        if (personalImages.length != 2) {
          CM.showSnackBar(
              message: 'Please upload exactly 2 images.', context: context);
          return;
        }

        // Upload images and get URLs

        for (var i = 0; i < personalImages.length; i++) {

          // print("----------------$imagePath -------------------");
          String imagePath = personalImages[i];
          File imageFile = File(imagePath);
          // print("----------------$imageFile -------------------");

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


      }

      if (!isReadyToSubmit.value) {
        return MySnackBar.showError(message : 'Please complete all fields before submitting.', context : context);
      }

      if(personalVideoUrl != '' ){
        personalVideo = personalVideoUrl;
      }else {
        personalVideo.value = await upController.uploadVideoToStorage(currentUser.uid) ?? "null";
      }

      await _repository.updateFlatData(
          flatType: selectedFlatType.value,
          flatDescription: flatDescription.value,
          rentPerPerson: rentPerPersonController.text,
          selectedAmenities: selectedAmenities,
          personalImages: imageUrls,
          personalVideo: personalVideo.value,
          docId: docId
      );

      MySnackBar.showSuccess(message: 'Flat data saved successfully!', context: context);
      Navigator.pop(context);

    } catch (e,s) {
      print("----------------------$e $s");//
      log("----------------------$e $s");//
      MySnackBar.showError(message: e.toString(), context: context) ;
    } finally{
      isSaved.value = false;
      await currentUserController.fetchUserDataUid(context);

    }
  }
}
