// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
//
// import '../../../../core/constant/app_svg.dart';
// import '../../../../core/routes/route_constant.dart';
// import '../../../../theme/theme_helper.dart';
// import '../../controller/list_your_flat_controller.dart';
//
// class BottomNavigationBarSection extends StatelessWidget {
//   final ListYourFlatController controller;
//
//   BottomNavigationBarSection({required this.controller});
//
//   @override
//   Widget build(BuildContext context) {
//     final double width = MediaQuery.of(context).size.width;
//     final double height = MediaQuery.of(context).size.height;
//
//     return Obx(() {
//       return InkWell(
//         onTap: controller.isReadyToSubmit.value
//             ? () async {
//           try {
//             await controller.saveFlatData(context);
//             Get.toNamed(RouteConstants.room_preference_screen);
//           } catch (e) {
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
//           }
//         }
//             : null,
//         child: Container(
//           height: height * 0.1,
//           color: controller.isReadyToSubmit.value ? theme.primaryColor : Colors.grey,
//           child: Center(
//             child: CircleAvatar(
//               backgroundColor: controller.isReadyToSubmit.value ? theme.primaryColor : Colors.grey,
//               child: Icon(
//                 Icons.arrow_forward_ios,
//                 color: controller.isReadyToSubmit.value ? Colors.white : Colors.black,
//               ),
//             ),
//           ),
//         ),
//       );
//     });
//   }
// }
