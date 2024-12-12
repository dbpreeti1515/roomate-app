import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roomate/data/data%20sources/local/app_local_storage.dart';
import 'package:video_player/video_player.dart';
import '../../../../../core/constant/app_svg.dart';
import '../../controller/video_uploader_update_controller.dart';


// class Upload1VideoWidgetUp extends StatelessWidget {
//   final RxString personalVideo; // Local video path
//   final RxString personalVideoUrl; // Remote video URL
//
//   Upload1VideoWidgetUp({super.key, required this.personalVideo, required this.personalVideoUrl});
//
//
//   @override
//   Widget build(BuildContext context) {
//     final VideoUploaderUpdateController upController = Get.put(VideoUploaderUpdateController(context: context));
//
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Obx(() {
//       String videoPath = personalVideo.value;
//       String videoUrl = personalVideoUrl.value;
//
//       return GestureDetector(
//         onTap: () async {
//           await upController.pickVideo();
//           if (upController.videoPath.value.isNotEmpty) {
//             personalVideo.value = upController.videoPath.value;
//             personalVideoUrl.value = ''; // Clear the remote video URL when a local video is selected
//           }
//         },
//         child: Card(
//           elevation: 2,
//           child: Container(
//             height: height * 0.2,
//             width: width * 0.82,
//             decoration: BoxDecoration(
//               color: Colors.grey.withOpacity(0.1),
//               border: Border.all(color: Colors.white),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: videoPath.isNotEmpty
//                 ? _buildLocalVideo(videoPath)
//                 : videoUrl.isNotEmpty
//                 ? _buildRemoteVideo(videoUrl)
//                 : _buildPlaceholder(width),
//           ),
//         ),
//       );
//     });
//   }
//
//   /// Builds the local video player with a remove button
//   Widget _buildLocalVideo(String videoPath) {
//     return Stack(
//       children: [
//         VideoPlayerWidgetUp(videoPath: videoPath),
//         Align(
//           alignment: Alignment.topRight,
//           child: IconButton(
//             icon: const Icon(Icons.close, color: Colors.red),
//             onPressed: () {
//               personalVideo.value = ''; // Clear the local video path
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   /// Builds the remote video player with a remove button
//   Widget _buildRemoteVideo(String videoUrl) {
//     return Stack(
//       children: [
//         VideoPlayerWidgetUp(videoPath: videoUrl, isNetwork: true),
//         Align(
//           alignment: Alignment.topRight,
//           child: IconButton(
//             icon: const Icon(Icons.close, color: Colors.red),
//             onPressed: () {
//               personalVideoUrl.value = ''; // Clear the remote video URL
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   /// Builds a placeholder with an upload icon
//   Widget _buildPlaceholder(double width) {
//     return Padding(
//       padding: EdgeInsets.all(width * 0.25),
//       child: SvgPicture.asset(AppSvg.upload_videos),
//     );
//   }
// }
//
// class VideoPlayerWidgetUp extends StatefulWidget {
//   final String videoPath; // Path of the video (local or remote)
//   final bool isNetwork;   // Flag to determine if the video is a network URL
//
//   const VideoPlayerWidgetUp({super.key, required this.videoPath, this.isNetwork = false});
//
//   @override
//   _VideoPlayerWidgetUpState createState() => _VideoPlayerWidgetUpState();
// }
//
// class _VideoPlayerWidgetUpState extends State<VideoPlayerWidgetUp> {
//   late VideoPlayerController _controller;
//   bool _isPlaying = false;
//   bool _isLoading = true;
//   bool _hasError = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _initializeController();
//   }
//
//   void _initializeController() {
//     setState(() {
//       _isLoading = true;
//       _hasError = false;
//     });
//
//     // Initialize the controller based on whether it's a local or network video
//     _controller = widget.isNetwork
//         ? VideoPlayerController.network(widget.videoPath)
//         : VideoPlayerController.file(File(widget.videoPath));
//
//     _controller.initialize().then((_) {
//       setState(() {
//         _isLoading = false;
//       });
//     }).catchError((error) {
//       setState(() {
//         _isLoading = false;
//         _hasError = true;
//       });
//       print("Error initializing video player: $error");
//     });
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     if (_isLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }
//
//     if (_hasError) {
//       return const Center(child: Text('Error loading video', style: TextStyle(color: Colors.red)));
//     }
//
//     return Stack(
//       children: [
//         VideoPlayer(_controller),
//         Align(
//           alignment: Alignment.bottomCenter,
//           child: IconButton(
//             icon: Icon(
//               _isPlaying ? Icons.pause : Icons.play_arrow,
//               color: Colors.white,
//               size: 30,
//             ),
//             onPressed: () {
//               setState(() {
//                 if (_isPlaying) {
//                   _controller.pause();
//                 } else {
//                   _controller.play();
//                 }
//                 _isPlaying = !_isPlaying;
//               });
//             },
//           ),
//         ),
//       ],
//     );
//
//   }
// }



class Upload1VideoWidgetUp extends StatelessWidget {
  final RxString personalVideo; // Accept RxString
   RxString personalVideoUrl; // Accept RxString

  Upload1VideoWidgetUp({super.key,required this.personalVideo, required this.personalVideoUrl });

  @override
  Widget build(BuildContext context) {
    final VideoUploaderUpdateController upController = Get.put(VideoUploaderUpdateController(context: context));
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(() {
      // If the video path is not empty, show the video player
      return GestureDetector(
        onTap: () {
          upController.pickVideo(); // Function to pick video from gallery
          personalVideoUrl.value = '';
        },
        child: Card(
          elevation: 2,
          child: Container(
            height: height * 0.2,
            width: width * 0.82,
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              border: Border.all(color: Colors.white),
              borderRadius: BorderRadius.circular(8),
            ),
            child: upController.videoPath.value.isNotEmpty && personalVideoUrl.value.isEmpty
                ? Stack(
              children: [
                // Display the video using VideoPlayer
                VideoPlayerWidgetUp(videoPath: upController.videoPath.value),
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: Icon(Icons.close, color: Colors.red),
                    onPressed: () {
                      upController.videoPath.value = ''; // Clear the video path
                    },
                  ),
                ),
              ],
            )
                : personalVideoUrl.value.isEmpty ? Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.25, vertical: width * 0.163),
              child: SvgPicture.asset(AppSvg.upload_videos),
            ) : NetworkVideoPlayer(personalVideoUrl) ,
          ),
        ),
      );
    });
  }
}

class VideoPlayerWidgetUp extends StatefulWidget {
  final String videoPath; // Path of the local video

  VideoPlayerWidgetUp({required this.videoPath});

  @override
  _VideoPlayerWidgetUpState createState() => _VideoPlayerWidgetUpState();
}

class _VideoPlayerWidgetUpState extends State<VideoPlayerWidgetUp> {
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
        ? Stack(
      children: [
        // Video player that plays the local video file
        VideoPlayer(_controller),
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
    )
        : Center(child: CircularProgressIndicator());
  }


}

class NetworkVideoPlayer extends StatefulWidget {
  @override
  _NetworkVideoPlayerState createState() => _NetworkVideoPlayerState();

   RxString videoUrl;
   NetworkVideoPlayer(this.videoUrl);
}

class _NetworkVideoPlayerState extends State<NetworkVideoPlayer> {
  late VideoPlayerController _controller;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();

    // Initialize the VideoPlayerController with the video URL
    _controller = VideoPlayerController.network(
      widget.videoUrl.value, // Replace with your video URL
    )
      ..initialize().then((_) {
        setState(() {}); // Ensure the first frame is displayed
      });
  }

  @override
  void dispose() {
    _controller.dispose(); // Clean up the controller when the widget is disposed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: _controller.value.isInitialized
              ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_controller.value.isPlaying) {
                      _controller.pause();
                      _isPlaying = false;
                    } else {
                      _controller.play();
                      _isPlaying = true;
                    }
                  });
                },
                child: Icon(
                  _isPlaying ? Icons.pause : Icons.play_arrow,
                  size: 30,
                ),
              ),
            ],
          )
              : const CircularProgressIndicator(), // Show a loading indicator while the video is being initialized
        ),
      ),
    );
  }
}

