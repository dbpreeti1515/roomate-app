/// 13 MARCH WORKING CODE - BUT IMAGES AND VIDEOS ARE NOT CLICKABLE AND SHOWABLE

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:roomate/core/components/text/my_textfont.dart';
// import 'package:roomate/data/models/flat_overall_model.dart';
// import 'package:roomate/features/flat_personal_profile_screen/controller/flat_personal_profile_controller.dart';
// import 'package:roomate/features/flat_personal_profile_screen/view/widget/video_player_widget.dart';
// import 'package:carousel_slider/carousel_slider.dart';
//
// import '../../../../data/models/overrall_model.dart';
//
// class ProfileCarousel extends StatefulWidget {
//   //added
//   final OverallModel likeProfileData;
//
//   const ProfileCarousel({super.key, required this.likeProfileData});
//
//   @override
//   State<ProfileCarousel> createState() => _ProfileCarouselState();
// }
//
// class _ProfileCarouselState extends State<ProfileCarousel> {
//   final FlatPersonalProfileController controller =
//       Get.find<FlatPersonalProfileController>();
//
//   late final List<Widget> itemsFlat;
//   late final List<Widget> itemsPersonal;
//   @override
//   void initState() {
//     super.initState();
//
//     // updating
//     itemsFlat = [
//       if (widget.likeProfileData.listYourFlat?.personalVideo != null &&
//           widget.likeProfileData.listYourFlat!.personalVideo!.isNotEmpty)
//         VideoPlayerWidget(
//             url: widget.likeProfileData.listYourFlat!.personalVideo!),
//       if (widget.likeProfileData.listYourFlat?.personalImages != null &&
//           widget.likeProfileData.listYourFlat!.personalImages!.isNotEmpty)
//         ...widget.likeProfileData.listYourFlat!.personalImages!
//             .map((imageUrl) => Image.network(
//                   imageUrl,
//                   fit: BoxFit.cover,
//
//                 ))
//     ];
//
//     // Initialize itemsPersonal with personal details from the liked profile
//     itemsPersonal = [
//       if (widget.likeProfileData.tellUsAboutYourself.personalImages.isNotEmpty)
//         ...widget.likeProfileData.tellUsAboutYourself.personalImages
//             .map((imageUrl) => Image.network(
//                   imageUrl,
//                   fit: BoxFit.cover,
//                 ))
//     ];
//
//
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       final showFlatDetails = controller.showFlatDetails.value;
//       final hasFlat = widget.likeProfileData.hasFlat ?? false;
//
//       if (showFlatDetails) {
//         // Flat details toggle view
//         return hasFlat && itemsFlat.isNotEmpty
//             ? CarouselSlider(
//           options: CarouselOptions(height: 200.0),
//           items: itemsFlat.map((item) {
//             return Builder(
//               builder: (BuildContext context) {
//                 return Container(
//                   width: MediaQuery.of(context).size.width,
//                   margin: const EdgeInsets.symmetric(horizontal: 5.0),
//                   child: item,
//                 );
//               },
//             );
//           }).toList(),
//         )
//             : Center(
//           child: MyTextHelvetica(
//             text: 'No flat images available',
//             fontSize: 16,
//             color: Colors.grey,
//             fontWeight: FontWeight.bold,
//           ),
//         );
//       } else {
//         // Personal details toggle view
//         return itemsPersonal.isNotEmpty
//             ? CarouselSlider(
//           options: CarouselOptions(height: 200.0),
//           items: itemsPersonal.map((item) {
//             return Builder(
//               builder: (BuildContext context) {
//                 return Container(
//                   width: MediaQuery.of(context).size.width,
//                   margin: const EdgeInsets.symmetric(horizontal: 5.0),
//                   child: item,
//                 );
//               },
//             );
//           }).toList(),
//         )
//             : Center(
//           child: MyTextHelvetica(
//             text: 'No personal images available',
//             fontSize: 16,
//             color: Colors.grey,
//             fontWeight: FontWeight.bold,
//           ),
//         );
//       }
//     });
//   }
// }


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


///CLICKABLE IMAGE ONLY
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:roomate/core/components/text/my_textfont.dart';
// import 'package:roomate/data/models/flat_overall_model.dart';
// import 'package:roomate/features/flat_personal_profile_screen/controller/flat_personal_profile_controller.dart';
// import 'package:roomate/features/flat_personal_profile_screen/view/widget/video_player_widget.dart';
// import 'package:carousel_slider/carousel_slider.dart';
//
// import '../../../../data/models/overrall_model.dart';
//
// class ProfileCarousel extends StatefulWidget {
//   final OverallModel likeProfileData;
//
//   const ProfileCarousel({super.key, required this.likeProfileData});
//
//   @override
//   State<ProfileCarousel> createState() => _ProfileCarouselState();
// }
//
// class _ProfileCarouselState extends State<ProfileCarousel> {
//   final FlatPersonalProfileController controller =
//   Get.find<FlatPersonalProfileController>();
//
//   late final List<Widget> itemsFlat;
//   late final List<Widget> itemsPersonal;
//
//   @override
//   void initState() {
//     super.initState();
//
//     itemsFlat = [
//       if (widget.likeProfileData.listYourFlat?.personalVideo != null &&
//           widget.likeProfileData.listYourFlat!.personalVideo!.isNotEmpty)
//         VideoPlayerWidget(
//             url: widget.likeProfileData.listYourFlat!.personalVideo!),
//       if (widget.likeProfileData.listYourFlat?.personalImages != null &&
//           widget.likeProfileData.listYourFlat!.personalImages!.isNotEmpty)
//         ...widget.likeProfileData.listYourFlat!.personalImages!
//             .map((imageUrl) => _buildImageItem(imageUrl))
//     ];
//
//     itemsPersonal = [
//       if (widget.likeProfileData.tellUsAboutYourself.personalImages.isNotEmpty)
//         ...widget.likeProfileData.tellUsAboutYourself.personalImages
//             .map((imageUrl) => _buildImageItem(imageUrl))
//     ];
//   }
//
//   // Function to build an image with tap to view in fullscreen
//   Widget _buildImageItem(String imageUrl) {
//     return GestureDetector(
//       onTap: () => _showFullScreenImage(imageUrl),
//       child: Image.network(
//         imageUrl,
//         fit: BoxFit.cover,
//       ),
//     );
//   }
//
//   // Function to show full-screen image
//   void _showFullScreenImage(String imageUrl) {
//     showDialog(
//       context: context,
//       builder: (_) => Dialog(
//         backgroundColor: Colors.transparent,
//         child: Stack(
//           children: [
//             InteractiveViewer(
//               child: Image.network(imageUrl, fit: BoxFit.contain),
//             ),
//             Positioned(
//               top: 20,
//               right: 20,
//               child: IconButton(
//                 icon: const Icon(Icons.close, color: Colors.white, size: 30),
//                 onPressed: () => Navigator.of(context).pop(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       final showFlatDetails = controller.showFlatDetails.value;
//       final hasFlat = widget.likeProfileData.hasFlat ?? false;
//
//       if (showFlatDetails) {
//         return hasFlat && itemsFlat.isNotEmpty
//             ? CarouselSlider(
//           options: CarouselOptions(height: 200.0),
//           items: itemsFlat.map((item) {
//             return Builder(
//               builder: (BuildContext context) {
//                 return Container(
//                   width: MediaQuery.of(context).size.width,
//                   margin: const EdgeInsets.symmetric(horizontal: 5.0),
//                   child: item,
//                 );
//               },
//             );
//           }).toList(),
//         )
//             : Center(
//           child: MyTextHelvetica(
//             text: 'No flat images available',
//             fontSize: 16,
//             color: Colors.grey,
//             fontWeight: FontWeight.bold,
//           ),
//         );
//       } else {
//         return itemsPersonal.isNotEmpty
//             ? CarouselSlider(
//           options: CarouselOptions(height: 200.0),
//           items: itemsPersonal.map((item) {
//             return Builder(
//               builder: (BuildContext context) {
//                 return Container(
//                   width: MediaQuery.of(context).size.width,
//                   margin: const EdgeInsets.symmetric(horizontal: 5.0),
//                   child: item,
//                 );
//               },
//             );
//           }).toList(),
//         )
//             : Center(
//           child: MyTextHelvetica(
//             text: 'No personal images available',
//             fontSize: 16,
//             color: Colors.grey,
//             fontWeight: FontWeight.bold,
//           ),
//         );
//       }
//     });
//   }
// }
//


///CLICKABLE IMAGE VIDEO BOTH
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/core/components/text/my_textfont.dart';
import 'package:roomate/data/models/flat_overall_model.dart';
import 'package:roomate/features/flat_personal_profile_screen/controller/flat_personal_profile_controller.dart';
import 'package:roomate/features/flat_personal_profile_screen/view/widget/video_player_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:video_player/video_player.dart';

import '../../../../core/constant/app_images.dart';
import '../../../../core/constant/app_sizer.dart';
import '../../../../data/models/overrall_model.dart';

class ProfileCarousel extends StatefulWidget {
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

    itemsFlat = [
      if (widget.likeProfileData.listYourFlat?.personalVideo != null &&
          widget.likeProfileData.listYourFlat!.personalVideo!.isNotEmpty)
        _buildVideoItem(widget.likeProfileData.listYourFlat!.personalVideo!),
      if (widget.likeProfileData.listYourFlat?.personalImages != null &&
          widget.likeProfileData.listYourFlat!.personalImages!.isNotEmpty)
        ...widget.likeProfileData.listYourFlat!.personalImages!
            .map((imageUrl) => _buildImageItem(imageUrl))
    ];

    itemsPersonal = [
      if (widget.likeProfileData.tellUsAboutYourself.personalImages.isNotEmpty)
        ...widget.likeProfileData.tellUsAboutYourself.personalImages
            .map((imageUrl) => _buildImageItem(imageUrl))
    ];

  }

  // Function to build an image with tap to view in fullscreen
  Widget _buildImageItem(String imageUrl) {
    return GestureDetector(
      onTap: () => _showFullScreenImage(imageUrl),
      // child: Image.network(
      //   imageUrl,
      //   fit: BoxFit.cover,
      // ),
      child: CachedNetworkImage(
        imageUrl:
        imageUrl.isNotEmpty ? imageUrl : AppImage.user,
        placeholder: (context, url) => Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            color: Colors.grey[200],
          ),
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
        fit: BoxFit.cover,
        // height: height * 0.65,
        width: double.infinity,
      ),
    );
  }

  // Function to build a video thumbnail with tap to play in fullscreen
  Widget _buildVideoItem(String videoUrl) {
    return GestureDetector(
      onTap: () => _showFullScreenVideo(videoUrl),
      child: Stack(
        alignment: Alignment.center,
        children: [
          VideoPlayerWidget(url: videoUrl), // Video preview
          const Icon(Icons.play_circle_fill, size: 50, color: Colors.white),
        ],
      ),
    );
  }

  // Function to show full-screen image
  void _showFullScreenImage(String imageUrl) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: Stack(
          children: [
            InteractiveViewer(
              child: Image.network(imageUrl, fit: BoxFit.contain),
            ),
            Positioned(
              top: 20,
              right: 20,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 30),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Function to show full-screen video
  void _showFullScreenVideo(String videoUrl) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.black,
        child: FullScreenVideoPlayer(videoUrl: videoUrl),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final showFlatDetails = controller.showFlatDetails.value;
      final hasFlat = widget.likeProfileData.hasFlat ?? false;

      if (showFlatDetails) {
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

// Full-Screen Video Player Widget
class FullScreenVideoPlayer extends StatefulWidget {
  final String videoUrl;
  const FullScreenVideoPlayer({super.key, required this.videoUrl});

  @override
  State<FullScreenVideoPlayer> createState() => _FullScreenVideoPlayerState();
}

class _FullScreenVideoPlayerState extends State<FullScreenVideoPlayer> {
  late VideoPlayerController _controller;
  bool isPlaying = true;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.videoUrl)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });
    _controller.setLooping(true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
        isPlaying = false;
      } else {
        _controller.play();
        isPlaying = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        if (_controller.value.isInitialized)
          AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller),
          )
        else
          const Center(child: CircularProgressIndicator()),

        // Play/Pause Button
        Positioned(
          child: GestureDetector(
            onTap: _togglePlayPause,
            child: Icon(
              isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
              size: 60,
              color: Colors.white,
            ),
          ),
        ),

        // Close Button
        Positioned(
          top: 20,
          right: 20,
          child: IconButton(
            icon: const Icon(Icons.close, color: Colors.white, size: 30),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ],
    );
  }
}