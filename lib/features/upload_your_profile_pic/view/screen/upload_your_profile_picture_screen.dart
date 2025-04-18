import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/data/services/image_picker/file_picker.dart';
import 'package:roomate/theme/theme_helper.dart';
import '../../../../core/common/common_method.dart';
import '../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../core/routes/route_constant.dart';
import '../../controller/upload_pic_controller.dart';

class UploadYourProfilePictureScreen extends StatelessWidget {
  final UploadPicController controller = Get.put(UploadPicController());
  final ProfileImageController profilePicController =
      Get.put(ProfileImageController());

  UploadYourProfilePictureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(
      () => Stack(children: [
        Scaffold(
          body: Column(
            children: [
              SizedBox(
                height: height * 0.02,
              ),
              InnerAppBar2Liner(
                arrowColor: Colors.black,
                title: 'Upload Your Profile Picture',
                isBack: true,
                centerTitle: true,
                onTap: () => Navigator.pop(context),
                heightPadding: height * 0.03,
                widthPadding: width * 0.08,
              ),
              SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: height * 0.02),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.1),
                      child: const Text(
                        'Make your profile more engaging with a picture.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    SizedBox(height: height * 0.04),
                    UploadPic(context),
                    SizedBox(height: height * 0.02),

                    // Upload Button
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: width * 0.05),
                      child: ElevatedButton(
                        onPressed: () async {
                          await profilePicController.pickImage();
                          controller.personalImage.value =
                              profilePicController.image!.path;
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white, // Background color
                          side: BorderSide(color: Colors.grey.shade300),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 15),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: width * 0.04),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(AppSvg.upload_icon),
                              SizedBox(
                                width: width * 0.05,
                              ),
                              Text(
                                'Upload from Device',
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: InkWell(
            // comment by me
            // onTap: () {
            //   if (controller.personalImage.value.isNotEmpty) {
            //     controller.saveUserDataToFirebase(context);
            //   }
            // },
            // update by me
            onTap: () {
              if (controller.personalImage.value.isNotEmpty) {
                controller.updateUserDataToFirebase(
                  context,
                  onComplete: () {
                    // Navigate to the next screen only after the save operation is complete
                    context.pushNamed(RouteConstants.lifestyle_fit_screen);
                  },
                );
              } else {
                CM.showSnackBar(
                  message: 'Please select an image before proceeding!',
                  context: context,
                );
              }
            },

            child: Container(
              color: Colors.white,
              height: height * 0.1,
              child: Container(
                margin:
                    EdgeInsets.only(right: width * 0.05, bottom: width * 0.06),
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: Obx(
                    () => CircleAvatar(
                      backgroundColor: controller.personalImage.value.isNotEmpty
                          ? theme.primaryColor
                          : Colors.black87,
                      radius: width * 0.06,
                      child: controller.isSaved.value
                          ? const Padding(
                              padding: EdgeInsets.all(12.0),
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (controller.isSaved.value)
          Container(
            color: Colors.black.withOpacity(0.5),
          ),
      ]),
    );
  }

  Widget UploadPic(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    // final height = MediaQuery.of(context).size.height;

    return Stack(
      alignment: Alignment.center, // Ensure the image is centered
      children: [
        // Outer padding and CircleAvatar container
        Padding(
          padding: EdgeInsets.all(8.0), // Adjust the padding as needed
          child: CircleAvatar(
            backgroundColor:
                Colors.grey.withOpacity(0.1), // Background color for the avatar
            radius: width * 0.28, // Adjust the size of the avatar
            child: ClipOval(
              child: Obx(() {
                if (controller.personalImage.value.isNotEmpty) {
                  return Image.file(
                    File(controller.personalImage.value),
                    width: width * 0.56,
                    height: width * 0.56,
                    fit: BoxFit.cover,
                  );
                } else {
                  return Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Image.asset(
                      AppImage.user, // Default placeholder image
                      width: width * 0.56,
                      height: width * 0.56,
                      fit: BoxFit.cover,
                    ),
                  );
                }
              }),
            ),
          ),
        ),
        // Positioned Edit Icon at the bottom right
        Positioned(
          bottom: 8, // Adjust the position relative to the image
          right: 8, // Adjust the position relative to the image
          child: Material(
            elevation: 1,
            shape: CircleBorder(),
            shadowColor: Colors.black,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              radius: width * 0.08,
              child: GestureDetector(
                onTap: () async {
                  await profilePicController.pickImage();
                  controller.personalImage.value =
                      profilePicController.image!.path;
                },
                child: Icon(
                  Icons.edit,
                  color: Colors.black87,
                  size: 24,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
