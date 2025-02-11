import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../chateDetailScreen/views/widget/block_report_chat.dart';
import '../../../chateDetailScreen/views/widget/report_user_dropdown.dart';
import 'block_report_bottom_sheet.dart';

class ProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => Size.fromHeight(50);
  final String userId;
  // Constructor to initialize userId
  ProfileAppBar({required this.userId});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.white,
      elevation: 0,
      title: Padding(
        padding: const EdgeInsets.only(left: 20, right: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: (){
                Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back_ios, color: Colors.black)),
            PopupMenuButton(

              // onSelected: (value) {
              //   if (value == 'block') {
              //     showModalBottomSheet(
              //       context: context,
              //       shape: const RoundedRectangleBorder(
              //         borderRadius: BorderRadius.only(
              //           topLeft: Radius.circular(20),
              //           topRight: Radius.circular(20),
              //         ),
              //       ),
              //       builder: (context) => BlockReportBottomSheet(false, userId:userId),
              //     );
              //   }
              // },
              // itemBuilder: (BuildContext context) => <PopupMenuEntry>[
              //   const PopupMenuItem(
              //     value: 'block',
              //     child: Text('Block / Report User'),
              //   ),
              // ],
              //

              onSelected: (value) async {
                if (value == 'Block') {
                  showModalBottomSheet(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    builder: (context) => BlockReportChat(false.obs,false, userId: userId),
                  );
                } else{
                  showModalBottomSheet(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    builder: (context) => ReportUserDropdown(true.obs, false, userId: userId),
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

              icon: const Icon(Icons.more_vert),
            ),
          ],
        ),
      ),
    );
  }
}
