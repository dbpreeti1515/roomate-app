
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../../core/components/text/my_textfont.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_text.dart';
import '../../../../core/utils/size_utils.dart';
import '../../controllers/chat_controller.dart';
import '../widgets/chat_list.dart';
import '../widgets/new_connection.dart';

class ChatScreen extends GetView<ChatController> {
  ChatScreen({super.key});

  @override
  final controller = Get.put(ChatController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        shadowColor: Colors.black,
        elevation: 1.5,
        centerTitle: true,
        toolbarHeight: height * 0.1,
        title: const Text('Chats'),
        titleTextStyle: GoogleFonts.libreBaskerville(
          color: AppChatColor.appColorPink,
          fontSize: mediaQueryData.size.width * 0.071,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.white,
      ),
      body: Obx(
        () => Column(
          children: [
            controller.newConnectionList.value.isNotEmpty
                ? NewConnectionsSection()
                : Container(),
            SizedBox(height: height * 0.02),
            controller.newConnectionList.value.isNotEmpty
                ? Divider()
                : Container(),

            controller.chatRoomDisplayList.value.isNotEmpty
                ? Expanded(child: ChatList())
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
        ),
      ),
    );
  }
}
