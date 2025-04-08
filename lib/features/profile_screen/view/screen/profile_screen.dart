import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/components/text/my_text_poppins.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/data/repositories/auth_repository.dart';
import 'package:roomate/features/explore/controller/custom_bottom_bar_controller.dart';
import 'package:roomate/features/profile_multi_screen/profile_details/controller/profile_detail_controller.dart';
import '../../../../core/common/controller/current_user_controller.dart';
import '../../../../core/constant/app_sizer.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../data/services/image_picker/file_picker.dart';
import '../../../../theme/theme_helper.dart';
import '../../../list_your_flat_screen/controller/list_your_flat_controller.dart';
import '../../../upload_your_profile_pic/controller/upload_pic_controller.dart';
import 'package:roomate/features/chat/views/widgets/customeImageView.dart';

import '../../controller/profile_screen_controller.dart';
import '../../widgets/image_preview_dialog.dart';

class ProfileScreen extends StatefulWidget {
  ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ProfileImageController profilePicController =
      Get.put(ProfileImageController());

  final UploadPicController controller = Get.put(UploadPicController());

  // final ProfileScreenController profileScreenController = Get.put(ProfileScreenController());

  @override
  Widget build(BuildContext context) {
    CurrentUserController currentUserController =
        Get.put(CurrentUserController());
    Get.delete<ProfileScreenController>();
    ProfileScreenController profileScreenController =
        Get.put(ProfileScreenController(this.context));

    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;
    final userId =
        currentUserController.currentUserData.value?.userData?.userId;
    print('userId0----------------------------------- : $userId');

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        foregroundColor: Colors.white,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Obx(() {
          return profileScreenController.isInitilized.value &&
                  currentUserController.currentUserData.value != null
              ? Column(
                  children: [
                    SizedBox(height: screenHeight * 0.02),
                    GestureDetector(
                      onTap: () async {
                        await profilePicController.pickImage();
                        if (profilePicController.image != null) {
                          // -- updating here

                          await showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return ImagePreviewDialog(
                                imagePath: profilePicController.image!.path,
                                onSave: () async {
                                  profileScreenController.isLoading.value =
                                      true;
                                  controller.personalImage.value =
                                      profilePicController.image!.path;

                                  await controller.saveUserDataToFirebase(
                                    context,
                                    onComplete: () {},
                                  );
                                  print(
                                      '---------data saved ${controller.personalImage.value}');
                                  await currentUserController
                                      .fetchUserDataUid(context);
                                  profileScreenController.isLoading.value =
                                      false;
                                  Navigator.pop(
                                      context); // Close the dialog after saving
                                },
                                onReplace: () {
                                  Navigator.pop(
                                      context); // Close the dialog to pick a new image
                                },
                                context: context,
                              );
                            },
                          );
                        }
                      },
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: screenHeight * 0.15,
                            height: screenHeight * 0.15,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                            ),
                            child: Padding(
                                padding: const EdgeInsets.all(
                                    2.0), // Thickness of the gradient ring
                                //--- I update here------
                                child: Obx(() {
                                  return CustomProfileView(
                                    // imageUrl: currentUserController.currentUserData.value!
                                    //     .tellUsAboutYourself.personalImages.first,

                                    imageUrl: currentUserController
                                            .currentUserData
                                            .value!
                                            .profilePic ??
                                        currentUserController
                                            .currentUserData
                                            .value!
                                            .tellUsAboutYourself
                                            .personalImages
                                            .first,
                                  );
                                })

                                // Obx(
                                //   () => currentUserController.currentUserData.value ==
                                //           null
                                //       ? Shimmer.fromColors(
                                //           baseColor: Colors.grey[300]!,
                                //           highlightColor: Colors.grey[100]!,
                                //           child: CircleAvatar(
                                //             radius: screenHeight * 0.07,
                                //             backgroundColor:
                                //                 Colors.grey[200],
                                //           ),
                                //         )
                                //       : CircleAvatar(
                                //           radius: screenHeight * 0.07,
                                //           backgroundImage: currentUserController
                                //                           .currentUserData
                                //                           .value
                                //                           ?.tellUsAboutYourself
                                //                           .personalImages !=
                                //                       null &&
                                //                   currentUserController
                                //                       .currentUserData
                                //                       .value!
                                //                       .tellUsAboutYourself
                                //                       .personalImages
                                //                       .isNotEmpty
                                //               ? NetworkImage(currentUserController
                                //                   .currentUserData
                                //                   .value!
                                //                   .tellUsAboutYourself
                                //                   .personalImages[0])
                                //               : AssetImage(AppImage.user)
                                //                   as ImageProvider, // Use a placeholder image
                                //         ),

                                ),
                          ),
                          const Positioned(
                            bottom: 0,
                            right: 4,
                            child: CircleAvatar(
                              radius: 12,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.edit,
                                size: 16,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    Obx(() {
                      return Text(
                        currentUserController.currentUserData.value
                                ?.tellUsAboutYourself.fullName ??
                            'Unknown User',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize: screenWidth * 0.045,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      );
                    }),
                    SizedBox(height: 8),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        //     // ---- commented by me -----
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     SvgPicture.asset(
                        //       AppSvg.location_circle,
                        //       color: Colors.grey,
                        //       height: screenHeight * 0.025,
                        //     ),
                        //     SizedBox(height: 14),
                        //     Text(
                        //       currentUserController.currentUserData.value
                        //               ?.tellUsAboutYourself.location ??
                        //           'Unknown Location',
                        //       maxLines: 2,
                        //       style: theme.textTheme.bodyLarge?.copyWith(
                        //         fontSize: screenWidth * 0.036,
                        //         color: Colors.black,
                        //       ),
                        //     ),
                        //   ],
                        // ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // SvgPicture.asset(
                            //   AppSvg.location_circle,
                            //   height: screenHeight * 0.025,
                            // ),
                            Flexible(
                              child: Center(
                                child: Text(
                                  currentUserController.currentUserData.value
                                          ?.tellUsAboutYourself.location ??
                                      // 'Unknown Location ',
                                      'Unknown Location',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    fontSize: screenWidth * 0.036,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 4),
                        currentUserController.isInstagramVerified.value == true
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.verified,
                                      size: 16, color: Colors.pink),
                                  Text(
                                    ' Instagram Verified',
                                    style: TextStyle(
                                        fontSize: screenWidth * 0.035,
                                        color: Colors.black),
                                  ),
                                ],
                              )
                            : SizedBox(),
                      ],
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    Expanded(
                      child: ListView(
                        children: [
                          _buildProfileOption(
                            svgIcon: AppSvg.profileDetails,
                            title: 'Profile Details',
                            context: context,
                            onTap: () {
                              context.pushNamed(
                                  RouteConstants.profile_detail_screen);
                            },
                          ),
                          SizedBox(
                            height: screenHeight * 0.0151,
                          ),
                          // _buildProfileOption(
                          //   svgIcon: AppSvg.gallery,
                          //   title: 'Gallery',
                          //   context: context,
                          //   onTap: () {
                          //     context.pushNamed(RouteConstants.gallery_screen);
                          //   },
                          // ),
                          // SizedBox(
                          //   height: screenHeight * 0.0151,
                          // ),
                          _buildProfileOption(
                            svgIcon: AppSvg.lifestyleFit,
                            title: 'Lifestyle Fit',
                            context: context,
                            onTap: () {
                              context.pushNamed(
                                  RouteConstants.lifestyle_fit_update);
                            },
                          ),
                          SizedBox(
                            height: screenHeight * 0.0151,
                          ),
                          _buildProfileOption(
                            svgIcon: AppSvg.listYourFlat,
                            title: 'List Your Flat',
                            context: context,
                            onTap: () {
                              Get.delete<ListYourFlatController>();
                              context.pushNamed(
                                  RouteConstants.list_your_flat_update);
                            },
                          ),
                          SizedBox(
                            height: screenHeight * 0.0151,
                          ),
                          _buildProfileOption(
                            svgIcon: AppSvg.roomiePreferences,
                            title: 'Roomie Preferences',
                            context: context,
                            onTap: () {
                              context.pushNamed(
                                  RouteConstants.roomie_preferences_update);
                            },
                          ),

                          SizedBox(
                            height: screenHeight * 0.0151,
                          ),

                          _buildProfileOption(
                            svgIcon: AppSvg.asking,
                            title: 'What are you looking for?',
                            context: context,
                            onTap: () {
                              context.pushNamed(
                                  RouteConstants.what_are_you_looking_update);
                            },
                          ),
                          SizedBox(
                            height: screenHeight * 0.0151,
                          ),

                          _buildProfileOption(
                            svgIcon: AppSvg.notifications,
                            title: 'Notifications',
                            context: context,
                            onTap: () {
                              context.pushNamed(
                                  RouteConstants.notification_screen);
                            },
                          ),
                          SizedBox(
                            height: screenHeight * 0.0151,
                          ),
                          _buildProfileOption(
                            svgIcon: AppSvg.accountSettings,
                            title: 'Account Settings',
                            context: context,
                            onTap: () {
                              context
                                  .pushNamed(RouteConstants.account_settings);
                            },
                          ),
                          SizedBox(
                            height: screenHeight * 0.0151,
                          ),
                          _buildProfileOption(
                            svgIcon: AppSvg.instagramVerification,
                            title: 'Instagram Verification',
                            context: context,
                            onTap: () {
                              context.pushNamed(
                                  RouteConstants.instagram_verification_screen);
                            },
                          ),
                          SizedBox(
                            height: screenHeight * 0.0151,
                          ),
                          _buildProfileOption(
                            svgIcon: AppSvg.privacyPolicy,
                            title: 'Privacy Policy',
                            context: context,
                            onTap: () async {
                              final data = await profileScreenController
                                  .fetchCMSData(context, 'Privacy Policy');
                              final page_name = data?['page_name'] ?? "";
                              final description = data?['description'] ?? "";
                              context.pushNamed(RouteConstants.privacyPolicy,
                                  extra: {
                                    'page_name': page_name,
                                    'description': description,
                                  });
                            },
                          ), //
                          SizedBox(
                            height: screenHeight * 0.0151,
                          ),
                          _buildProfileOption(
                            svgIcon: AppSvg.termsOfService,
                            title: 'Terms of Service',
                            context: context,
                            onTap: () async {
                              final data =
                                  await profileScreenController.fetchCMSData(
                                      context, 'Terms and Conditions');
                              final page_name = data?['page_name'] ?? "";
                              final description =
                                  data?['description'].toString() ?? "";
                              context.pushNamed(RouteConstants.privacyPolicy,
                                  extra: {
                                    'page_name': page_name,
                                    'description': description,
                                  });
                            },
                          ),
                          SizedBox(
                            height: screenHeight * 0.0151,
                          ),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: GestureDetector(
                              onTap: () {
                                showLogOutDialog(context);
                                // await AuthRepository().logout(context);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  border: Border.all(color: theme.primaryColor),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.logout,
                                      color: theme.primaryColor,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Logout',
                                      style: TextStyle(
                                        color: theme.primaryColor,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          SizedBox(
                            height: screenHeight * 0.0351,
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : Center(
                  child: CircularProgressIndicator(color: theme.primaryColor));
        }),
      ),
    );
  }

  Widget _buildProfileOption(
      {required String svgIcon,
      required String title,
      required VoidCallback onTap,
      required BuildContext context}) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300), // Border color
        borderRadius: BorderRadius.circular(12),
        // Rounded corners
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: screenWidth * 0.022),
        leading: SvgPicture.asset(
          svgIcon,
          height: 24,
          color: Colors.black, // Set color if needed
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  void showLogOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: MyTextPoppins(
              text: 'Do you want to Logout?',
              fontSize: AppSizer.fontSize18,
              fontWeight: FontWeight.w600),
          actions: [
            TextButton(
              onPressed: () async {
                await AuthRepository().logout(context);
                Get.delete<CustomBottomBarController>();
                // Navigator.pop(context);
                // Get.deleteAll();
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              child: const Text(
                'Yes',
                style: TextStyle(color: Colors.white),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text(
                'No',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}
