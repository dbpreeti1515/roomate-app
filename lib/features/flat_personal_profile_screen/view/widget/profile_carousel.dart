import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/core/components/text/my_textfont.dart';
import 'package:roomate/data/models/flat_overall_model.dart';
import 'package:roomate/features/flat_personal_profile_screen/controller/flat_personal_profile_controller.dart';
import 'package:roomate/features/flat_personal_profile_screen/view/widget/video_player_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';

import '../../../../data/models/overrall_model.dart';

class ProfileCarousel extends StatefulWidget {
  //added
  final OverallModel likeProfileData;

  const ProfileCarousel({super.key, required this.likeProfileData});

  @override
  State<ProfileCarousel> createState() => _ProfileCarouselState();
}

class _ProfileCarouselState extends State<ProfileCarousel> {
  final FlatPersonalProfileController controller =
      Get.find<FlatPersonalProfileController>();

  late final List<Widget> itemsFlat;
  late final List<Widget> itemsPersonal;
  @override
  void initState() {
    super.initState();

    // updating
    itemsFlat = [
      if (widget.likeProfileData.listYourFlat?.personalVideo != null &&
          widget.likeProfileData.listYourFlat!.personalVideo!.isNotEmpty)
        VideoPlayerWidget(
            url: widget.likeProfileData.listYourFlat!.personalVideo!),
      if (widget.likeProfileData.listYourFlat?.personalImages != null &&
          widget.likeProfileData.listYourFlat!.personalImages!.isNotEmpty)
        ...widget.likeProfileData.listYourFlat!.personalImages!
            .map((imageUrl) => Image.network(
                  imageUrl,
                  fit: BoxFit.cover,

                ))
    ];

    // Initialize itemsPersonal with personal details from the liked profile
    itemsPersonal = [
      if (widget.likeProfileData.tellUsAboutYourself.personalImages.isNotEmpty)
        ...widget.likeProfileData.tellUsAboutYourself.personalImages
            .map((imageUrl) => Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                ))
    ];

    // commenting
    // itemsFlat = [
    //   VideoPlayerWidget(
    //       url: currentUserController
    //               .currentUserData.value!.listYourFlat.personalVideo ??
    //           ''),
    //   Image.network(
    //       currentUserController
    //           .currentUserData.value!.listYourFlat.personalImages![0],
    //       fit: BoxFit.fitWidth),
    //   Image.network(
    //       currentUserController
    //           .currentUserData.value!.listYourFlat.personalImages![1],
    //       fit: BoxFit.cover),
    // ];
    //
    //
    // itemsPersonal = [
    //   Image.network(
    //       currentUserController
    //           .currentUserData.value!.tellUsAboutYourself.personalImages[0],
    //       fit: BoxFit.fitWidth),
    //   Image.network(
    //       currentUserController
    //           .currentUserData.value!.tellUsAboutYourself.personalImages[1],
    //       fit: BoxFit.cover),
    // ];
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final showFlatDetails = controller.showFlatDetails.value;
      final hasFlat = widget.likeProfileData.hasFlat ?? false;

      if (showFlatDetails) {
        // Flat details toggle view
        return hasFlat && itemsFlat.isNotEmpty
            ? CarouselSlider(
          options: CarouselOptions(height: 200.0),
          items: itemsFlat.map((item) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: item,
                );
              },
            );
          }).toList(),
        )
            : Center(
          child: MyTextHelvetica(
            text: 'No flat images available',
            fontSize: 16,
            color: Colors.grey,
            fontWeight: FontWeight.bold,
          ),
        );
      } else {
        // Personal details toggle view
        return itemsPersonal.isNotEmpty
            ? CarouselSlider(
          options: CarouselOptions(height: 200.0),
          items: itemsPersonal.map((item) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: item,
                );
              },
            );
          }).toList(),
        )
            : Center(
          child: MyTextHelvetica(
            text: 'No personal images available',
            fontSize: 16,
            color: Colors.grey,
            fontWeight: FontWeight.bold,
          ),
        );
      }
    });
  }
}