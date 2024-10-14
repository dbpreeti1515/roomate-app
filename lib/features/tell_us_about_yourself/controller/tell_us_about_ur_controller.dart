import 'dart:math';

import 'package:get/get.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_images.dart';

import '../../../core/constant/app_svg.dart';

class TellMeAboutUrController extends GetxController {
  // Form fields
  var fullName = ''.obs;
  var dateOfBirth = DateTime.now().obs;
  var gender = ''.obs;
  var bio = ''.obs;
  var location = ''.obs;
  var personalImages = <String>[].obs; // Store image paths

  var selectedServiceTypes = <String>[].obs;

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








}
