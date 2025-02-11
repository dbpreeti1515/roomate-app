import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/constant/app_colors.dart';
import '../../../../commonModals/user_model/userModel.dart';
import '../../../../core/components/text/my_textfont.dart';
import '../../../../data/models/overrall_model.dart';
import '../../../../theme/theme_helper.dart';
import '../../controllers/chat_controller.dart';
import 'customeImageView.dart';

class NewConnectionsSection extends GetView<ChatController> {
  const NewConnectionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    // CurrentUserController currentUserController = Get.put(CurrentUserController());

    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      padding: EdgeInsets.only(
        left: width * 0.04,
        right: width * 0.025,
        top: height * 0.025,
      ),
      height: height * 0.175,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'New Connections',
                style: theme.textTheme.headlineSmall,
              ),
              // InkWell(
              //   onTap: () {
              //     // Get.toNamed(Routes.NEWCONNECTION_SCREEN,arguments: controller.newConnectionList);
              //   },
              //   child: Padding(
              //     padding: EdgeInsets.only(right: height * 0.011),
              //     child: Text(
              //       'See All',
              //       style: theme.textTheme.titleMedium!.copyWith(
              //           color: AppChatColor.appColorDartPink,
              //           fontWeight: FontWeight.bold),
              //     ),
              //   ),
              // ),
            ],
          ),
          SizedBox(height: height * 0.02),
          Expanded(
            child: Obx(
                  () {
                if(controller.isLoading.value){
                  return Center(child: CircularProgressIndicator());
                }

                if (controller.newConnectionList.isEmpty) {
                  return Center(
                    child: Text(
                      'No new connections',
                      style: theme.textTheme.bodyLarge,
                    ),
                  );
                }
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.newConnectionList.length,
                  itemBuilder: (context, index) {
                    OverallModel user = controller.newConnectionList[index];
                    return InkWell(
                      onTap: () {
                        controller.createChatRoom(user.userData.userId,
                            user.tellUsAboutYourself.fullName);
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                CustomeImageview(
                                  imageUrl: user.profilePic ?? user.tellUsAboutYourself.personalImages.first,
                                ),
                                // CircleAvatar(
                                //   radius: width * 0.07,
                                //   backgroundColor: Colors.grey[200],
                                //   child: CachedNetworkImage(
                                //     imageUrl: user.profilePhotoUrls.isNotEmpty
                                //         ? user.profilePhotoUrls.first
                                //         : 'https://via.placeholder.com/150',
                                //     placeholder: (context, url) =>
                                //         Shimmer.fromColors(
                                //       baseColor: Colors.grey[300]!,
                                //       highlightColor: Colors.grey[100]!,
                                //       child: CircleAvatar(
                                //         radius: width * 0.07,
                                //         backgroundColor: Colors.grey[200],
                                //       ),
                                //     ),
                                //     errorWidget: (context, url, error) =>
                                //         const Icon(Icons.error),
                                //     imageBuilder: (context, imageProvider) =>
                                //         CircleAvatar(
                                //       radius: width * 0.07,
                                //       backgroundImage: imageProvider,
                                //     ),
                                //   ),
                                // ),
                                // Positioned(
                                //   bottom: 5,
                                //   right: 5,
                                //   child: Container(
                                //     height: height * 0.015,
                                //     width: width * 0.03,
                                //     decoration:  BoxDecoration(
                                //       color: theme.primaryColor,
                                //       shape: BoxShape.circle,
                                //       boxShadow: [
                                //         BoxShadow(
                                //           color: Colors.white,
                                //           blurRadius: 0.5,
                                //           spreadRadius: 1.5,
                                //         ),
                                //       ],
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                            SizedBox(height: height * 0.005),
                            MySubHeadingText(
                              text: user.tellUsAboutYourself.fullName,
                              color: Colors.black,
                              fontSize: width * 0.035,
                              fontWeight: FontWeight.w500,
                            ),
                            // Text(
                            //   user.name,
                            //   style: theme.textTheme.bodyMedium,
                            //   overflow: TextOverflow.ellipsis,
                            // ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:roomate/core/common/controller/current_user_controller.dart';
// import 'package:roomate/core/constant/app_colors.dart';
// import '../../../../commonModals/user_model/userModel.dart';
// import '../../../../core/components/text/my_textfont.dart';
// import '../../../../theme/theme_helper.dart';
// import '../../controllers/chat_controller.dart';
// import 'customeImageView.dart';
//
// class NewConnectionsSection extends GetView<ChatController> {
//   const NewConnectionsSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     CurrentUserController currentUserController = Get.put(CurrentUserController());
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return Container(
//       padding: EdgeInsets.only(
//         left: width * 0.04,
//         right: width * 0.025,
//         top: height * 0.025,
//       ),
//       height: height * 0.175,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'New Connections',
//                 style: theme.textTheme.headlineSmall,
//               ),
//               InkWell(
//                 onTap: () {
//                   // Get.toNamed(Routes.NEWCONNECTION_SCREEN,arguments: controller.newConnectionList);
//                 },
//                 child: Padding(
//                   padding: EdgeInsets.only(right: height * 0.011),
//                   child: Text(
//                     'See All',
//                     style: theme.textTheme.titleMedium!.copyWith(
//                         color: AppChatColor.appColorDartPink,
//                         fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: height * 0.02),
//           Expanded(
//             child: Obx(
//               () => ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 itemCount: controller.newConnectionList.length,
//                 itemBuilder: (context, index) {
//                   UserModel user = controller.newConnectionList[index];
//                   return InkWell(
//                     onTap: () {
//                       controller.createChatRoom(user.uid, user.name);
//                     },
//                     child: Padding(
//                       padding: EdgeInsets.symmetric(horizontal: width * 0.02),
//                       child: Column(
//                         children: [
//                           Stack(
//                             children: [
//                               CustomeImageview(imageUrl: user.profilePhotoUrls.first,),
//                               // CircleAvatar(
//                               //   radius: width * 0.07,
//                               //   backgroundColor: Colors.grey[200],
//                               //   child: CachedNetworkImage(
//                               //     imageUrl: user.profilePhotoUrls.isNotEmpty
//                               //         ? user.profilePhotoUrls.first
//                               //         : 'https://via.placeholder.com/150',
//                               //     placeholder: (context, url) =>
//                               //         Shimmer.fromColors(
//                               //       baseColor: Colors.grey[300]!,
//                               //       highlightColor: Colors.grey[100]!,
//                               //       child: CircleAvatar(
//                               //         radius: width * 0.07,
//                               //         backgroundColor: Colors.grey[200],
//                               //       ),
//                               //     ),
//                               //     errorWidget: (context, url, error) =>
//                               //         const Icon(Icons.error),
//                               //     imageBuilder: (context, imageProvider) =>
//                               //         CircleAvatar(
//                               //       radius: width * 0.07,
//                               //       backgroundImage: imageProvider,
//                               //     ),
//                               //   ),
//                               // ),
//                               Positioned(
//                                 bottom: 5,
//                                 right: 5,
//                                 child: Container(
//                                   height: height * 0.015,
//                                   width: width * 0.03,
//                                   decoration: const BoxDecoration(
//                                     color: AppChatColor.appColorPink,
//                                     shape: BoxShape.circle,
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: Colors.white,
//                                         blurRadius: 0.5,
//                                         spreadRadius: 1.5,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           SizedBox(height: height * 0.005),
//                           MySubHeadingText(
//                             text: user.name,
//                             color: Colors.black,
//                             fontSize: width * 0.035,
//                             fontWeight: FontWeight.w500,
//                           ),
//                           // Text(
//                           //   user.name,
//                           //   style: theme.textTheme.bodyMedium,
//                           //   overflow: TextOverflow.ellipsis,
//                           // ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
