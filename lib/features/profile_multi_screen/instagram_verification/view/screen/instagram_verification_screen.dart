import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import '../../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../../core/constant/app_text.dart';
import '../../../../../theme/theme_helper.dart';
import '../../../../tell_us_about_yourself/view/widget/text_form_field.dart';
import '../../controller/instagram_verification_controller.dart';

class InstagramVerificationScreen extends StatefulWidget {
  @override
  State<InstagramVerificationScreen> createState() =>
      _InstagramVerificationScreenState();
}

class _InstagramVerificationScreenState
    extends State<InstagramVerificationScreen> {
  late InstagramVerificationController controller;
  late CurrentUserController currentUserController;

  // @override
  // Future<void> initState() async {
  //   Get.delete<InstagramVerificationController>();
  //   controller = Get.put(InstagramVerificationController());
  //   currentUserController = Get.put(CurrentUserController());//
  //
  //   await currentUserController.fetchUserDataUid(context);
  //   var instagramUser =
  //       currentUserController.currentUserData.value?.instagramUser;
  //
  //   if (instagramUser == null) {
  //     controller.statusText.value = AppText.verify_your_account;
  //   } else if (instagramUser.status == AppText.verified) {
  //     controller.statusText.value = AppText.verified;
  //     controller.userNameController.text = instagramUser.username ?? '';
  //   } else if (instagramUser.status == AppText.pending) {
  //     controller.statusText.value = AppText.pending;
  //     controller.userNameController.text = instagramUser.username ?? '';
  //   } else {
  //     controller.statusText.value = AppText.unverified;
  //     controller.userNameController.text = instagramUser.username ?? '';
  //   }
  //   Future.delayed(Duration(seconds: 2), () {
  //     controller.isInitilized.value = true;
  //   });
  //   super.initState();
  // }
  @override
  void initState() {
    super.initState(); // Always call super first in initState()

    Get.delete<InstagramVerificationController>();
    controller = Get.put(InstagramVerificationController());
    currentUserController = Get.put(CurrentUserController());

    _initializeData(); // Call the async method separately
  }

  Future<void> _initializeData() async {
    await currentUserController.fetchUserDataUid(context);
    var instagramUser = currentUserController.currentUserData.value?.instagramUser;

    if (instagramUser == null) {
      controller.statusText.value = AppText.verify_your_account;
    } else if (instagramUser.status == AppText.verified) {
      controller.statusText.value = AppText.verified;
      controller.userNameController.text = instagramUser.username ?? '';
    } else if (instagramUser.status == AppText.pending) {
      controller.statusText.value = AppText.pending;
      controller.userNameController.text = instagramUser.username ?? '';
    } else {
      controller.statusText.value = AppText.unverified;
      controller.userNameController.text = instagramUser.username ?? '';
    }

    Future.delayed(Duration(seconds: 2), () {
      controller.isInitilized.value = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.088),
        child: Column(
          children: [
            InnerAppBar(
              arrowColor: Colors.black,
              title: "Instagram Verification",
              isBack: true,
              centerTitle: true,
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: Obx(
         () {
          return !controller.isInitilized.value ? Center(child: CircularProgressIndicator(color: Colors.black,)) :  Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    SizedBox(height: 16),
                    TextFormFieldWithContainer.buildTextField(
                      label: controller.statusText.value == AppText.verify_your_account ? "Enter Your Instagram User Name: " : 'User Name  : ',
                      hintText: "eg., abc_123",
                      context: context,
                      textFormEnabled: controller.statusText.value == AppText.verify_your_account ? true : false,
                      style: theme.textTheme.bodyLarge,
                      controller: controller.userNameController,
                      onChanged: controller.updateuserName,
                      onEditingComplete: () {
                        controller.validateuserName();
                      },
                      validator: (value) {
                        // Validate full name field
                        if (controller.userNameController.text.trim().isEmpty) {
                          return '';
                        } else if (controller.userNameController.text
                                .trim()
                                .length <
                            3) {
                          return controller.statusText.value == AppText.verify_your_account ? 'Full name must be at least 3 characters long' : '';
                        }
                        return null;
                      },

                    ),
                    Obx(() {
                      return controller.userNameError.value.isNotEmpty
                          ? Align(
                              alignment: Alignment.topLeft,
                              child: Text(controller.userNameError.value,
                                  textAlign: TextAlign.start,
                                  style: const TextStyle(color: Colors.red)),
                            )
                          : const SizedBox.shrink();
                    }),
                  ],
                ),

                SizedBox(height: 20),

                // Container(
                //       width: double.infinity,
                //       height: 50,
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(8),
                //         gradient: instaLinearGradient(),
                //       ),
                //       child: Padding(
                //         padding: const EdgeInsets.all(2.0), // Adjust padding to control border thickness
                //         child: Container(
                //           decoration: BoxDecoration(
                //             color: Colors.white,
                //             borderRadius: BorderRadius.circular(8),
                //           ),
                //           child: Center(
                //             child: ShaderMask(
                //               shaderCallback: (Rect bounds) {
                //                 return instaLinearGradient().createShader(bounds);
                //               },
                //               child: Text(
                //                 'Skip for now',
                //                 style: TextStyle(
                //                   fontSize: 16,
                //                   fontWeight: FontWeight.bold,
                //                   color: Colors.white,
                //                 ),
                //               ),
                //             ),
                //           ),
                //         ),
                //       ),),

                Obx(() {
                  return GestureDetector(
                    onTap: controller.isValid.value &&
                            controller.statusText.value == AppText.verify_your_account
                        ? () {
                            controller.submitUsername(context);
                          }
                        : () {
                            print("----------------------invalid");
                          },
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient:
                            controller.statusText.value == AppText.verify_your_account
                                ? instaLinearGradient()
                                : controller.statusText.value == AppText.verified
                                    ? LinearGradient(
                                        colors: [Colors.green, Colors.green])
                                    : controller.statusText.value == AppText.pending
                                        ? LinearGradient(
                                            colors: [Colors.yellow, Colors.yellow])
                                        : LinearGradient(
                                            colors: [Colors.red, Colors.red]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: controller.isLoading.value
                            ? CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : Text(
                                controller.statusText.value,
                                style: TextStyle(
                                  color:controller.statusText.value == AppText.pending ? Colors.black : Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          );
        }
      ),
    );
  }

  LinearGradient instaLinearGradient() {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Colors.purple,
        Colors.pink,
        Colors.orange,
      ],
    );
  }
}

// class InstagramVerificationScreen extends StatelessWidget {
//   final InstagramController controller = Get.put(InstagramController());
//
//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(screenHeight * 0.08),
//         child: AppBar(
//           title: const Text(
//             'Instagram Verification',
//             style: TextStyle(color: Colors.black),
//           ),
//           centerTitle: true,
//           backgroundColor: Colors.white,
//           leading: IconButton(
//             icon: Icon(Icons.arrow_back_ios, color: Colors.black),
//             onPressed: () => Navigator.pop(context),
//           ),
//           elevation: 0,
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             const Text(
//               'Connect your Instagram to verify your profile.',
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.black54,
//               ),
//             ),
//             SizedBox(height: screenHeight * 0.12),
//             SvgPicture.asset(
//               AppSvg.instagram, // Use your Instagram icon here
//               width: 120,
//               height: 120,
//             ),
//             SizedBox(height: screenHeight * 0.12),
//             // Connect/Verified button with gradient and reactive state
//             Obx(() {
//               return GestureDetector(
//                 onTap: () {
//                   if (controller.isVerified.value) {
//                     controller.disconnectInstagram();
//                   } else {
//                     controller.connectInstagram(context); // Pass context here
//                   }
//                 },
//                 child: Container(
//                   width: double.infinity,
//                   height: 50,
//                   decoration: BoxDecoration(
//                     gradient: instaLinearGradient(),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Center(
//                     child: Text(
//                       controller.isVerified.value ? 'Instagram Verified' : 'Connect Instagram',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             }),
//             SizedBox(height: 16),
//             // Disconnect/Skip button with gradient border and reactive state
//             Obx(() {
//               return GestureDetector(
//                 onTap: () {
//                   if (controller.isVerified.value) {
//                     controller.disconnectInstagram();
//                   }
//                 },
//                 child: Container(
//                   width: double.infinity,
//                   height: 50,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(8),
//                     gradient: instaLinearGradient(),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(2.0), // Adjust padding to control border thickness
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Center(
//                         child: ShaderMask(
//                           shaderCallback: (Rect bounds) {
//                             return instaLinearGradient().createShader(bounds);
//                           },
//                           child: Text(
//                             controller.isVerified.value ? 'Disconnect Instagram' : 'Skip for now',
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }
//
//   LinearGradient instaLinearGradient() {
//     return LinearGradient(
//       begin: Alignment.topLeft,
//       end: Alignment.bottomRight,
//       colors: [
//         Colors.purple,
//         Colors.pink,
//         Colors.orange,
//       ],
//     );
//   }
//
// }
