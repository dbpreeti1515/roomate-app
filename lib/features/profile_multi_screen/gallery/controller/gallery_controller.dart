import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/features/profile_multi_screen/gallery/controller/video_uploader_update_controller.dart';

import '../../../../core/common/common_method.dart';
import '../../../../data/firebase/firebase_storage/firebase_storage_setup.dart';
import '../../../flat_personal_profile_screen/controller/video_uploader_controller.dart';
import '../../profile_details/view/widget/profile_updated_dialog.dart';

class GalleryController extends GetxController {
  // Form fields
  var fullName = ''.obs;
  var dateOfBirth = DateTime.now().obs;
  var gender = ''.obs;
  var bio = ''.obs;
  var location = ''.obs;
  var isSaved = false.obs;
  var isInitialised = false.obs;
  var personalImages = <String>[].obs; // Store image paths
  var personalImagesUrls = <String>[].obs; // Store image paths
  var personalFlatImages = <String>[].obs; // Store image paths
  var personalFlatImagesUrls = <String>[].obs; // Store image paths

  var personalFlatVideoUrl = ''.obs; // Store image paths
  var personalFlatVideo = ''.obs; // Store image paths

  var selectedServiceTypes = <String>[].obs;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Methods to update fields
  void updateFullName(String name) {
    fullName.value = name;
  }

  void updateGender(String selectedGender) {
    gender.value = selectedGender;
  }

  void updateBio(String bioText) {
    bio.value = bioText;
  }

  void updateLocation(String loc) {
    location.value = loc;
  }

  void addImage(String imagePath) {
    if (personalImages.length < 2) {
      personalImages.add(imagePath);
    }
  }

  void toggleServiceType(String type) {
    if (selectedServiceTypes.contains(type)) {
      selectedServiceTypes.remove(type);
    } else {
      selectedServiceTypes.add(type);
    }
  }

  var services = [
    {'title': 'Skin Care', 'icon': AppImage.skin_care},
    {'title': 'Drawing', 'icon': AppImage.drawing},
    {'title': 'Gardening', 'icon': AppImage.gardening},
    {'title': 'Movie/Web Series', 'icon': AppImage.movie_and_web},
    {'title': 'Photography', 'icon': AppImage.photography},
    {'title': 'Traveling', 'icon': AppImage.traveling},
    {'title': 'Camping', 'icon': AppImage.camping},
    {'title': 'Gym', 'icon': AppImage.gym},
    {'title': 'Writing', 'icon': AppImage.reading_video_game},
    {'title': 'Reading', 'icon': AppImage.reading_video_game},
    {'title': 'cooking', 'icon': AppImage.cooking},
    {'title': ' Video Game', 'icon': AppImage.reading_video_game},
    {'title': 'Trading', 'icon': AppImage.trading},
    {'title': 'Card Game', 'icon': AppImage.card_game},
    {'title': 'Music', 'icon': AppImage.music},
    {'title': 'Socializing', 'icon': AppImage.socializing},
    {'title': 'Shoping', 'icon': AppImage.shoping},
    {'title': 'Dancing', 'icon': AppImage.dancing},
    {'title': 'Board Game', 'icon': AppImage.board_game},
    {'title': 'Long Drive', 'icon': AppImage.long_drive},
    {'title': 'Riding', 'icon': AppImage.riding},
    {'title': 'Fashion', 'icon': AppImage.fashion},
    // {'title': 'Carpenter', 'icon': AppSvg.carpenter},
    // {'title': 'CCTV/Satellite/Alarms', 'icon': AppSvg.cctv},
    // {'title': 'Cleaner', 'icon': AppSvg.clean},
    // {'title': 'Curtains', 'icon': AppSvg.curtains},
    // {'title': 'Mobility Service', 'icon': AppSvg.mobilityService},
    // {'title': 'Drainage Specialist', 'icon': AppSvg.drainageSpecialist},
    // {'title': 'Driveway', 'icon': AppSvg.driveway},
    // {'title': 'Electrician', 'icon': AppSvg.electrician},
    // {'title': 'Electrical Installation', 'icon': AppSvg.electricalInstallation},
    // {'title': 'Energy Efficiency', 'icon': AppSvg.energyEfficiency},
    // {'title': 'Fire Systems', 'icon': AppSvg.fireSystem},
    // {'title': 'Flooring', 'icon': AppSvg.flooring},
    // {'title': 'Future Assembly', 'icon': AppSvg.futureAssembly},
    // {'title': 'Gardener', 'icon': AppSvg.gardening},
    // {
    //   'title': 'Installation & Maintenance',
    //   'icon': AppSvg.installationMaintainence
    // },
    // {'title': 'Handyman', 'icon': AppSvg.handyman},
    // {'title': 'Heat Pump', 'icon': AppSvg.heatPump},
    // {'title': 'Heating', 'icon': AppSvg.heating},
    // {'title': 'Home Accessibility', 'icon': AppSvg.homeAccessibility},
    // {'title': 'Home Safety', 'icon': AppSvg.houseSafety},
    // {'title': 'Interior Designer', 'icon': AppSvg.interiorDesigner},
    // {'title': 'Kitchen Specialist', 'icon': AppSvg.kitchenSpecialist},
    // {'title': 'Locksmith', 'icon': AppSvg.locksmith},
    // {'title': 'Loft Conversion Specialist', 'icon': AppSvg.loftConversion},
    // {'title': 'Metal Fabricator', 'icon': AppSvg.metalFabricator},
    // {'title': 'Packers & Movers', 'icon': AppSvg.packersMovers},
    // {'title': 'Painting', 'icon': AppSvg.painter},
    // {'title': 'Personal Security', 'icon': AppSvg.personalSecurity},
    // {'title': 'Pest Control', 'icon': AppSvg.pestControl},

  ].obs;

  // Method to check if the profile is complete
  bool isProfileComplete() {
    // print('------1------${personalImages.length == 2 || personalImagesUrls.length==2}');
    // print('-----2-------${personalFlatImages.length == 2 || personalFlatImagesUrls.length==2}');
    // print('------3------${personalFlatVideo.isNotEmpty || personalFlatVideoUrl.isNotEmpty}');
    return (personalImages.length == 2 || personalImagesUrls.length==2)
        &&  (personalFlatImages.length == 2 || personalFlatImagesUrls.length==2);
     // &&  (personalFlatVideo.isNotEmpty || personalFlatVideoUrl.isNotEmpty);
  }


  // Save user data to Firebase
  Future<void> saveUserDataToFirebasePersonal(BuildContext context) async
  {
    isSaved.value = true;
    try {
      // Get the current Firebase user
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        isSaved.value = false;
        throw Exception('User not authenticated');
      }

      if (personalImages.length != 2 && personalImagesUrls.isEmpty) {
        CM.showSnackBar(
            message: 'Please upload exactly 2 images.', context: context);
        isSaved.value = false;
        return;
      }

      List<String> imageUrls = [];
      if(personalImagesUrls.length ==2 ){

        await saveUserDataProfilePersonalUpdate(
            uid: currentUser.uid,
            personalImages: imageUrls,
            personalImagesUrls: personalImagesUrls,
            isSaved: isSaved.value
        );
        await  saveUserDataToFirebaseFlat(context);
        isSaved.value = false;
        return;
      }

      // Upload images and get URLs

      for (String imagePath in personalImages) {

        // print("----------------$imagePath -------------------");
        File imageFile = File(imagePath);
        // print("----------------$imageFile -------------------");

        if (await imageFile.exists()) {
          String? imageUrl = await FirebaseStorageSetup
              .uploadUserPersonalImages(
            currentUser.uid,
            imageFile,
          );
          if (imageUrl != null) {
            imageUrls.add(imageUrl);
          } else {
            isSaved.value = false;
            throw Exception('Failed to upload image.');
          }
        } else {
          isSaved.value = false;
          throw Exception('Image file does not exist: $imagePath');
        }
      }

      if (imageUrls.length != 2) {
        isSaved.value = false;
        throw Exception('Failed to upload one or more images.');
      }

      await saveUserDataProfilePersonalUpdate(
          uid: currentUser.uid,
          personalImages: imageUrls,
          personalImagesUrls: personalImagesUrls,
          isSaved: isSaved.value
      );
      await  saveUserDataToFirebaseFlat(context);
      isSaved.value = false;
    } catch (e) {
      isSaved.value = false;
      print('Error saving user data: $e');
      CM.showSnackBar(message: 'Error ${e.toString()}', context: context);
    }
  }

  // Save user data to Firebase
  Future<void> saveUserDataToFirebaseFlat(BuildContext context) async
  {
    isSaved.value = true;
    try  {
      // Get the current Firebase user
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        isSaved.value = false;
        throw Exception('User not authenticated');
      }

      if (personalFlatImages.length != 2 && personalFlatImagesUrls.isEmpty)  {
        CM.showSnackBar(message: 'Please upload exactly 2 images.', context: context);
        isSaved.value = false;
        return;
      }
      List<String> imageUrls = [];
      if(personalFlatImagesUrls.length ==2 ){

        await saveUserDataProfileFlatUpdate(
            uid: currentUser.uid,
            personalImages: imageUrls,
            personalImagesUrls: personalFlatImagesUrls,
            isSaved: isSaved.value
        );

        await  saveUserDataToFirebaseFlatVideo(context);
        isSaved.value = false;
        return;
      }

      // Upload images and get URLs

      for (String imagePath in personalFlatImages) {

        // print("----------------$imagePath -------------------");
        File imageFile = File(imagePath);
        // print("----------------$imageFile -------------------");

        if (await imageFile.exists()) {
          String? imageUrl = await FirebaseStorageSetup
              .uploadUserPersonalImages(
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

      await saveUserDataProfileFlatUpdate(
          uid: currentUser.uid,
          personalImages: imageUrls,
          personalImagesUrls: personalImagesUrls,
          isSaved: isSaved.value
      );
      await  saveUserDataToFirebaseFlatVideo(context);
      isSaved.value = false;
      // CM.showSnackBar(message: 'User data saved successfully!', context: context);

    } catch (e) {
      print('Error saving user data: $e');
      CM.showSnackBar(message: 'Error ${e.toString()}', context: context);
    }
  }

  // Save user data to Firebase
  Future<void> saveUserDataToFirebaseFlatVideo(BuildContext context) async
  {
    VideoUploaderUpdateController upController = Get.put(VideoUploaderUpdateController(context: context));
    isSaved.value = true;
    try {
      // Get the current Firebase user
      final FirebaseAuth _auth = FirebaseAuth.instance;
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        isSaved.value = false;
        throw Exception('User not authenticated');
      }

      if (  personalFlatVideoUrl.isNotEmpty)  {
        CM.showSnackBar(message: 'Uploaded...', context: context);
        isSaved.value = false;
        return;
      }

      if(personalFlatVideoUrl.isEmpty ){

        personalFlatVideo.value = await upController.uploadVideoToStorage(currentUser.uid) ?? 'null';
        await saveUserDataVideoFlatUpdate(uid: currentUser.uid, videoLocal: personalFlatVideo.value, videoUrl: personalFlatVideoUrl.value ,isSaved: isSaved.value);
        print('${personalFlatVideo.value}---------xyz-------------------');
        isSaved.value = false;
        return;
      }
      isSaved.value = false;
      return;

      } catch (e) {
      print('Error saving user data: $e');
      isSaved.value = false;
      CM.showSnackBar(message: 'Error ${e.toString()}', context: context);
    }
  }


  Future<void> saveUserDataProfilePersonalUpdate({
    required List<String> personalImages,
    required String uid,
    required List<String> personalImagesUrls,
    required bool isSaved,
  }) async
  {
    try {
      if(personalImagesUrls.isNotEmpty){
        personalImages =personalImagesUrls;
      }
      // Construct user data
      Map<String, dynamic> updateData = {
        'tell_us_about_yourself.personalImages': personalImages,
        'tell_us_about_yourself.createdAt': FieldValue.serverTimestamp(),
      };

      // Perform the Firestore update
      await _firestore.collection('Users').doc(uid).update(updateData);

      isSaved  = true;
    } catch (e) {
      print('Failed to save user data: $e');
    }
  }

  Future<void> saveUserDataProfileFlatUpdate({
    required List<String> personalImages,
    required String uid,
    required List<String> personalImagesUrls,
    required bool isSaved,
  }) async
  {
    try {
      if(personalImagesUrls.isNotEmpty){
        personalImages =personalImagesUrls;
      }
      // Construct user data
      Map<String, dynamic> updateData = {
        'list_your_flat.personalImages': personalImages,
      };

      // Perform the Firestore update
      await _firestore.collection('Users').doc(uid).update(updateData);

      isSaved  = true;
    } catch (e) {
      print('Failed to save user data: $e');
    }
  }

  Future<void> saveUserDataVideoFlatUpdate({
    required String uid,
    required String videoLocal,
    required String videoUrl,
    required bool isSaved,
  }) async
  {
    try {
      if(videoUrl.isNotEmpty){
        videoLocal = videoUrl;
      }
      // Construct user data
      Map<String, dynamic> updateData = {
        'list_your_flat.personalVideo': videoLocal,
      };

      // Perform the Firestore update
      await _firestore.collection('Users').doc(uid).update(updateData);

      isSaved  = true;
    } catch (e) {
      print('Failed to save user data: $e');
    }
  }

}
