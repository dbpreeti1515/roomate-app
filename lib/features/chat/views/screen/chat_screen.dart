// import 'dart:developer';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';
// import 'package:roomate/core/common/controller/current_user_controller.dart';
// import 'package:roomate/core/constant/app_colors.dart';
// import 'package:roomate/features/chat/views/widgets/chat.dart';
// import '../../../../core/components/appbar/inner_app_bar.dart';
// import '../../../../core/components/text/my_textfont.dart';
// import '../../../../theme/theme_helper.dart';
// import '../../controllers/chat_controller.dart';
// import '../widgets/chat_list.dart';
// import '../widgets/new_connection.dart';
//
// class ChatScreen extends StatefulWidget {
//   const ChatScreen({super.key});
//
//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends State<ChatScreen> {
//   late ChatController controller;
//
//   @override
//   void initState() {
//     if( Get.isRegistered<ChatController>()){
//       Get.delete<ChatController>();
//     }
//
//     controller = Get.put(ChatController(context));
//     controller.initialisation();
//     // controller.onInit();
//     log('----------Chat screen initialization ');
//   }
//
//   RefreshController _refreshController =
//   RefreshController(initialRefresh: false);
//
//   void _onRefresh() async {
//
//     await controller.initialisation();
//
//     await Future.delayed(Duration(milliseconds: 1000));
//     // if failed,use refreshFailed()
//     _refreshController.refreshCompleted();
//   }
//
//   void _onLoading() async{
//     // monitor network fetch
//     await Future.delayed(Duration(milliseconds: 1000));
//     // if failed,use loadFailed(),if no data return,use LoadNodata()
//
//     if(mounted)
//       setState(() {
//
//       });
//     _refreshController.loadComplete();
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//
//     log('----------Chat screen running again');
//
//     final currentUserController = Get.put(CurrentUserController());
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Container(
//           margin: EdgeInsets.only(top: 30),
//           child: Center(
//             child: RichText(
//               text: TextSpan(
//                 children: [
//                   const TextSpan(
//                     text: 'Chat ',
//                     style: TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black, // Default text color
//                     ),
//                   ),
//                   TextSpan(
//                     text: 'Screen',
//                     style: TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: theme.primaryColor, // Highlighted color
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         )
//         ,
//         centerTitle: true,
//         elevation: 0,
//         backgroundColor: Colors.white,
//       ),
//       body : Obx(
//             () => controller.isInitilized.value && currentUserController.currentUserData.value!=null ?
//         Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//               child: Text(
//                 'Chat with the Users that you match with',
//                 textAlign: TextAlign.center,
//                 style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
//               ),
//             ),
//             SizedBox(
//               height: height * 0.01,
//             ),
//             controller.newConnectionList.value.isNotEmpty
//                 ? NewConnectionsSection()
//                 : Container(),
//
//             SizedBox(height: height * 0.02),
//             controller.newConnectionList.value.isNotEmpty
//                 ? Divider()
//                 : Container(),
//
//             controller.chatRoomDisplayList.value.isNotEmpty
//                 ? Expanded(child: ChatList())
//                 : Expanded(//
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   SvgPicture.asset(
//                     'assets/svg/icons/empty-box.svg',
//                     width: width * 0.3,
//                   ),
//                   MySubHeadingText(
//                     text: 'No Chat Found',
//                     fontSize: width * 0.036,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.black,
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ) : Center(child: CircularProgressIndicator()),
//       ),
//     );
//   }
//
// }
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/constant/app_colors.dart';
import 'package:roomate/features/chat/views/widgets/chat.dart';
import '../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../core/components/text/my_textfont.dart';
import '../../../../theme/theme_helper.dart';
import '../../controllers/chat_controller.dart';
import '../widgets/chat_list.dart';
import '../widgets/new_connection.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late ChatController controller;

  @override
  void initState() {
    if( Get.isRegistered<ChatController>()){
      Get.delete<ChatController>();
    }

    controller = Get.put(ChatController(context));
    controller.initialisation();
    // controller.onInit();
    super.initState();
    log('----------Chat screen initialization ');
  }

  RefreshController _refreshController =
  RefreshController(initialRefresh: false);

  void _onRefresh() async {

    await controller.initialisation();

    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use refreshFailed()
    _refreshController.refreshCompleted();
  }

  void _onLoading() async{
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()

    if(mounted)
      setState(() {

      });
    _refreshController.loadComplete();
  }


  @override
  Widget build(BuildContext context) {

    log('----------Chat screen running again');

    final currentUserController = Get.put(CurrentUserController());
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Container(
          margin: EdgeInsets.only(top: 30),
          child: Center(
            child: RichText(
              text: TextSpan(
                children: [
                  const TextSpan(
                    text: 'Chat ',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black, // Default text color
                    ),
                  ),
                  TextSpan(
                    text: 'Screen',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: theme.primaryColor, // Highlighted color
                    ),
                  ),
                ],
              ),
            ),
          ),
        )
        ,
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body : Obx(
            () => controller.isInitilized.value && currentUserController.currentUserData.value!=null ?
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'Chat with the Users that you match with',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
              ),
            ),
            SizedBox(
              height: height * 0.01,
            ),
            controller.newConnectionList.value.isNotEmpty
                ? NewConnectionsSection()
                : Container(),

            SizedBox(height: height * 0.02),
            controller.newConnectionList.value.isNotEmpty
                ? Divider()
                : Container(),

            controller.chatRoomDisplayList.value.isNotEmpty
                ? Expanded(child: SmartRefresher(
                enablePullDown: true,
                enablePullUp: false,
                // header: WaterDropHeader(),
                controller: _refreshController,
                onRefresh: _onRefresh,
                onLoading: _onLoading,
                child: ChatList()))
                : Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/svg/icons/empty-box.svg',
                    width: width * 0.3,
                  ),
                  MySubHeadingText(
                    text: 'No Chat Found',
                    fontSize: width * 0.036,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
          ],
        ) : Center(child: CircularProgressIndicator()),
      ),
    );
  }

}