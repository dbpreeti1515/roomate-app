import 'dart:ui';
import 'package:get/get.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/features/flat_personal_profile_screen/controller/flat_personal_profile_controller.dart';
import 'package:roomate/features/flat_personal_profile_screen/view/widget/video_player_widget.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter/cupertino.dart';
import 'package:carousel_slider/carousel_slider.dart';

import '../../../../core/constant/app_images.dart';
class ProfileCarousel extends StatefulWidget {
  @override
  State<ProfileCarousel> createState() => _ProfileCarouselState();
}

class _ProfileCarouselState extends State<ProfileCarousel> {
  final FlatPersonalProfileController controller = Get.put(FlatPersonalProfileController());

   final CurrentUserController currentUserController = Get.put(CurrentUserController());
  late final List<Widget> itemsFlat ;
  late final List<Widget> itemsPersonal;
   @override
  void initState() {
    super.initState();

     itemsFlat =  [
       VideoPlayerWidget(url: currentUserController.currentUserData.value!.listYourFlat.personalVideo ?? ''),
       Image.network(currentUserController.currentUserData.value!.listYourFlat.personalImages![0], fit: BoxFit.fitWidth),
       Image.network(currentUserController.currentUserData.value!.listYourFlat.personalImages![1], fit: BoxFit.cover),];
     itemsPersonal = [
       Image.network(currentUserController.currentUserData.value!.tellUsAboutYourself.personalImages[0], fit: BoxFit.fitWidth),
       Image.network(currentUserController.currentUserData.value!.tellUsAboutYourself.personalImages[1], fit: BoxFit.cover),];
  }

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
