import 'dart:developer';
import 'dart:io';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/features/chateDetailScreen/views/widget/block_report_chat.dart';
import 'package:roomate/features/chateDetailScreen/views/widget/report_user_dropdown.dart';

import '../../../../theme/theme_helper.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../commonModals/chatRoomModel.dart';
import '../../../core/common/common_widget.dart';
import '../../../core/components/text/my_text_poppins.dart';
import '../../../core/components/text/my_textfont.dart';
import '../../../core/constant/app_colors.dart';
import '../../../core/utils/my_shared_preference.dart';
import '../../../core/utils/notification_permission_manager.dart';
import '../../../data/models/overrall_model.dart';
import '../../../data/services/notifications/notification_service.dart';
import '../../../repository/chatRepo.dart';
import '../../chat/views/widgets/customeImageView.dart';
import '../../flat_personal_profile_screen/view/widget/block_report_bottom_sheet.dart';
import '../controllers/chate_detail_screen_controller.dart';

class ChateDetailScreenView extends StatefulWidget {
  ChateDetailScreenView(
      {super.key,
      required this.chatRoom,
      required this.myName,
      required this.overallModel,
      required this.userName});
  ChatRoomModel chatRoom;
  String userName;
  var myName;
  OverallModel overallModel;

  @override
  State<ChateDetailScreenView> createState() => _ChateDetailScreenViewState();
}

class _ChateDetailScreenViewState extends State<ChateDetailScreenView> {
  // final TextEditingController _textController = TextEditingController();
  final TextEditingController addController = TextEditingController();

  final ChateDetailScreenController controller =
      Get.put(ChateDetailScreenController());

  final ScrollController _scrollController = ScrollController();

  final ImagePicker _imagePicker = ImagePicker();
  Future<void> getMesssagesHere() async {
    await ChatRepository()
        .getMessages(widget.chatRoom.chatRoomId!)
        .listen((messageList) {
      controller.messages.value = messageList;
    });
    controller.isInitilized.value = true;
  }

  // @override
  // void initState() {
  //   final controller = Get.put(ChateDetailScreenController());
  //   getMesssagesHere();
  //
  //   Future.delayed(Duration(seconds: 2), (){
  //     controller.chatRoomData.value = widget.chatRoom;
  //     controller.userName.value = widget.userName;
  //     var oppositeParticipant = controller.chatRoomData.value.participants!
  //         .firstWhere((participant) =>
  //     participant.userId != FirebaseAuth.instance.currentUser!.uid);
  //
  //     print(oppositeParticipant.userId);
  //     print(FirebaseAuth.instance.currentUser!.uid);
  //     print('++++++++++++++++++++++++++++++++++++++++++++++++');
  //   });
  // }

  @override
  void initState() {
    super.initState();
    final controller = Get.put(ChateDetailScreenController());
    getMesssagesHere();

    // Use WidgetsBinding to schedule a callback after the build phase
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.chatRoomData.value = widget.chatRoom;
      controller.userName.value = widget.userName;
      controller.myName.value = widget.myName;

      controller.initializer(context, widget.chatRoom);
      var oppositeParticipant = controller.chatRoomData.value.participants!
          .firstWhere((participant) =>
              participant.userId != FirebaseAuth.instance.currentUser!.uid);

      print(oppositeParticipant.userId);
      print(FirebaseAuth.instance.currentUser!.uid);
      print('++++++++++++++++++++++++++++++++++++++++++++++++');
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    // controller.getOppUser(oppositeParticipant.userId);

    // log("-----------widget.areYouBlockedUser = -${widget.areYouBlockedUser}");
    return Scaffold(
      // appBar: AppBar(
      //   toolbarHeight: width*0.275,
      //   backgroundColor: theme.primaryColor,
      //   leading : IconButton(
      //     icon: Icon(Icons.arrow_back_ios_new, size: width * 0.05, color: Colors.white,),
      //     onPressed: () => Navigator.pop(context),
      //   ),
      //   title  : Obx(
      //     () => controller.isInitilized.value ?  Container(
      //       padding: EdgeInsets.only(top : height * 0.022),
      //       child: Row(
      //         crossAxisAlignment: CrossAxisAlignment.start,
      //         mainAxisAlignment: MainAxisAlignment.start,
      //         children: [
      //           CircleAvatar(
      //             radius: 30.0, // Profile picture size
      //             backgroundImage: NetworkImage('https://picsum.photos/250?image=9',),
      //           ),
      //           SizedBox(width: 12,),
      //           Text(controller.userName.value,
      //               style: TextStyle(
      //                   color: Colors.white,
      //                   fontWeight: FontWeight.bold, fontSize: width * 0.045)),
      //         ],
      //       ),
      //     ) : CircularProgressIndicator(),
      //   ),
      //   // actions: [
      //   //   // Video call button
      //   //   IconButton(
      //   //     icon: SvgPicture.asset('assets/svg/icons/Call_icon.svg'),
      //   //     onPressed: () async {
      //   //       // Fetch the opposite user
      //   //       await controller.getOppUser();
      //   //
      //   //       // Check if oppositeUser is non-null before proceeding
      //   //       if (controller.oppositeUser.value != null) {
      //   //         Get.to(
      //   //           CallAcceptDeclinePage(
      //   //             user: controller.oppositeUser.value!,
      //   //             callType: CallType.audio,
      //   //           ),
      //   //           // arguments: {
      //   //           //   'user': controller.oppositeUser.value!,      // Pass the user model
      //   //           //   'callType': CallType.audio,     // or CallType.audio based on your requirement
      //   //           //   'callStatus': DuringCallStatus.calling, // Set call status
      //   //           //   'roomId': 'your-room-id-here',  // If joining an existing room
      //   //           // },
      //   //         );
      //   //         // Navigator.push(
      //   //         //   context,
      //   //         //   MaterialPageRoute(
      //   //         //     builder: (context) => CallAcceptDeclinePage(
      //   //         //       user: controller.oppositeUser.value!,
      //   //         //       callType: CallType.audio,
      //   //         //     ),
      //   //         //   ),
      //   //         // );
      //   //       } else {
      //   //         // Handle the case where the user could not be fetched
      //   //         print('Opposite user is null. Cannot initiate video call.');
      //   //       }
      //   //     },
      //   //   ),
      //   //
      //   //   IconButton(
      //   //     icon: SvgPicture.asset('assets/svg/icons/Video_Icon.svg'),
      //   //     onPressed: () async {
      //   //       // Fetch the opposite user
      //   //       await controller.getOppUser();
      //   //
      //   //       // Check if oppositeUser is non-null before proceeding
      //   //       if (controller.oppositeUser.value != null) {
      //   //         Get.to(
      //   //           CallAcceptDeclinePage(
      //   //             user: controller.oppositeUser.value!,
      //   //             callType: CallType.video,
      //   //           ),
      //   //           // arguments: {
      //   //           //   'user': controller.oppositeUser.value!,      // Pass the user model
      //   //           //   'callType': CallType.video,     // or CallType.audio based on your requirement
      //   //           //   'callStatus': DuringCallStatus.calling, // Set call status
      //   //           //   'roomId': 'your-room-id-here',  // If joining an existing room
      //   //           // },
      //   //         );
      //   //         // Navigator.push(
      //   //         //   context,
      //   //         //   MaterialPageRoute(
      //   //         //     builder: (context) => CallAcceptDeclinePage(
      //   //         //       user: controller.oppositeUser.value!,
      //   //         //       callType: CallType.video,
      //   //         //     ),
      //   //         //   ),
      //   //         // );
      //   //       } else {
      //   //         // Handle the case where the user could not be fetched
      //   //         print('Opposite user is null. Cannot initiate video call.');
      //   //       }
      //   //     },
      //   //   ),
      //   //   SizedBox(
      //   //     width: width * 0.03,
      //   //   )
      //   //
      //   //   // IconButton(onPressed: (){}, icon: Icon)
      //   //
      //   //   // IconButton(
      //   //   //   icon: Icon(Icons.video_call),
      //   //   //   onPressed: () {
      //   //   //     String currentUserId = FirebaseAuth.instance.currentUser!.uid;
      //   //   //     //String chatRoomId = controller.chatRoomData.value.chatRoomId!;  // Replace with your logic to get chatRoomId
      //   //   //    // String receiverUserId = oppositeParticipant.userId;  // Replace with the ID of the user you're chatting with
      //   //   //     // Get.to(
      //   //   //     //   VideoCallScreen(
      //   //   //     //     currentUserId: currentUserId,  // Current user ID
      //   //   //     //     chatId: chatRoomId,         // Chat or call session ID
      //   //   //     //     receiverUserId: receiverUserId, // Receiver's user ID
      //   //   //     //     isCaller: true,             // Whether this user is the caller
      //   //   //     //   ),
      //   //   //     // );
      //   //   //     // Navigator.push(
      //   //   //     //   context,
      //   //   //     //   MaterialPageRoute(
      //   //   //     //     builder: (context) => VideoCallScreen(
      //   //   //     //       currentUserId: currentUserId,
      //   //   //     //       chatId: chatRoomId,
      //   //   //     //       receiverUserId: receiverUserId,
      //   //   //     //       isCaller: true,
      //   //   //     //
      //   //   //     //       // Optional, if you want to handle it
      //   //   //     //     ),
      //   //   //     //   ),
      //   //   //     // );
      //   //   //   },
      //   //   // ),
      //   // ],
      // ),

      appBar: PreferredSize(
        preferredSize:
            Size.fromHeight(height * 0.09), // Custom height for AppBar
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20.0), // Left curve
            bottomRight: Radius.circular(20.0), // Right curve
          ),
          child: AppBar(
            backgroundColor:
                AppColor.appBarprimaryColor, // AppBar background color
            automaticallyImplyLeading: false, // Disable default back button
            flexibleSpace: Padding(
              padding:
                  EdgeInsets.only(top: height * 0.04), // Adjust top padding
              child: Obx(
                () => controller.isInitilized.value
                    ? Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.center, // Align items vertically
                        children: [
                          IconButton(
                            icon: Icon(
                              Icons.arrow_back_ios_new,
                              size: width * 0.05,
                              color: Colors.white,
                            ),
                            onPressed: () => Navigator.pop(context),
                          ),
                          InkWell(
                            onTap: () {
                              // log("---------------------------overallModel is ${widget.overallModel.userData.name}");
                              context.pushNamed(
                                  RouteConstants.flat_personal_profile_screen,
                                  extra: {
                                    'user': widget.overallModel,
                                    'fromScreen': 'explore'
                                  });
                            },
                            child: Container(
                                width: 42,
                                // child : CircleAvatar(
                                //   radius: 22.0, // Profile picture size
                                //   backgroundImage: NetworkImage(
                                //     widget.overallModel.profilePic ?? widget.overallModel.tellUsAboutYourself.personalImages.first,
                                //   ),
                                // ), //
                                child: CustomeImageview(
                                    imageUrl: widget.overallModel.profilePic ??
                                        widget.overallModel.tellUsAboutYourself
                                            .personalImages.first)),
                          ),
                          SizedBox(width: 12), // Space between avatar and text
                          Column(
                            mainAxisAlignment: MainAxisAlignment
                                .center, // Center text vertically
                            crossAxisAlignment: CrossAxisAlignment
                                .start, // Align text to the left
                            children: [
                              Text(
                                controller.userName.value,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: width * 0.045,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          controller.isBlocked.value
                              ? SizedBox()
                              : PopupMenuButton<String>(
                                  icon: Icon(
                                    Icons.more_vert,
                                    color: Colors.white,
                                  ),
                                  onSelected: (value) async {
                                    if (value == 'Block') {
                                      print(
                                          "------------ Blocked User Id is ${widget.overallModel.userData.userId}");
                                      showModalBottomSheet(
                                        context: context,
                                        shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(20),
                                            topRight: Radius.circular(20),
                                          ),
                                        ),
                                        builder: (context) => BlockReportChat(
                                            false.obs, false,
                                            userId: widget
                                                .overallModel.userData.userId),
                                      );
                                    } else {
                                      showModalBottomSheet(
                                        context: context,
                                        shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(20),
                                            topRight: Radius.circular(20),
                                          ),
                                        ),
                                        builder: (context) =>
                                            ReportUserDropdown(true.obs, false,
                                                userId: widget.overallModel
                                                    .userData.userId),
                                      );
                                    }
                                  },
                                  itemBuilder: (BuildContext context) => [
                                    PopupMenuItem(
                                      value: 'Block',
                                      child: Text('Block'),
                                    ),
                                    PopupMenuItem(
                                      value: 'Report User',
                                      child: Text('Report User'),
                                    ),
                                  ],
                                ),
                        ],
                      )
                    : Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      ),
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(
              () {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (_scrollController.hasClients) {
                    _scrollController.animateTo(
                      _scrollController.position.minScrollExtent,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    );
                  }
                });

                ChatRepository().markMessagesAsSeen(
                    controller.chatRoomData.value.chatRoomId ?? '');
                return ListView.separated(
                  controller: _scrollController,
                  padding: EdgeInsets.symmetric(
                      horizontal: width * 0.04, vertical: width * 0.02),
                  reverse: true,
                  itemCount: controller.messages.value.length,
                  separatorBuilder: (context, index) =>
                      SizedBox(height: width * 0.02),
                  itemBuilder: (context, index) {
                    var message = controller.messages[index];
                    bool isSent = message.senderID ==
                        FirebaseAuth.instance.currentUser?.uid;

                    var messageTime = DateFormat('hh:mm a')
                        .format(DateTime.parse(message.createdAt));
                    IconData statusIcon;
                    Color iconColor;
                    // Check if the message has been seen by the other user
                    if (isSent) {
                      if (message.isSeenBy.keys.any((id) =>
                          id != FirebaseAuth.instance.currentUser?.uid &&
                          message.isSeenBy[id] == true)) {
                        statusIcon = Icons.check;
                        iconColor = Colors.blue; // Seen by other user
                      } else {
                        statusIcon = Icons.check_circle;
                        iconColor = Colors.grey; // Delivered but not seen
                      }
                    } else {
                      statusIcon = Icons.check;
                      iconColor = Colors.grey; // Sent but not delivered
                    }

                    return Row(
                      mainAxisAlignment: isSent
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      children: [
                        Container(
                          constraints: BoxConstraints(maxWidth: width * 0.75),
                          padding: EdgeInsets.symmetric(
                              // horizontal: message.message.isEmpty &&
                              //         message.attachmentUrl != null &&
                              //         message.attachmentUrl!.isNotEmpty
                              horizontal:
                                  message.messageType == MessageType.image
                                      ? 0
                                      : width * 0.03,
                              // vertical: message.message.isEmpty &&
                              //         message.attachmentUrl!.isNotEmpty
                              vertical: message.messageType == MessageType.image
                                  ? 0
                                  : width * 0.02),
                          decoration: BoxDecoration(
                            // color: message.message.isEmpty &&
                            //         message.attachmentUrl!.isNotEmpty
                            color: message.messageType == MessageType.image
                                ? Colors.transparent
                                : isSent
                                    // ? AppChatColor.chatReceiver
                                    ? Color(0xFF188CA3).withOpacity(0.25)
                                    : AppChatColor.chatSender,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(width * 0.025),
                              topRight: Radius.circular(width * 0.025),
                              bottomLeft: isSent
                                  ? Radius.circular(width * 0.025)
                                  : Radius.zero,
                              bottomRight: isSent
                                  ? Radius.zero
                                  : Radius.circular(width * 0.025),
                            ),
                            // boxShadow: [
                            //   if (message.message.isNotEmpty)
                            //     BoxShadow(
                            //       color: Colors.black.withOpacity(0.1),
                            //       blurRadius: 6,
                            //       offset: const Offset(0, 3),
                            //     ),
                            // ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              // Display the message text if available
                              if (message.message.isNotEmpty &&
                                  message.messageType == MessageType.text)
                                MyTextPoppins(
                                  text: message.message,
                                  color: isSent ? Colors.black : Colors.black,
                                  fontSize: width * 0.041,
                                  fontWeight: FontWeight.w500,
                                  textAlign: TextAlign.start,
                                ),

                              if (message.attachmentUrl != null &&
                                  message.attachmentUrl!.isNotEmpty &&
                                  _isImageFile(message.attachmentUrl!) &&
                                  message.messageType == MessageType.image)
                                GestureDetector(
                                  onTap: () {
                                    _openFile(message
                                        .attachmentUrl!); // Open with OpenFilex
                                  },
                                  child: ClipRRect(
                                    borderRadius:
                                        BorderRadius.circular(width * 0.02),
                                    child: CachedNetworkImage(
                                      imageUrl: message.attachmentUrl!,
                                      fit: BoxFit.fill,
                                      height: height * 0.25,
                                      width: width * 0.36,
                                      placeholder: (context, url) =>
                                          Shimmer.fromColors(
                                        baseColor: Colors.grey[300]!,
                                        highlightColor: Colors.grey[100]!,
                                        child: Container(
                                          color: Colors.white,
                                          height: height * 0.25,
                                          width: width * 0.36,
                                        ),
                                      ),
                                      errorWidget: (context, url, error) =>
                                          const Icon(Icons.error),
                                    ),
                                  ),
                                ),

                              if (message.audioUrl != null &&
                                  message.audioUrl!.isNotEmpty &&
                                  message.messageType == MessageType.audio)
                                Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(Icons.audiotrack,
                                            color: isSent
                                                ? Colors.white
                                                : Colors.black,
                                            size: width * 0.05),
                                        SizedBox(width: width * 0.02),
                                        MyTextPoppins(
                                          text: 'Audio Message',
                                          color: isSent
                                              ? Colors.white
                                              : Colors.black,
                                          fontSize: width * 0.03,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        Expanded(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              MyTextPoppins(
                                                  text: message.audioDuration ??
                                                      '00:00',
                                                  color: isSent
                                                      ? Colors.white
                                                      : Colors.black,
                                                  fontSize: width * 0.03,
                                                  fontWeight: FontWeight.w700),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    // Obx(() => Row(
                                    //       children: [
                                    //         // IconButton(
                                    //         //     // onPressed: () {
                                    //         //     //   controller.playAudioFromUrl(
                                    //         //     //       message.audioUrl!,
                                    //         //     //       message.audioDuration!);
                                    //         //     // },
                                    //         //     icon: message.audioUrl ==
                                    //         //             controller
                                    //         //                 .playingUrl.value
                                    //         //         ? Icon(
                                    //         //             Icons.pause,
                                    //         //             color: isSent
                                    //         //                 ? Colors.white
                                    //         //                 : Colors.black,
                                    //         //             size: width * 0.08,
                                    //         //           )
                                    //         //         : Icon(
                                    //         //             Icons
                                    //         //                 .play_arrow_outlined,
                                    //         //             color: isSent
                                    //         //                 ? Colors.white
                                    //         //                 : Colors.black,
                                    //         //             size: width * 0.08,
                                    //         //           )),
                                    //         SizedBox(
                                    //           width: width * 0.02,
                                    //         ),
                                    //         MyTextPoppins(
                                    //             text: message.audioUrl ==
                                    //                     controller
                                    //                         .playingUrl.value
                                    //                 ? controller.formatDuration(
                                    //                     controller
                                    //                         .progressDuration
                                    //                         .value)
                                    //                 : "00:00",
                                    //             color: isSent
                                    //                 ? Colors.white
                                    //                 : Colors.black,
                                    //             fontSize: width * 0.03,
                                    //             fontWeight: FontWeight.w700),
                                    //       ],
                                    //     ))
                                  ],
                                ),

                              if (message.messageType == MessageType.image &&
                                  message.message.isEmpty &&
                                  (message.attachmentUrl == null ||
                                      message.attachmentUrl!.isEmpty))
                                ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(width * 0.02),
                                  child: Shimmer.fromColors(
                                    baseColor: Colors.grey[300]!,
                                    highlightColor: Colors.grey[100]!,
                                    child: Container(
                                      color: Colors.white,
                                      height: height * 0.25,
                                      width: width * 0.36,
                                    ),
                                  ),
                                ),

                              if (message.messageType == MessageType.audio &&
                                  message.message.isEmpty &&
                                  (message.audioUrl == null ||
                                      message.audioUrl!.isEmpty))
                                Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(Icons.audiotrack,
                                            color: Colors.white,
                                            size: width * 0.05),
                                        SizedBox(width: width * 0.02),
                                        MyTextPoppins(
                                          text: 'Audio Message',
                                          color: Colors.white,
                                          fontSize: width * 0.03,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        Expanded(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              MyTextPoppins(
                                                  text: '00:00',
                                                  color: Colors.white,
                                                  fontSize: width * 0.03,
                                                  fontWeight: FontWeight.w700),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: width * 0.025,
                                              vertical: height * 0.015),
                                          child: SizedBox(
                                            width: width * 0.07,
                                            height: width * 0.07,
                                            child:
                                                const CircularProgressIndicator(
                                              color: Colors.white,
                                              strokeWidth: 3,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width * 0.02,
                                        ),
                                        MyTextPoppins(
                                            text: "00:00",
                                            color: Colors.white,
                                            fontSize: width * 0.03,
                                            fontWeight: FontWeight.w700),
                                      ],
                                    )
                                  ],
                                ),

                              if (message.messageType != MessageType.audio)
                                SizedBox(height: width * 0.01),

                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    messageTime,
                                    style: TextStyle(
                                      color: message.messageType ==
                                              MessageType.image
                                          ? Colors.black
                                          : isSent
                                              ? Colors.black54
                                              : Colors.black54,
                                      fontSize: width * 0.03,
                                    ),
                                  ),
                                  SizedBox(width: width * 0.01),
                                  isSent
                                      ? SvgPicture.asset(
                                          'assets/svg/icons/doubleCheckIcon.svg',
                                          color: iconColor,
                                          width: width * 0.045,
                                        )
                                      : const SizedBox(),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Obx(
                () => controller.isRecording.value
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          MyTextPoppins(
                            text: 'Swipe Up ↑ Or Click Here To Cancel',
                            color: Colors.black,
                            fontSize: width * 0.03,
                            fontWeight: FontWeight.w500,
                          ),
                          Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: width * 0.06,
                                  vertical: height * 0.02),
                              padding: EdgeInsets.all(width * 0.02),
                              decoration: BoxDecoration(
                                color: Colors.redAccent,
                                borderRadius:
                                    BorderRadius.circular(width * 0.1),
                              ),
                              child: IconButton(
                                  onPressed: () {
                                    // controller.cancelRecording();
                                  },
                                  icon: Icon(
                                    Icons.delete_outline,
                                    color: Colors.white,
                                    size: width * 0.08,
                                  ))),
                        ],
                      )
                    : SizedBox(),
              ),
              // Container(
              //   padding: EdgeInsets.all(width*0.03),
              //   color: AppChatColor.chatScreenBlue.withOpacity(0.15),
              //   height: height * 0.095,
              //   child: Container(
              //     decoration: BoxDecoration(
              //       color: Colors.white,
              //       borderRadius: BorderRadius.circular(width * 0.1),
              //     ),
              //     child: Padding(
              //       padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              //       child:
              //       Obx(
              //          () {//
              //            log("-------------------isUserBlockedYou = ${widget.isUserBlockedYou}");
              //             log("-------------------areYouBlockedUser = ${widget.areYouBlockedUser}");
              //           return Row(
              //             children: [
              //               SizedBox(
              //                 width: widget.isUserBlockedYou || widget.areYouBlockedUser ? width*0.8 : width*0.6,
              //                 child: Container(
              //                   decoration: BoxDecoration(
              //                     color: Colors.white,
              //                     borderRadius: BorderRadius.circular(width * 0.1),
              //                   ),
              //                   child: widget.isUserBlockedYou || controller.isBlockedByOppositeUser.value ? Padding(
              //                     padding: const EdgeInsets.all(18.0),
              //                     child: Text("${widget.overallModel.tellUsAboutYourself.fullName ?? "User" } Blocked You!",style: theme.textTheme.bodyLarge!.copyWith()),
              //                   ) :  widget.areYouBlockedUser || controller.isBlocked.value ? Padding(
              //                     padding: const EdgeInsets.all(18.0),
              //                     child: Text("You have Blocked ${widget.overallModel.tellUsAboutYourself.fullName ?? "User" }!  " ,style: theme.textTheme.bodyLarge!.copyWith()),
              //                   )  : TextField(
              //                     controller: controller.textController.value,
              //                     onChanged: (value) {
              //                       controller.messageText.value = value;
              //
              //                       print(controller.messageText.value);
              //                       print("############################################################################");
              //
              //                     },
              //                     decoration: InputDecoration(
              //                       // suffixIcon: Obx(() {
              //                       //   return controller.messageText.value.isEmpty
              //                       //       ? SizedBox(
              //                       //           width: width * 0.16,
              //                       //           child: Row(
              //                       //             mainAxisAlignment:
              //                       //                 MainAxisAlignment.end,
              //                       //             children: [
              //                       //               IconButton(
              //                       //                 onPressed: () {
              //                       //                   _showAttachmentOptions(
              //                       //                       context,
              //                       //                       width,
              //                       //                       controller.chatRoomData
              //                       //                           .value.chatRoomId!);
              //                       //                 },
              //                       //                 icon: SvgPicture.asset(
              //                       //                     'assets/svg/icons/chatDetailScreen/clipIcon.svg'),
              //                       //               ),
              //                       //               SizedBox(
              //                       //                 width: width * 0.035,
              //                       //               ),
              //                       //
              //                       //               // IconButton(
              //                       //               //   onPressed: () {
              //                       //               //     if (controller.textController.value.text
              //                       //               //         .isNotEmpty) {
              //                       //               //       controller.sendMessage(controller
              //                       //               //           .textController.value.text);
              //                       //               //       controller.textController.value
              //                       //               //           .clear();
              //                       //               //       _scrollController.animateTo(
              //                       //               //         _scrollController
              //                       //               //             .position.minScrollExtent,
              //                       //               //         duration: const Duration(
              //                       //               //             milliseconds: 300),
              //                       //               //         curve: Curves.easeOut,
              //                       //               //       );
              //                       //               //     }
              //                       //               //   },
              //                       //               //   icon: SvgPicture.asset(
              //                       //               //       'assets/svg/icons/chatDetailScreen/Send.svg'),
              //                       //               // ),
              //                       //             ],
              //                       //           ),
              //                       //         )
              //                       //       : SizedBox();
              //                       // }),
              //                       fillColor: Colors.white,
              //                       hintText: 'Start typing...',
              //                       border: OutlineInputBorder(
              //                         borderRadius: BorderRadius.circular(15),
              //                         borderSide: BorderSide.none,
              //                       ),
              //                       contentPadding: const EdgeInsets.symmetric(
              //                           horizontal: 16.0, vertical: 14.0),
              //                       hintStyle: TextStyle(fontSize: width * 0.04),
              //                     ),
              //                     style: TextStyle(fontSize: width * 0.04),
              //                   ),
              //                 ),
              //               ),
              //
              //               // Obx(() => AnimatedContainer(
              //               //       duration: const Duration(milliseconds: 500),
              //               //       width:
              //               //           controller.isRecording.value ? width * 0.2 : 0,
              //               //       height:
              //               //           controller.isRecording.value ? height * 0.1 : 0,
              //               //       child: Lottie.asset(
              //               //         'assets/lottieFiles/soundAnimation1.json',
              //               //         height: height * 0.5,
              //               //       ),
              //               //     )),
              //               // Obx(() => AnimatedContainer(
              //               //       // color: Colors.green,
              //               //       duration: const Duration(milliseconds: 500),
              //               //       width:
              //               //           controller.isRecording.value ? width * 0.18 : 0,
              //               //       // Pulsing effect
              //               //       height:
              //               //           controller.isRecording.value ? height * 0.1 : 0,
              //               //
              //               //       child: Center(
              //               //         child: MyTextPoppins(
              //               //           text: controller.recordingDuration.value,
              //               //           color: Colors.black,
              //               //           fontSize: width * 0.04,
              //               //           fontWeight: FontWeight.w700,
              //               //         ),
              //               //       ),
              //               //     )),
              //
              //
              //               widget.isUserBlockedYou || widget.areYouBlockedUser ?  SizedBox(): IconButton(onPressed: (){
              //                 _showAttachmentOptions(
              //                     context,
              //                     width,
              //                     controller
              //                         .chatRoomData
              //                         .value
              //                         .chatRoomId!);
              //               }, icon: SvgPicture.asset( 'assets/svg/icons/chatDetailScreen/clipIcon.svg', width: width*0.06,),),
              //
              //               widget.isUserBlockedYou || widget.areYouBlockedUser ? SizedBox() :Padding(
              //                 padding: EdgeInsets.symmetric(
              //                     vertical: height * 0.01,
              //                     horizontal: width * 0.035),
              //                 child:GestureDetector(
              //                     onTap: () async {
              //
              //                       bool isNotifAllowed = await MySharedPreference.instance.getMessageNotification() ?? true;
              //
              //                       if (controller.textController.value.text.trim().isNotEmpty) {
              //                         // print("---------${widget.overallModel.fcm_token}");
              //                         controller.sendMessage(widget.overallModel.fcm_token??[] ,controller
              //                             .textController.value.text,isNotifAllowed);
              //
              //                         controller.messageText.value = '';
              //                         print(controller.messageText.value);
              //                         controller.textController.value.clear();
              //                         _scrollController.animateTo(
              //                           _scrollController
              //                               .position.minScrollExtent,
              //                           duration:
              //                           const Duration(milliseconds: 300),
              //                           curve: Curves.easeOut,
              //                         );
              //                       }//
              //                     },
              //                     child:  Container(
              //                       width: width * 0.1,
              //                       height: height * 0.9,
              //                       decoration: BoxDecoration(
              //                         color: theme.primaryColor,
              //                         shape: BoxShape.circle,
              //                       ),
              //                       child: Padding(
              //                         padding: EdgeInsets.all(width * 0.001),
              //                         child:
              //                         Icon(Icons.send, color: Colors.white,size: width*0.05,),
              //                         // SvgPicture.asset(
              //                         // 'assets/svg/icons/chatDetailScreen/sendicon_white.svg',
              //                         // ),
              //                       ),
              //                     ))
              //                 // Obx(() {
              //                 //   return GestureDetector(
              //                 //       onTap: () {
              //                 //         if (controller.textController.value.text
              //                 //             .isNotEmpty) {
              //                 //           controller.sendMessage(controller
              //                 //               .textController.value.text);
              //                 //
              //                 //           controller.messageText.value = '';
              //                 //           print(controller.messageText.value);
              //                 //           controller.textController.value.clear();
              //                 //           _scrollController.animateTo(
              //                 //             _scrollController
              //                 //                 .position.minScrollExtent,
              //                 //             duration:
              //                 //             const Duration(milliseconds: 300),
              //                 //             curve: Curves.easeOut,
              //                 //           );
              //                 //         }
              //                 //       },
              //                 //       child:  Container(
              //                 //         width: width * 0.1,
              //                 //         height: height * 0.9,
              //                 //         decoration: BoxDecoration(
              //                 //           color: theme.primaryColor,
              //                 //           shape: BoxShape.circle,
              //                 //         ),
              //                 //         child: Padding(
              //                 //           padding: EdgeInsets.all(width * 0.001),
              //                 //           child:
              //                 //           Icon(Icons.send, color: Colors.white,size: width*0.05,),
              //                 //           // SvgPicture.asset(
              //                 //           // 'assets/svg/icons/chatDetailScreen/sendicon_white.svg',
              //                 //           // ),
              //                 //         ),
              //                 //       ));
              //                 // }),
              //               ) ,
              //
              //               // Padding(
              //               //   padding: EdgeInsets.symmetric(
              //               //       vertical: height * 0.01, horizontal: width * 0.03),
              //               //   child: Container(
              //               //     decoration: const BoxDecoration(
              //               //       color: AppColor.appColorPurple,
              //               //       shape: BoxShape.circle,
              //               //     ),
              //               //     child: GestureDetector(
              //               //       onTapDown: (_) async {
              //               //         // Start recording when button is pressed
              //               //         // await controller.startRecording();
              //               //         print('tttttttt');
              //               //       },
              //               //       onTapUp: (_) async {
              //               //         // Stop recording and send the audio when button is released
              //               //         // await controller.stopAndSendAudio(controller.chatRoomData.value.chatRoomId!);
              //               //         print('ttttyyyyyyyyyyy');
              //               //       },
              //               //       child: Padding(
              //               //         padding:  EdgeInsets.all(15.0),
              //               //         child: SvgPicture.asset('assets/svg/icons/chatDetailScreen/Voice.svg'),
              //               //       ),
              //               //     ),
              //               //   ),
              //               // ),
              //
              //               // Padding(
              //               //   padding: EdgeInsets.symmetric(
              //               //       vertical: height * 0.01, horizontal: width * 0.03),
              //               //   child: Container(
              //               //     decoration: const BoxDecoration(
              //               //       color: AppColor.appColorPurple,
              //               //       shape: BoxShape.circle,
              //               //     ),
              //               //     child: IconButton(
              //               //       icon: SvgPicture.asset(
              //               //           'assets/svg/icons/chatDetailScreen/Voice.svg'),
              //               //       onPressed: () {
              //               //         // Handle voice input
              //               //       },
              //               //     ),
              //               //   ),
              //               // ),
              //             ],
              //           );
              //         }
              //       ),
              //     ),
              //   ),
              // ),

              Container(
                padding: EdgeInsets.all(width * 0.03),
                color: AppChatColor.chatScreenBlue.withOpacity(0.15),
                height: height * 0.095,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(width * 0.1),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                    child: Obx(() {
                      //
                      controller.isBlocked.value;
                      controller.isBlockedByOppositeUser.value;
                      log("-------------------isUserBlockedYou = ${controller.isBlockedByOppositeUser.value}");
                      log("-------------------areYouBlockedUser = ${controller.isBlocked.value}");
                      return Row(
                        children: [
                          SizedBox(
                            width: controller.isBlockedByOppositeUser.value ||
                                    controller.isBlocked.value
                                ? width * 0.8
                                : width * 0.6,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                    BorderRadius.circular(width * 0.1),
                              ),
                              child: controller.isBlockedByOppositeUser.value ||
                                      controller.isBlockedByOppositeUser.value
                                  ? Padding(
                                      padding: const EdgeInsets.all(18.0),
                                      child: Text(
                                          "${widget.overallModel.tellUsAboutYourself.fullName ?? "User"} Blocked You!",
                                          style: theme.textTheme.bodyLarge!
                                              .copyWith()),
                                    )
                                  : controller.isBlocked.value ||
                                          controller.isBlocked.value
                                      ? Padding(
                                          padding: const EdgeInsets.all(18.0),
                                          child: Text(
                                              "You have Blocked ${widget.overallModel.tellUsAboutYourself.fullName ?? "User"}!  ",
                                              style: theme.textTheme.bodyLarge!
                                                  .copyWith()),
                                        )
                                      : TextField(
                                          controller:
                                              controller.textController.value,
                                          onChanged: (value) {
                                            controller.messageText.value =
                                                value;

                                            print(controller.messageText.value);
                                            print(
                                                "############################################################################");
                                          },
                                          decoration: InputDecoration(
                                            // suffixIcon: Obx(() {
                                            //   return controller.messageText.value.isEmpty
                                            //       ? SizedBox(
                                            //           width: width * 0.16,
                                            //           child: Row(
                                            //             mainAxisAlignment:
                                            //                 MainAxisAlignment.end,
                                            //             children: [
                                            //               IconButton(
                                            //                 onPressed: () {
                                            //                   _showAttachmentOptions(
                                            //                       context,
                                            //                       width,
                                            //                       controller.chatRoomData
                                            //                           .value.chatRoomId!);
                                            //                 },
                                            //                 icon: SvgPicture.asset(
                                            //                     'assets/svg/icons/chatDetailScreen/clipIcon.svg'),
                                            //               ),
                                            //               SizedBox(
                                            //                 width: width * 0.035,
                                            //               ),
                                            //
                                            //               // IconButton(
                                            //               //   onPressed: () {
                                            //               //     if (controller.textController.value.text
                                            //               //         .isNotEmpty) {
                                            //               //       controller.sendMessage(controller
                                            //               //           .textController.value.text);
                                            //               //       controller.textController.value
                                            //               //           .clear();
                                            //               //       _scrollController.animateTo(
                                            //               //         _scrollController
                                            //               //             .position.minScrollExtent,
                                            //               //         duration: const Duration(
                                            //               //             milliseconds: 300),
                                            //               //         curve: Curves.easeOut,
                                            //               //       );
                                            //               //     }
                                            //               //   },
                                            //               //   icon: SvgPicture.asset(
                                            //               //       'assets/svg/icons/chatDetailScreen/Send.svg'),
                                            //               // ),
                                            //             ],
                                            //           ),
                                            //         )
                                            //       : SizedBox();
                                            // }),
                                            fillColor: Colors.white,
                                            hintText: 'Start typing...',
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              borderSide: BorderSide.none,
                                            ),
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                    horizontal: 16.0,
                                                    vertical: 14.0),
                                            hintStyle: TextStyle(
                                                fontSize: width * 0.04),
                                          ),
                                          style:
                                              TextStyle(fontSize: width * 0.04),
                                        ),
                            ),
                          ),

                          // Obx(() => AnimatedContainer(
                          //       duration: const Duration(milliseconds: 500),
                          //       width:
                          //           controller.isRecording.value ? width * 0.2 : 0,
                          //       height:
                          //           controller.isRecording.value ? height * 0.1 : 0,
                          //       child: Lottie.asset(
                          //         'assets/lottieFiles/soundAnimation1.json',
                          //         height: height * 0.5,
                          //       ),
                          //     )),
                          // Obx(() => AnimatedContainer(
                          //       // color: Colors.green,
                          //       duration: const Duration(milliseconds: 500),
                          //       width:
                          //           controller.isRecording.value ? width * 0.18 : 0,
                          //       // Pulsing effect
                          //       height:
                          //           controller.isRecording.value ? height * 0.1 : 0,
                          //
                          //       child: Center(
                          //         child: MyTextPoppins(
                          //           text: controller.recordingDuration.value,
                          //           color: Colors.black,
                          //           fontSize: width * 0.04,
                          //           fontWeight: FontWeight.w700,
                          //         ),
                          //       ),
                          //     )),

                          controller.isBlockedByOppositeUser.value ||
                                  controller.isBlocked.value
                              ? SizedBox()
                              : IconButton(
                                  onPressed: () async {
                                    _showAttachmentOptions(
                                        context,
                                        width,
                                        controller
                                            .chatRoomData.value.chatRoomId!);
                                  },
                                  icon: SvgPicture.asset(
                                    'assets/svg/icons/chatDetailScreen/clipIcon.svg',
                                    width: width * 0.06,
                                  ),
                                ),

                          controller.isBlockedByOppositeUser.value ||
                                  controller.isBlocked.value
                              ? SizedBox()
                              : Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: height * 0.01,
                                      horizontal: width * 0.035),
                                  child: GestureDetector(
                                      onTap: () async {
                                        bool isNotifAllowed =
                                            await NotificationPermissionManager
                                                    .instance
                                                    .isMessageNotificationEnabled(
                                                        widget.overallModel
                                                            .userData.userId) ??
                                                true;

                                        if (controller.textController.value.text
                                            .trim()
                                            .isNotEmpty) {
                                          // print("---------${widget.overallModel.fcm_token}");
                                          controller.sendMessage(
                                              widget.overallModel.fcm_token ??
                                                  [],
                                              controller
                                                  .textController.value.text,
                                              isNotifAllowed);

                                          controller.messageText.value = '';
                                          print(controller.messageText.value);
                                          controller.textController.value
                                              .clear();
                                          _scrollController.animateTo(
                                            _scrollController
                                                .position.minScrollExtent,
                                            duration: const Duration(
                                                milliseconds: 300),
                                            curve: Curves.easeOut,
                                          );
                                        } //
                                      },
                                      child: Container(
                                        width: width * 0.1,
                                        height: height * 0.9,
                                        decoration: BoxDecoration(
                                          color: theme.primaryColor,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsets.all(width * 0.001),
                                          child: Icon(
                                            Icons.send,
                                            color: Colors.white,
                                            size: width * 0.05,
                                          ),
                                          // SvgPicture.asset(
                                          // 'assets/svg/icons/chatDetailScreen/sendicon_white.svg',
                                          // ),
                                        ),
                                      ))
                                  // Obx(() {
                                  //   return GestureDetector(
                                  //       onTap: () {
                                  //         if (controller.textController.value.text
                                  //             .isNotEmpty) {
                                  //           controller.sendMessage(controller
                                  //               .textController.value.text);
                                  //
                                  //           controller.messageText.value = '';
                                  //           print(controller.messageText.value);
                                  //           controller.textController.value.clear();
                                  //           _scrollController.animateTo(
                                  //             _scrollController
                                  //                 .position.minScrollExtent,
                                  //             duration:
                                  //             const Duration(milliseconds: 300),
                                  //             curve: Curves.easeOut,
                                  //           );
                                  //         }
                                  //       },
                                  //       child:  Container(
                                  //         width: width * 0.1,
                                  //         height: height * 0.9,
                                  //         decoration: BoxDecoration(
                                  //           color: theme.primaryColor,
                                  //           shape: BoxShape.circle,
                                  //         ),
                                  //         child: Padding(
                                  //           padding: EdgeInsets.all(width * 0.001),
                                  //           child:
                                  //           Icon(Icons.send, color: Colors.white,size: width*0.05,),
                                  //           // SvgPicture.asset(
                                  //           // 'assets/svg/icons/chatDetailScreen/sendicon_white.svg',
                                  //           // ),
                                  //         ),
                                  //       ));
                                  // }),
                                  ),

                          // Padding(
                          //   padding: EdgeInsets.symmetric(
                          //       vertical: height * 0.01, horizontal: width * 0.03),
                          //   child: Container(
                          //     decoration: const BoxDecoration(
                          //       color: AppColor.appColorPurple,
                          //       shape: BoxShape.circle,
                          //     ),
                          //     child: GestureDetector(
                          //       onTapDown: (_) async {
                          //         // Start recording when button is pressed
                          //         // await controller.startRecording();
                          //         print('tttttttt');
                          //       },
                          //       onTapUp: (_) async {
                          //         // Stop recording and send the audio when button is released
                          //         // await controller.stopAndSendAudio(controller.chatRoomData.value.chatRoomId!);
                          //         print('ttttyyyyyyyyyyy');
                          //       },
                          //       child: Padding(
                          //         padding:  EdgeInsets.all(15.0),
                          //         child: SvgPicture.asset('assets/svg/icons/chatDetailScreen/Voice.svg'),
                          //       ),
                          //     ),
                          //   ),
                          // ),

                          // Padding(
                          //   padding: EdgeInsets.symmetric(
                          //       vertical: height * 0.01, horizontal: width * 0.03),
                          //   child: Container(
                          //     decoration: const BoxDecoration(
                          //       color: AppColor.appColorPurple,
                          //       shape: BoxShape.circle,
                          //     ),
                          //     child: IconButton(
                          //       icon: SvgPicture.asset(
                          //           'assets/svg/icons/chatDetailScreen/Voice.svg'),
                          //       onPressed: () {
                          //         // Handle voice input
                          //       },
                          //     ),
                          //   ),
                          // ),
                        ],
                      );
                    }),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAttachmentOptions(
      BuildContext context, double width, String chatRoomId) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildAttachmentOption(context, Icons.camera_alt, 'Camera',
                  AppChatColor.chatScreenBlue, chatRoomId),
              // _buildAttachmentOption(context, Icons.insert_drive_file, 'Document', Colors.red, chatRoomId),
              _buildAttachmentOption(
                  context, Icons.photo, 'Gallery', Colors.blue, chatRoomId),
              // _buildAttachmentOption(context, Icons.audiotrack, 'Audio', Colors.orange, chatRoomId),
            ],
          ),
        );
      },
    );
  }

  Future<void> _handleImageSelectionFromCamera(String chatRoomId) async {
    final XFile? image =
        await _imagePicker.pickImage(source: ImageSource.camera);
    if (image != null) {
      File file = File(image.path);
      // _buildImagePreview(file,Get.context!);

      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => FullScreenImageViewLocalImage(
                  file: file, chatRoomId: chatRoomId, overallModel: widget.overallModel, myName: widget.myName,)));
      // await _uploadImageFile(chatRoomId, file);
      // Get.to(() => FullScreenImageViewLocalImage(
      //       file: file,
      //       chatRoomId: chatRoomId,
      //     ));
    }
  }

  Future<void> _handleImageSelectionFromGallery(String chatRoomId) async {
    final XFile? image =
        await _imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      File file = File(image.path);
      // await _uploadImageFile(chatRoomId, file);
      // _buildImagePreview(file,Get.context!);
      // Get.to(() => FullScreenImageViewLocalImage(
      //       file: file,
      //       chatRoomId: chatRoomId,
      //     ));

      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => FullScreenImageViewLocalImage(
                  file: file, chatRoomId: chatRoomId,overallModel: widget.overallModel, myName: widget.myName,)));
    }
  }

  Widget _buildAttachmentOption(BuildContext context, IconData icon,
      String label, Color color, String chatRoomId) {
    return GestureDetector(
      onTap: () {
        print('7777777777');
        if (label == 'Camera') {
          _handleImageSelectionFromCamera(chatRoomId);
          // _handleAudioMessage(chatRoomId);
        } else {
          _handleImageSelectionFromGallery(chatRoomId);
          // _handleFileSelection(chatRoomId);
        }
        Navigator.pop(context);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: color,
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  bool _isImageFile(String url) {
    // First, remove any query parameters by splitting the URL at the first "?"
    final uri = Uri.parse(url); // Parse the URL
    final path = uri.path; // Get the path, which contains the file name

    print(path);
    return path.endsWith('.png') ||
        path.endsWith('.jpg') ||
        path.endsWith('.jpeg') ||
        path.endsWith('.gif');
  }

  Future<void> _openFile(String url) async {
    try {
      // Get the local directory to store the file
      final dir = await getApplicationDocumentsDirectory();

      // Extract the file name from the URL (strip query parameters if any)
      final fileName = url.split('/').last.split('?').first;
      final file = File('${dir.path}/$fileName');

      // Check if the file already exists locally
      if (file.existsSync()) {
        print('File exists locally, opening it...');
        await OpenFilex.open(file.path); // Open the local file
      } else {
        // If the file doesn't exist, download it
        print('Downloading file...');
        final response = await HttpClient().getUrl(Uri.parse(url));
        final downloadData = await response.close();
        final bytes = await consolidateHttpClientResponseBytes(downloadData);
        await file.writeAsBytes(bytes); // Save the file locally

        print('File downloaded, opening it...');
        await OpenFilex.open(file.path); // Open the downloaded file
      }
    } catch (e) {
      print('Error opening file: $e');
    }
  }
}

class FullScreenImageViewLocalImage
    extends GetView<ChateDetailScreenController> {
  final File file;
  String chatRoomId;
  var myName;
  OverallModel overallModel;

  FullScreenImageViewLocalImage({required this.file, required this.chatRoomId,var this.myName,
    required this.overallModel,});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: AppBar(
          title: MyTextPoppins(
            text: 'Image Preview',
            fontSize: width * 0.05,
            color: Colors.black,
          ),
          centerTitle: true,
          leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(Icons.close)),
        ),
        body: Container(
          // color: Colors.red,
          margin: EdgeInsets.symmetric(
              vertical: height * 0.02, horizontal: width * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(width * 0.05),
                child: Image.file(
                  file,
                  height: height * 0.7,
                  width: width,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.error);
                  },
                ),
              ),
              Obx(() {
                if (controller.isUploading.value) {
                  return const CircularProgressIndicator();
                } else {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: height * 0.02, horizontal: width * 0.02),
                    child: CustomButton(
                      onPressed: () async {
                        print(
                            "@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
                        controller.uploadImageFile(chatRoomId, file, context);
                        bool isNotifAllowed = await NotificationPermissionManager.instance.isMessageNotificationEnabled(overallModel.userData.userId) ?? true;
                        print("--------------------------------#notification for doc is $isNotifAllowed");
                        if(isNotifAllowed ){
                          var tokens = overallModel.fcm_token ?? [];
                          for(String  e in tokens) {
                            {
                              NotificationService().sendPushNotification(e, myName,"Send You an attachment 📷");
                            }
                          }
                        }
                      },
                      text: "Send",
                      horizontalPadding: height * 0.08,
                    ),
                  );
                }
              }),
            ],
          ),
        ));
  }
}
