import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:roomate/features/explore/controller/profile_card_controller.dart';
import 'package:roomate/features/explore/repo/explore_repository.dart';
import 'package:roomate/repository/userRepository.dart';
import 'package:shimmer/shimmer.dart';
import 'package:swipe_cards/swipe_cards.dart';

import '../../../core/constant/app_images.dart';
import '../../../core/constant/app_sizer.dart';
import '../../../core/constant/app_svg.dart';
import '../../../core/constant/app_text.dart';
import '../../../core/utils/calculate_age.dart';
import '../../../core/utils/calculate_distance.dart';
import '../../../theme/theme_helper.dart';
import '../../chat/views/widgets/customeImageView.dart';
import '../controller/explore_controller.dart';

import 'package:flutter/material.dart';
import '../../../data/models/overrall_model.dart';

class ProfileCard extends StatefulWidget {
  final OverallModel user;
  final Function onLike;
  final Function onNope;

  const ProfileCard({
    required this.user,
    required this.onLike,
    required this.onNope,
    super.key,
  });

  @override
  State<ProfileCard> createState() => _ProfileCardState();
}

class _ProfileCardState extends State<ProfileCard>
    with SingleTickerProviderStateMixin {
  ExploreRepository exploreRepository = ExploreRepository();

  ExploreController exploreController = Get.put(ExploreController());

  // List<SwipeItem> swipeItems = [];
  // List<Profile> profiles = [];

  @override
  void initState() {
    super.initState();
    //
    // swipeItems.clear();
    // for (var profile in profiles) {
    //   swipeItems.add(
    //     SwipeItem(
    //       content: profile,
    //       likeAction: () {
    //         print("Liked ${profile.name}");
    //         // addToMatches(profile.userID);
    //       },
    //       nopeAction: () {
    //
    //       },
    //     ),
    //   );
    // }
    // setState(() {}); // Update UI with swipe items
  }

  @override
  Widget build(BuildContext context) {
    var imageUrl = widget.user.profilePic ??
        widget.user.userData .userImage;// Dynamically loaded user image
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    String roomiePref = widget.user.roomiePreference.lookingFor.join(", ");
    // bool hasFlat = widget.user.hasFlat == null ? false : widget.user.hasFlat!;
    // return Container(
    //   width: width * 0.88,
    //   height: height * 0.71,
    //   padding: const EdgeInsets.all(10),
    //   child: Stack(
    //     children: [
    //       // Background Image
    //       ClipRRect(
    //         borderRadius: BorderRadius.circular(width * 0.06),
    //         child: Image.network(
    //           user.userData.userImage,
    //           fit: BoxFit.cover,
    //           height: height * 0.65,
    //           width: double.infinity,
    //         ),
    //       ),
    //
    //       // User Details
    //       Positioned(
    //         bottom: width * 0.26,
    //         left: width * 0.03,
    //         child: Column(
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           children: [
    //             Text(
    //               '${user.userData.name}, 23',
    //               style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.white),
    //             ),
    //             SizedBox(height: 4),
    //             Text(
    //               'Lived in ${user.userData.address}',
    //               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.white),
    //             ),
    //             SizedBox(height: 4),
    //             Text(
    //               'Looking for $roomiePref',
    //               style: TextStyle(fontSize: 16, color: Colors.white),
    //             ),
    //           ],
    //         ),
    //       ),
    //     ],
    //   ),
    // );
    return Obx(
      () => exploreController.isProfileLoadRequired.value
          ? Center(
              child: InkWell(
                onTap: () {
                  // log("-------------ON TAPPPP : ${exploreController.isProfileLoadRequired.value}");
                },
                child: Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    width: width * 0.88,
                    height: height * 0.65,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(width * 0.06),
                    ),
                  ),
                ),
              ),
            )
          : InkWell(

              onTap: () {
                log("-------------ON TAPPPP : ${widget.user.userData.userId}");
                context.pushNamed(
                  RouteConstants.flat_personal_profile_screen,
                  extra: {
                    'user': widget.user as OverallModel,
                    'fromScreen': 'explore', // Pass your string value here
                  },
                );
              },
        onLongPress: (){
                CurrentUserController currentUserController = Get.put(CurrentUserController());
                var tellUs = currentUserController.currentUserData.value?.tellUsAboutYourself;
         try{
          var distance =  calculateDistance(double.parse(tellUs!.latitude), double.parse(tellUs!.longitude),double.parse(widget.user.tellUsAboutYourself.latitude), double.parse(widget.user.tellUsAboutYourself.longitude) );
          MySnackBar.showToast(message: "You are ${distance.round()} km away from ${widget.user.tellUsAboutYourself.fullName}");
         }catch(e){
           MySnackBar.showToast(message: "Unable to calculate distance...");
         }
        },
              child: Center(
                child: Stack(children: [
                  Container(
                    width: width * 0.88,
                    height: height * 0.71,
                    padding: EdgeInsets.all(10),
                    child: Stack(
                      children: [
                        // Background Image
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(width * 0.06),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.3),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                offset: Offset(2, 2),
                                blurRadius: 15,
                                spreadRadius: 4,
                              ),
                            ],
                          ),
                          child: Container(
                            padding: EdgeInsets.all(width * 0.007),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(width * 0.06),
                              color: Colors.white,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: CachedNetworkImage(
                                imageUrl:
                                imageUrl.isNotEmpty ? imageUrl : AppImage.user,
                                placeholder: (context, url) => Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: Container(
                                    color: Colors.grey[200],
                                  ),
                                ),
                                errorWidget: (context, url, error) => const Icon(Icons.error),
                                fit: BoxFit.cover,
                                  height: height * 0.65,
                                  width: double.infinity,
                              ),
                              // child: Image.network(
                              //   widget.user.profilePic ??
                              //       widget.user.userData
                              //           .userImage, // Dynamically loaded user image
                              //   fit: BoxFit.cover,
                              //   height: height * 0.65,
                              //   width: double.infinity,
                              // ),

                            ),
                          ),
                        ),

                        // Gradient Overlay
                        Container(
                          alignment: Alignment.center,
                          margin: EdgeInsets.only(left: width * 0.0091),
                          height: height * 0.654,
                          width: width * 0.814,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(width * 0.06),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.transparent,
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                                Colors.black.withOpacity(0.6),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                offset: Offset(2, 2),
                                blurRadius: 20,
                                spreadRadius: 6,
                              ),
                            ],
                          ),
                        ),

                        // User Details
                        Positioned(
                          bottom: width * 0.26,
                          left: width * 0.03,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Name and Age
                              Row(
                                children: [
                                  Text(
                                    // '${widget.user.tellUsAboutYourself.fullName}, ${calculateAge(int.parse(widget.user.tellUsAboutYourself.dayOfBirth), int.parse(widget.user.tellUsAboutYourself.monthOfBirth), int.parse(widget.user.tellUsAboutYourself.yearOfBirth))}', // Modify as needed
                                    _truncateText('${widget.user.tellUsAboutYourself.fullName}') + ', ${calculateAge(int.parse(widget.user.tellUsAboutYourself.dayOfBirth), int.parse(widget.user.tellUsAboutYourself.monthOfBirth), int.parse(widget.user.tellUsAboutYourself.yearOfBirth))}',
                                    style: theme.textTheme.headlineMedium?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: AppSizer.fontSize18,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: width*0.021,),
                                  // widget.user.instagramUser != null && widget.user.instagramUser?.status == AppText.verified ? Icon(Icons.verified, size: 16, color: Colors.pink) : SizedBox(),
                                  widget.user.instagramUser != null && widget.user.instagramUser?.status == AppText.verified ? SvgPicture.asset(AppSvg.instagram_verification, height: height*0.023): SizedBox(),
                                ],
                              ),
                              SizedBox(height: 4),
                              // Address
                              SizedBox(
                                width: width * 0.7,
                                child: Text(
                                  'Lived in ${widget.user.tellUsAboutYourself.location}',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              SizedBox(height: 4),
                              // Lifestyle Fit (e.g., Cleanliness, Smoking)
                              Text(
                                widget.user.hasFlat == null
                                    ? 'Detail : Unavailable'
                                    : widget.user.hasFlat! && widget.user.listYourFlat != null
                                        ? "${widget.user.listYourFlat?.flatType} , ${widget.user.listYourFlat?.rentPerPerson} / month"
                                        : 'No Flat Available',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 4),
                              // Lifestyle Fit (e.g., Cleanliness, Smoking)
                              Text(
                                'Looking for $roomiePref roommate',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Action Buttons (e.g., Like, Dislike)
                        Positioned(
                          left: width * 0.2,
                          right: width * 0.2,
                          bottom: width * 0.00,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: () {
                                  widget.onNope();
                                },
                                child: CircleAvatar(
                                  radius: width * 0.08,
                                  backgroundColor: Colors.white,
                                  child: Icon(Icons.close,
                                      color: Colors.red, size: 32),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  widget.onLike();
                                },
                                child: CircleAvatar(
                                  radius: width * 0.08,
                                  backgroundColor: Colors.white,
                                  child: SvgPicture.asset(AppSvg.heart_shine),
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Obx(
                    () => exploreController.showHeart.value
                        ? Center(
                            child: Lottie.asset(
                                'assets/lottie/heart_splash.json',
                                repeat: false),
                          )
                        : const SizedBox(),
                  ),
                ]),
              ),
            ),
    );
  }
}
// class ProfileCard extends StatelessWidget {
//   const ProfileCard({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final ExploreController controller = Get.put(ExploreController());
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Obx(()  {
//          controller.fetchUserData();
//          // print("_______________________");
//          // print("${controller.userModel.value}");
//       //
//       if (controller.userModel.value == null) {
//         // Show loading or placeholder if data is not yet fetched
//         return Center(
//           child: CircularProgressIndicator(),
//         );
//       }
//
//       // Extract user data
//       final user = controller.userModel.value!;
//
//       print("-------------------------------");
//       print("------------${user.userData}--------");
//
//
//       String  roomiePref = '';
//       int n = user.roomiePreference.lookingFor.length;
//       for(var i  in  user.roomiePreference.lookingFor){
//         roomiePref +=   i  ;
//         if(i == user.roomiePreference.lookingFor[n-1]){
//           break;
//         }
//         roomiePref += ' , ';
//       }
//       // return SizedBox();
//       return Container(
//         width: width * 0.88,
//         height: height * 0.71,
//         padding: EdgeInsets.all(10),
//         child: Stack(
//           children: [
//             // Background Image
//             Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(width * 0.06),
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [
//                     Colors.transparent,
//                     Colors.black.withOpacity(0.3),
//                   ],
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.15),
//                     offset: Offset(2, 2),
//                     blurRadius: 20,
//                     spreadRadius: 6,
//                   ),
//                 ],
//               ),
//               child: Container(
//                 padding: EdgeInsets.all(width * 0.007),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(width * 0.06),
//                   color: Colors.white,
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(20),
//                   child: Image.network(
//                     user.userData.userImage, // Dynamically loaded user image
//                     fit: BoxFit.cover,
//                     height: height * 0.65,
//                     width: double.infinity,
//                   ),
//                 ),
//               ),
//             ),
//
//             // Gradient Overlay
//             Container(
//               alignment: Alignment.center,
//               margin: EdgeInsets.only(left: width * 0.0091),
//               height: height * 0.654,
//               width: width * 0.814,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(width * 0.06),
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [
//                     Colors.transparent,
//                     Colors.transparent,
//                     Colors.transparent,
//                     Colors.black.withOpacity(0.5),
//                     Colors.black.withOpacity(0.6),
//                   ],
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.15),
//                     offset: Offset(2, 2),
//                     blurRadius: 20,
//                     spreadRadius: 6,
//                   ),
//                 ],
//               ),
//             ),
//
//             // User Details
//             Positioned(
//               bottom: width * 0.26,
//               left: width * 0.03,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Name and Age
//                   Text(
//                     '${user.userData.name}, 23', // Modify as needed
//                     style: theme.textTheme.headlineMedium?.copyWith(
//                       fontWeight: FontWeight.w500,
//                       color: Colors.white,
//                     ),
//                   ),
//                   SizedBox(height: 4),
//                   // Address
//                   Text(
//                     'Lived in '+ user.userData.address,
//                     style: theme.textTheme.bodyMedium?.copyWith(
//                       fontWeight: FontWeight.w400,
//                       color: Colors.white,
//                     ),
//                   ),
//                   SizedBox(height: 4),
//                   // Lifestyle Fit (e.g., Cleanliness, Smoking)
//                   Text(
//                     user.lifestyleFit!=''
//                         ? 'Cleanliness: ${user.lifestyleFit.cleanliness}, Smoking: ${user.lifestyleFit.smoking}'
//                         : 'No lifestyle data available',
//                     style: theme.textTheme.bodyMedium?.copyWith(
//                       fontWeight: FontWeight.w500,
//                       color: Colors.white,
//                     ),
//                   ),
//                   SizedBox(height: 4),
//                   // Lifestyle Fit (e.g., Cleanliness, Smoking)
//                   Text(
//                     'Looking for $roomiePref',
//                     style: theme.textTheme.bodyMedium?.copyWith(
//                       color: Colors.white,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             // Action Buttons (e.g., Like, Dislike)
//             Positioned(
//               left: width * 0.2,
//               right: width * 0.2,
//               bottom: width * 0.00,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   CircleAvatar(
//                     radius: width * 0.08,
//                     backgroundColor: Colors.white,
//                     child: Icon(Icons.close, color: Colors.red, size: 32),
//                   ),
//                   CircleAvatar(
//                     radius: width * 0.08,
//                     backgroundColor: Colors.white,
//                     child: SvgPicture.asset(AppSvg.heart_shine),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       );
//     });
//   }
// }

String _truncateText(String text, {int maxLength = 15}) {
  return text.length > maxLength ? '${text.substring(0, maxLength)}...' : text;
}
