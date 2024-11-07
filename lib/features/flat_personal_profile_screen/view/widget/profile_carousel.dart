import 'dart:ui';
import 'package:get/get.dart';
import 'package:roomate/features/flat_personal_profile_screen/controller/flat_personal_profile_controller.dart';
import 'package:roomate/features/flat_personal_profile_screen/view/widget/video_player_widget.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter/cupertino.dart';
import 'package:carousel_slider/carousel_slider.dart';

import '../../../../core/constant/app_images.dart';
class ProfileCarousel extends StatelessWidget {
  final FlatPersonalProfileController controller = Get.put(FlatPersonalProfileController());


  final List<Widget> itemsFlat = [
    VideoPlayerWidget(url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4'),
    Image.asset(AppImage.indian_girl, fit: BoxFit.fitWidth),
    Image.asset(AppImage.indian_girl, fit: BoxFit.cover),];
  final List<Widget> itemsPersonal = [
    Image.asset(AppImage.indian_girl, fit: BoxFit.fitWidth),
    Image.asset(AppImage.indian_girl, fit: BoxFit.cover),];

  @override
  Widget build(BuildContext context) {
    return Obx(()=> CarouselSlider(
      options: CarouselOptions(height: 200.0),
      items: (controller.showFlatDetails.value ? itemsFlat : itemsPersonal).map((items) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.symmetric(horizontal: 5.0),
              child: items,
            );
          },
        );
      }).toList(),
    ));
  }
}
