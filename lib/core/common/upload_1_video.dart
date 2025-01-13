import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:video_player/video_player.dart';
import '../../features/flat_personal_profile_screen/controller/video_uploader_controller.dart';
import '../constant/app_svg.dart';

class Upload1VideoWidget extends StatelessWidget {
  // final RxString personalVideo; // Accept RxString

  const Upload1VideoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final VideoUploaderController upController =
        Get.put(VideoUploaderController(context: context));
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(() {
      // If the video path is not empty, show the video player
      return GestureDetector(
        onTap: () {
          upController.pickVideo(); // Function to pick video from gallery
        },
        child: Card(
          elevation: 2,
          child: Container(
            height: height * 0.25,
            width: width * 0.90,
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              border: Border.all(color: Colors.white),
              borderRadius: BorderRadius.circular(8),
            ),
            child: upController.videoPath.value.isNotEmpty
                ? Stack(
                    children: [
                      // Display the video using VideoPlayer
                      VideoPlayerWidget(
                          videoPath: upController.videoPath.value),
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          icon: Icon(Icons.close, color: Colors.red),
                          onPressed: () {
                            upController.videoPath.value =
                                ''; // Clear the video path
                          },
                        ),
                      ),
                    ],
                  )
                : Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: width * 0.25, vertical: width * 0.163),
                    child: SvgPicture.asset(AppSvg.upload_videos),
                  ),
          ),
        ),
      );
    });
  }
}

class VideoPlayerWidget extends StatefulWidget {
  final String videoPath; // Path of the local video

  const VideoPlayerWidget({super.key, required this.videoPath});

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(File(widget.videoPath))
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _controller.value.isInitialized
        ? ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Stack(
              children: [
                // Video player that plays the local video file
                Positioned.fill(
                  child: FittedBox(
                    fit: BoxFit.cover, // Ensures the video covers the container
                    child: SizedBox(
                      width: _controller.value.size.width,
                      height: _controller.value.size.height,
                      child: VideoPlayer(_controller),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: IconButton(
                    icon: Icon(
                      _isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.white,
                      size: 30,
                    ),
                    onPressed: () {
                      setState(() {
                        if (_isPlaying) {
                          _controller.pause();
                        } else {
                          _controller.play();
                        }
                        _isPlaying = !_isPlaying;
                      });
                    },
                  ),
                ),
              ],
            ),
          )
        : Center(child: CircularProgressIndicator());
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import '../../features/flat_personal_profile_screen/controller/video_uploader_controller.dart';
// import '../constant/app_svg.dart';
//
// class Upload1VideoWidget extends StatelessWidget {
//   final RxString personalVideo; // Accept RxString
//   VideoUploaderController upController  = Get.put(VideoUploaderController());
//    Upload1VideoWidget({super.key, required this.personalVideo});
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Obx(() => GestureDetector(
//       onTap: () {
//         upController.pickVideo();
//       },
//       child: Card(
//         elevation: 2,
//         child: Container(
//           height: height * 0.2,
//           width: width * 0.82,
//           decoration: BoxDecoration(
//             color: Colors.grey.withOpacity(0.1),
//             border: Border.all(color: Colors.white),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: upController.videoPath.value.isNotEmpty
//               ? Stack(
//             children: [
//               Image.network(
//                 personalVideo.value,
//                 fit: BoxFit.cover,
//                 width: double.infinity,
//                 height: double.infinity,
//               ),
//               Align(
//                 alignment: Alignment.topRight,
//                 child: IconButton(
//                   icon: Icon(Icons.close, color: Colors.red),
//                   onPressed: () {
//                     personalVideo.value = ''; // Clear the video URL
//                   },
//                 ),
//               ),
//             ],
//           )
//               : Padding(
//             padding: EdgeInsets.symmetric(
//                 horizontal: width * 0.25, vertical: width * 0.163),
//             child: SvgPicture.asset(AppSvg.upload_videos),
//           ),
//         ),
//       ),
//     ));
//   }
// }

/***********************/

//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../features/flat_personal_profile_screen/controller/video_uploader_controller.dart';
//
// class Upload1VideoWidget extends StatelessWidget {
//   final String userId; // Pass the user ID to this widget
//   final VideoUploaderController controller = Get.put(VideoUploaderController());
//
//   Upload1VideoWidget({required this.userId, Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       return Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           controller.videoPath.value.isEmpty
//               ? Text("No video selected", style: TextStyle(color: Colors.grey))
//               : Text("Video Selected: ${controller.videoPath.value.split('/').last}"),
//           SizedBox(height: 16),
//           ElevatedButton(
//             onPressed: () => controller.pickVideo(),
//             child: Text("Pick Video"),
//           ),
//           SizedBox(height: 16),
//           controller.isUploading.value
//               ? CircularProgressIndicator()
//               : ElevatedButton(
//             onPressed: () async {
//               final String? videoUrl = await controller.uploadVideoToStorage(userId);
//               if (videoUrl != null) {
//                 await controller.saveVideoUrlToFirestore(userId, videoUrl);
//               }
//             },
//             child: Text("Upload Video"),
//           ),
//         ],
//       );
//     });
//   }
// }
