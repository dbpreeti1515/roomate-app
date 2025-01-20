import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/routes/route_constant.dart';

import '../../../../core/components/text/my_textfont.dart';
import '../../../../repository/chatRepo.dart';
import '../../controllers/chat_controller.dart';
import 'customeImageView.dart';

class ChatList extends GetView<ChatController> {
  ChatList({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    // print(controller.chatRoomDisplayList.value[0].lastMessageTime);
    return Obx(() => ListView.builder(
      itemCount: controller.chatRoomDisplayList.length,
      itemBuilder: (context, index) {
        // final chat = controller.chatsRoom[index];
        // final lastMessage = chat.lastMessage!.message;
        final bool hasUnreadMessages = controller.chatRoomDisplayList.value[index].unreadCount > 0;

        return InkWell(
          onTap: () {

            // Get.toNamed(
            //   RouteConstants.CHATE_DETAIL_SCREEN,
            //   arguments: {
            //     'Value':
            //     controller.chatRoomDisplayList.value[index].chatRoom,
            //     'UserName':
            //     controller.chatRoomDisplayList.value[index].userName,
            //   },
            // );

            context.pushNamed(
                RouteConstants.chate_detail_screen_view,
                extra: {
                  'Value':
                  controller.chatRoomDisplayList.value[index].chatRoom,
                  'UserName':
                  controller.chatRoomDisplayList.value[index].userName,
                  'overallModel':
                  controller.chatRoomDisplayList.value[index].overallModel,
                },
            );

            ChatRepository().markMessagesAsSeen(controller
                .chatRoomDisplayList.value[index].chatRoom.chatRoomId!);
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ListTile(
                leading: CustomeImageview(
                    imageUrl: controller
                        .chatRoomDisplayList.value[index].userProfileUrl),
                title: Padding(
                  padding: EdgeInsets.symmetric(vertical: height * 0.01),
                  child: Text(
                      controller.chatRoomDisplayList.value[index].userName,
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                subtitle: MySubHeadingText(
                  text: controller
                      .chatRoomDisplayList.value[index].lastMessage,
                  fontWeight:
                  hasUnreadMessages ? FontWeight.w600 : FontWeight.w500,
                  color: Colors.black,
                  fontSize: width * 0.035,
                  textAlign: TextAlign.start,
                ),
                // Text(controller
                //     .chatRoomDisplayList.value[index].lastMessage),
                trailing: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MySubHeadingText(
                      text: controller.chatRoomDisplayList.value[index]
                          .lastMessageTime.isNotEmpty
                          ? controller.formatMessageDateTime(controller
                          .chatRoomDisplayList
                          .value[index]
                          .lastMessageTime)
                          : '',
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                      fontSize: width * 0.028,
                    ),
                    if (controller
                        .chatRoomDisplayList.value[index].unreadCount >
                        0)
                      Container(
                        margin: EdgeInsets.only(top: height * 0.005),
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.04,
                            vertical: height * 0.0035),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.pink,
                        ),
                        child: Text(
                          controller
                              .chatRoomDisplayList.value[index].unreadCount
                              .toString(),
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.05, vertical: height * 0.01),
                child: Divider(),
              ),
            ],
          ),
        );
      },
    ));
  }
}



// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:roomate/core/routes/route_constant.dart';
//
// import '../../../../core/components/text/my_textfont.dart';
// import '../../../../repository/chatRepo.dart';
// import '../../controllers/chat_controller.dart';
// import 'customeImageView.dart';
//
// class ChatList extends GetView<ChatController> {
//   ChatList({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     // print(controller.chatRoomDisplayList.value[0].lastMessageTime);
//     return Obx(() => ListView.builder(
//           itemCount: controller.chatRoomDisplayList.length,
//           itemBuilder: (context, index) {
//             // final chat = controller.chatsRoom[index];
//             // final lastMessage = chat.lastMessage!.message;
//             final bool hasUnreadMessages = controller.chatRoomDisplayList.value[index].unreadCount > 0;
//
//             return InkWell(
//               onTap: () {
//                 Get.toNamed(
//                   RouteConstants.CHATE_DETAIL_SCREEN,
//                   arguments: {
//                     'Value':
//                         controller.chatRoomDisplayList.value[index].chatRoom,
//                     'UserName':
//                         controller.chatRoomDisplayList.value[index].userName,
//                   },
//                 );
//                 ChatRepository().markMessagesAsSeen(controller
//                     .chatRoomDisplayList.value[index].chatRoom.chatRoomId!);
//               },
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   ListTile(
//                     leading: CustomeImageview(
//                         imageUrl: controller
//                             .chatRoomDisplayList.value[index].userProfileUrl),
//                     title: Padding(
//                       padding: EdgeInsets.symmetric(vertical: height * 0.01),
//                       child: Text(
//                           controller.chatRoomDisplayList.value[index].userName,
//                           style: TextStyle(fontWeight: FontWeight.bold)),
//                     ),
//                     subtitle: MySubHeadingText(
//                       text: controller
//                           .chatRoomDisplayList.value[index].lastMessage,
//                       fontWeight:
//                           hasUnreadMessages ? FontWeight.w600 : FontWeight.w500,
//                       color: Colors.black,
//                       fontSize: width * 0.035,
//                       textAlign: TextAlign.start,
//                     ),
//                     // Text(controller
//                     //     .chatRoomDisplayList.value[index].lastMessage),
//                     trailing: Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         MySubHeadingText(
//                           text: controller.chatRoomDisplayList.value[index]
//                                   .lastMessageTime.isNotEmpty
//                               ? controller.formatMessageDateTime(controller
//                                   .chatRoomDisplayList
//                                   .value[index]
//                                   .lastMessageTime)
//                               : '',
//                           color: Colors.black54,
//                           fontWeight: FontWeight.w600,
//                           fontSize: width * 0.028,
//                         ),
//                         if (controller
//                                 .chatRoomDisplayList.value[index].unreadCount >
//                             0)
//                           Container(
//                             margin: EdgeInsets.only(top: height * 0.005),
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: width * 0.04,
//                                 vertical: height * 0.0035),
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: Colors.pink,
//                             ),
//                             child: Text(
//                               controller
//                                   .chatRoomDisplayList.value[index].unreadCount
//                                   .toString(),
//                               style: TextStyle(
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.w500),
//                             ),
//                           ),
//                       ],
//                     ),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.symmetric(
//                         horizontal: width * 0.05, vertical: height * 0.01),
//                     child: Divider(),
//                   ),
//                 ],
//               ),
//             );
//           },
//         ));
//   }
// }
//
