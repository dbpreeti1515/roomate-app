// import 'dart:async';
// import 'dart:developer';
// import 'dart:io';
//
//
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:loader_overlay/loader_overlay.dart';
//
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:roomate/data/models/overrall_model.dart';
// import 'package:roomate/data/services/notifications/notification_service.dart';
// import '../../../commonModals/chatRoomModel.dart' as chatModel ;
// import '../../../commonModals/chatRoomModel.dart';
// import '../../../commonModals/user_model/userModel.dart';
// import '../../../core/common/controller/current_user_controller.dart';
// import '../../../global_user_controller/globalUserController.dart';
// import '../../../repository/chatRepo.dart';
// import '../../../repository/userRepository.dart';
// import '../../flat_personal_profile_screen/controller/block_user_controller.dart';
// import '../../flat_personal_profile_screen/model/blocked_user_model.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ChateDetailScreenController extends GetxController {
//   Rx<ChatRoomModel> chatRoomData = ChatRoomModel().obs;
//   var userName = ''.obs; // To store the passed UserName
//   var myName = ''.obs; // To store the passed UserName
//   RxList<MessageModel> messages =
//       <MessageModel>[].obs; // For storing and updating messages
//   var selectedImage = Rxn<File>(); // Use Rxn for nullable reactive
//   var isUploading = false.obs; // Observing upload status
//   final ChatRepository chatRepository = ChatRepository();
//   OverallModel? currentUser;
//   final textController = TextEditingController().obs;
//   RxString messageText = ''.obs;
//   RxBool isInitilized = false.obs;//
//
//   // UserModel? oppositeUser;
//   RxString audioDuration = '00:00'.obs;
//   RxDouble playbackProgress = 0.0.obs;
//   RxInt totalDuration = 0.obs; // Total duration of the audio in seconds
//   // final FlutterSoundRecorder _audioRecorder = FlutterSoundRecorder();
//   var isRecording = false.obs; // Observing the recording state
//   var isBlockingUser = false.obs; // Observing the recording state
//   // final FlutterSoundPlayer _audioPlayer = FlutterSoundPlayer();
//   // final AudioPlayer _audioPlayer = AudioPlayer();
//   RxInt progressDuration = 0.obs;
//   CurrentUserController currentUserController = Get.put(CurrentUserController());
//
//   // var isPlaying = false.obs;
//   var recordingDuration = '00:00'.obs; // Observable to track duration
//   Timer? _timer;
//   int _seconds = 0;
//
//   RxString playingUrl = ''.obs;
//
//   // GlobalUserController userController = Get.put(GlobalUserController());
//   GlobalUserController userController = Get.put(GlobalUserController());
//   Rx<OverallModel?> userData = Rx<OverallModel?>(null); // Observable UserModel
//
//
//   void bindCurrentUser() {
//     // Bind to the userController's currentUser so that it updates automatically
//     ever(userController.currentUser, (user) {
//       userData.value = user;
//       userData.refresh();  // This refresh ensures any listeners or UI tied to currentUserData will update
//     });
//   }
//
//   int durationToSeconds(String duration) {
//     // Split the duration string into minutes and seconds
//     List<String> parts = duration.split(':');
//     int minutes = int.parse(parts[0]);
//     int seconds = int.parse(parts[1]);
//
//     // Convert total duration to seconds
//     return (minutes * 60) + seconds;
//   }
//
//   String formatTime(int seconds) {
//     // Get the minutes by dividing seconds by 60
//     int minutes = seconds ~/ 60;
//     // Get the remaining seconds
//     int remainingSeconds = seconds % 60;
//
//     // Format the time as MM:SS with leading zeros
//     String formattedTime =
//         '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
//
//     return formattedTime;
//   }
//
//   // Future<void> playAudioFromUrl(String audioUrl, String duration) async {
//   //   try {
//   //     print(totalDuration.value);
//   //     int totalDurationInSeconds = durationToSeconds(duration);
//   //
//   //     final playerState = _audioPlayer.playerState;
//   //     if (playerState.processingState == ProcessingState.idle ||
//   //         playerState.processingState == ProcessingState.completed) {
//   //       print('t|||||||||||||||||||||||||||||||||||||||');
//   //
//   //       await _audioPlayer.setUrl(audioUrl);
//   //       playingUrl.value = audioUrl;
//   //       _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//   //         if (progressDuration.value < totalDurationInSeconds) {
//   //           progressDuration.value += 1;
//   //         } else {
//   //           _timer?.cancel();
//   //           progressDuration.value = 0;
//   //         }
//   //       });
//   //       // await _audioPlayer.play().then((value) {
//   //       //   playingUrl.value = '';
//   //       //   progressDuration.value = 0;
//   //       //   _timer?.cancel();
//   //       // });
//   //     } else {
//   //       await _audioPlayer.stop();
//   //       // isPlaying.value = false;
//   //       playingUrl.value = '';
//   //       progressDuration.value = 0;
//   //       _timer?.cancel();
//   //     }
//   //   } catch (e) {
//   //     print("Error playing audio: $e");
//   //     playingUrl.value = '';
//   //     progressDuration.value = 0;
//   //     _timer?.cancel();
//   //   }
//   // }
//
//
//   String formatDuration(int seconds) {
//     final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
//     final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
//     return '$minutes:$remainingSeconds';
//   }
//
//   RxBool isCancelled = false.obs;
//
//   // Future<void> cancelRecording() async {
//   //   isCancelled.value = true;
//   //   stopRecording();
//   //   print('Recording cancelled');
//   // }
//   //
//   // Future<void> startRecording() async {
//   //   if (!_audioRecorder.isRecording) {
//   //     isCancelled.value = false;
//   //     // Check the microphone permission
//   //     var status = await Permission.microphone.status;
//   //
//   //     if (status.isDenied) {
//   //       // Request permission if not granted
//   //       status = await Permission.microphone.request();
//   //     }
//   //
//   //     if (status.isPermanentlyDenied) {
//   //       showAlertBox();
//   //       return;
//   //     }
//   //     if (status.isGranted) {
//   //       // If the permission is granted, start the recording
//   //       final tempDir = await getTemporaryDirectory();
//   //       String path =
//   //           '${tempDir.path}/audio_${DateTime.now().millisecondsSinceEpoch}.aac';
//   //
//   //       await _audioRecorder.startRecorder(toFile: path);
//   //       _startRecordingTimer(); // Start the timer for the recording duration
//   //       isRecording.value = true;
//   //     } else {
//   //       showAlertBox();
//   //     }
//   //   }
//   // }
//
//   showAlertBox() {
//     return showDialog(
//         context: Get.context!,
//         builder: (context) {
//           return AlertDialog(
//             title: Text('Permission Denied'),
//             content: Text(
//                 'Please grant microphone permission to record audio from your device.'),
//             actions: [
//               TextButton(
//                 onPressed: () async {
//                   await openAppSettings();
//                   Get.back();
//                 },
//                 child: Text('Allow'),
//               ),
//               TextButton(
//                 onPressed: () {
//                   Get.back();
//                 },
//                 child: Text('Cancel'),
//               ),
//             ],
//           );
//         });
//   }
//
//   // Future<String?> stopRecording() async {
//   //   if (_audioRecorder.isRecording) {
//   //     String? path = await _audioRecorder.stopRecorder();
//   //     _stopRecordingTimer(); // Stop the timer
//   //     isRecording.value = false;
//   //     return path;
//   //   }
//   //   return null;
//   // }
//
//   // Future<void> stopAndSendAudio(String chatRoomId) async {
//   //   String? audioPath = await stopRecording();
//   //
//   //   if (audioPath != null) {
//   //     if (durationToSeconds(audioDuration.value) > 1)
//   //       await uploadAudioFile(chatRoomId, audioPath);
//   //   }
//   // }
//
//   // Upload the recorded audio file to Firebase Storage and send the message
//
//   Future<void> uploadAudioFile(String chatRoomId, String audioFilePath) async {
//     try {
//       await chatRepository.sendMessage(
//         chatRoomId: chatRoomId,
//         textMessage: '',
//         audioFilePath: audioFilePath,
//         messageType: chatModel.MessageType.audio,
//         audioDuration: audioDuration.value,
//       );
//     } catch (e) {
//       print('Error uploading audio file: $e');
//     }
//   }
//
//   RxBool isImageUploading = false.obs;
//
//   Future<void> uploadImageFile(String chatRoomId, File file,BuildContext context) async {
//     try {
//       Navigator.pop(context);
//       // Get.back();
//       await ChatRepository()
//           .sendMessage(
//         chatRoomId: chatRoomId,
//         textMessage: '', // No text, just image
//         imageFilePath: file,
//         messageType: chatModel.MessageType.image,
//       )
//           .then((value) {})
//           .catchError((e) {
//         print('Error sending image message: $e');
//       });
//     } catch (e) {
//       print('Error uploading image: $e');
//     }
//   }
//
//   Future<void> fetchCurrentUser(BuildContext context) async {
//     // currentUser = await UserRepository().getCurrentUser(context);
//     currentUser = currentUserController.currentUserData.value;
//   }
//
//   void fetchMessages(String chatRoomId) {
//     chatRepository.getMessages(chatRoomId).listen((fetchedMessages) {
//       print('ppppp');
//       print("***************************************");
//
//       messages.assignAll(fetchedMessages);
//     });
//   }
//
//   Future<void> markMessagesAsRead(String chatRoomId) async {
//     if (currentUser != null) {
//       await chatRepository.markMessagesAsSeen(
//         chatRoomId,
//       );
//     }//
//   }
//
//   Future<void> sendMessage(List<dynamic> tokens , String message, bool isMessageNotifAllowed) async {
//     // log("____________________token___________${tokens.length}");
//     // print("_______________________________$myName");
//
//     // SharedPreferences prefs = await SharedPreferences.getInstance();
//
//     // print("-----------------------isMessageNotificationEnabled = $isMessageNotifAllowed ")
//
//     for(String  e in tokens) {
//       if(myName.value != '' && isMessageNotifAllowed ){
//
//         var currentUserController =  Get.put(CurrentUserController());
//         // var token = currentUserController.currentUserData.value?.fcm_token?.last ?? "";
//         // var uid = currentUserController.currentUserData.value?.userData?.userId ?? "";
//         print("-----------------------tt = ${e}");//
//
//         NotificationService().sendPushNotification(e, myName.value, message.length > 30 ? message.substring(0, 30)  : message);
//       }
//     }
//
//     try {
//       await chatRepository.sendMessage(
//         chatRoomId: chatRoomData.value.chatRoomId!,
//         textMessage: message,
//         messageType: chatModel.MessageType.text,
//       );
//
//     } catch (e) {
//       print('Error sending message: $e');
//     }
//   }
//
//   Rxn<OverallModel?> oppositeUser = Rxn<OverallModel?>();
//
//   Future<void> getOppUser(BuildContext context) async {
//     try {
//       // Fetch opposite user based on current participants
//       var oppositeParticipant = chatRoomData.value.participants!.firstWhere(
//               (participant) =>
//           participant.userId != FirebaseAuth.instance.currentUser!.uid);
//
//       OverallModel? fetchedUser =
//       await UserRepository().fetchUserById(oppositeParticipant.userId, context);
//       oppositeUser.value = fetchedUser; // Set the opposite user
//
//       // Initialize block status once opposite user is fetched
//       initializeBlockStatus();
//     } catch (e) {
//       print("Error fetching opposite user: $e");
//     }
//   }
//
//   // Future<void> getOppUser() async {
//   //   var oppositeParticipant = chatRoomData.value.participants!.firstWhere(
//   //       (participant) =>
//   //           participant.userId != FirebaseAuth.instance.currentUser!.uid);
//   //   print(oppositeParticipant.userId);
//   //   UserModel? fetchedUser =
//   //       await UserRepository().getUserById(oppositeParticipant.userId);
//   //   oppositeUser.value = fetchedUser;
//   //
//   //   initializeBlockStatus();
//   //
//   // }
//
//   RxBool isBlocked = false.obs; // Observable for block status
//   // RxBool isBlockedByCurrentUser = false.obs; // True if current user blocked the opposite user
//   RxBool isBlockedByOppositeUser =
//       false.obs; // True if opposite user blocked the current user
//   // Method to initialize block status based on opposite user
//
//   void initializer(BuildContext context, ChatRoomModel chatRoom) async {
//     chatRoomData.value = chatRoom;
//
//     if (chatRoom.chatRoomId != null) {
//       final id = chatRoom.chatRoomId!;
//
//       await getOppUser(context);
//       await markMessagesAsRead(id);
//       listenChatRoom();
//       //  listenForSeenMessages(id);
//       initializeBlockStatus();
//     }
//   }
//
//   void initializeBlockStatus() {
//     // Ensure `oppositeUser` and `currentUser` are available
//     currentUser = currentUserController.currentUserData.value;
//     log('11111111111************************ ${oppositeUser.value} ${currentUser}');
//     if (oppositeUser.value != null && currentUser != null) {
//       String oppositeUserId = oppositeUser.value!.userData.userId;
//       String currentUserId = currentUser!.userData.userId;
//
//       // Find the `isUserBlock` status for both current user and opposite user
//       isBlocked.value = chatRoomData.value.participants!
//           .firstWhere((participant) => participant.userId == oppositeUserId)
//           .isUserBlock;
//
//       isBlockedByOppositeUser.value = chatRoomData.value.participants!
//           .firstWhere((participant) => participant.userId == currentUserId)
//           .isUserBlock;
//
//       isBlocked.refresh();
//       isBlockedByOppositeUser.refresh();
//
//       update();
//       log('************************');
//
//       log("Current user blocked opposite user: ${isBlocked.value}");
//       log(
//           "Opposite user blocked current user: ${isBlockedByOppositeUser.value}");
//     }else{
//       log('22222222************************');
//     }
//   }
//
//
//   // Update Block Status
//   Future<void> updateBlockStatus(BuildContext context, bool blockStatus) async {
//     try {
//       context.loaderOverlay.show();
//
//       isBlockingUser.value = true;
//       final oppUserId = oppositeUser.value!.userData.userId;
//
//       // Update the block status in the chat room participants list
//       List<Participant> updatedParticipants =
//       chatRoomData.value.participants!.map((participant) {
//         if (participant.userId == oppUserId) {
//           return Participant(
//             isUserBlock: blockStatus,
//             userId: oppUserId,
//           );
//         }
//         return participant;
//       }).toList();
//
//       final body = {
//         'participants': updatedParticipants.map((p) => p.toMap()).toList()
//       };
//
//       await chatRepository.updateSingleField(
//         chatRoomData.value.chatRoomId!,
//         body,
//       );
//
//       // await updateUser(blockStatus);
//
//       chatRoomData.value.participants = updatedParticipants;
//       chatRoomData.refresh();
//       isBlocked.value = blockStatus;
//       await Future.delayed(const Duration(milliseconds: 500));
//       initializeBlockStatus();
//
//       print('User with id $oppUserId  block status updated to $blockStatus');
//     } catch (error, stackTrace) {
//       // ChatHelper.onErrorHandler(error, stackTrace);
//     } finally {
//       context.loaderOverlay.hide();
//       isBlockingUser.value = false;
//     }
//   }
//
//
//   void listenChatRoom() {
//     FirebaseFirestore.instance
//         .collection('chatRooms')
//         .doc(chatRoomData.value.chatRoomId)
//         .snapshots()
//         .listen((snapshot) {
//       if (snapshot.exists) {
//         chatRoomData.value =
//             ChatRoomModel.fromMap(snapshot.data() as Map<String, dynamic>);
//         initializeBlockStatus();
//       }
//     });
//   }
//
// // Future<void> blockUser(String userId, bool blockStatus,BuildContext context ) async {
// //   try {
// //     // Reference the chat room document in Firestore
// //     DocumentReference chatRoomRef = FirebaseFirestore.instance
// //         .collection('chatRooms')
// //         .doc(chatRoomData.value.chatRoomId);
// //
// //     // Reference the current user's document in Firestore
// //     DocumentReference currentUserRef = FirebaseFirestore.instance
// //         .collection('Users')
// //         .doc(currentUser?.userData.userId);
// //
// //     // Update the block status in the chat room participants list
// //     List<Participant> updatedParticipants = chatRoomData.value.participants!.map((participant) {
// //       if (participant.userId == userId) {
// //         return Participant(
// //           isUserBlock: blockStatus,
// //           userId: participant.userId,
// //         );
// //       }
// //       return participant;
// //     }).toList();
// //
// //     // Update Firestore with the modified participants list in chat room
// //     await chatRoomRef.update({
// //       'participants': updatedParticipants.map((p) => p.toMap()).toList(),
// //     });
// //
// //
// //     try {
// //
// //     await Get.put(BlockUserController()).blockUser(true, userId, "blocked", DateTime.now().toIso8601String(),context);
// //     } catch (e) {
// //
// //       print('Error updating blocked users: $e');
// //
// //     }
// //
// //     // Update local model to reflect the changes
// //     // userData.value = userData.value!.copyWith(blockedUsers: updatedBlockedUsers);
// //     userData.refresh(); // Ensures the UI updates based on the new blockedUsers list
// //     chatRoomData.value.participants = updatedParticipants;
// //     userController.loadCurrentUser(context);
// //     isBlocked.value = blockStatus;
// //     chatRoomData.refresh();
// //     print('User $userId block status updated to $blockStatus');
// //     // print('Current user blocked users list: $updatedBlockedUsers');
// //   } catch (e,s) {
// //     print('Error updating block status: $e $s');
// //   }
// // }
//
//
//
// }
//
