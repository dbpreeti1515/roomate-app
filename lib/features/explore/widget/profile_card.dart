import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../core/constant/app_images.dart';
import '../../../core/constant/app_svg.dart';
import '../../../theme/theme_helper.dart';
import '../controller/explore_controller.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ExploreController controller = Get.put(ExploreController());
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(()  {
         controller.fetchUserData();
         print("_______________________");
         print("${controller.userModel.value}");

      if (controller.userModel.value == null) {
        // Show loading or placeholder if data is not yet fetched
        return Center(
          child: CircularProgressIndicator(),
        );
      }

      // Extract user data
      final user = controller.userModel.value!;

      print("-------------------------------");
      print("------------${user.user_data}--------");

      return Container(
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
                    blurRadius: 20,
                    spreadRadius: 6,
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
                  child: Image.network(
                    user.user_data[0].userImage, // Dynamically loaded user image
                    fit: BoxFit.cover,
                    height: height * 0.65,
                    width: double.infinity,
                  ),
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
                  Text(
                    '${user.user_data[0].name}, ${user.whatAreYouLookingFor}', // Modify as needed
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  // Address
                  Text(
                    user.user_data[0].address,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  // Lifestyle Fit (e.g., Cleanliness, Smoking)
                  Text(
                    user.lifestyleFit.isNotEmpty
                        ? 'Cleanliness: ${user.lifestyleFit[0].cleanliness}, Smoking: ${user.lifestyleFit[0].smoking}'
                        : 'No lifestyle data available',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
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
                  CircleAvatar(
                    radius: width * 0.08,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.close, color: Colors.red, size: 32),
                  ),
                  CircleAvatar(
                    radius: width * 0.08,
                    backgroundColor: Colors.white,
                    child: SvgPicture.asset(AppSvg.heart_shine),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}



// class ProfileCard extends StatelessWidget {
//   const ProfileCard({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final ExploreController controller = Get.put(ExploreController());
//
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Container(
//         width: width * 0.88,
//         height: height * 0.71,
//         padding: EdgeInsets.all(10),
//         child: Obx(
//           () => Stack(
//             children: [
//               Container(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(width * 0.06),
//                   gradient: LinearGradient(
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                     colors: [
//                       Colors.transparent,
//                       Colors.black.withOpacity(0.3),
//                     ],
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.15),
//                       offset: Offset(2, 2), // Horizontal and vertical offset
//                       blurRadius: 20, // Smoothness of shadow
//                       spreadRadius: 06, // Spread of shadow
//                     ),
//                   ],
//                 ),
//                 child: Container(
//                   padding: EdgeInsets.all(width * 0.007),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(width * 0.06),
//                     color: Colors.white,
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(20),
//                     child: Image.asset(
//                       AppImage.indian_girl, // Replace with the actual image
//                       fit: BoxFit.cover,
//                       height: height * 0.65,
//                       width: double.infinity,
//                     ),
//                   ),
//                 ),
//               ),
//               Container(
//                 alignment: Alignment.center,
//                 margin: EdgeInsets.only(left: width*0.0091),
//                 height: height*0.654,
//                 width: width*0.814,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(width * 0.06),
//                   gradient: LinearGradient(
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                     colors: [
//                       Colors.transparent,
//                       Colors.transparent,
//                       Colors.transparent,
//                       Colors.black.withOpacity(0.5),
//                       Colors.black.withOpacity(0.6),
//                     ],
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.15),
//                       offset: Offset(2, 2), // Horizontal and vertical offset
//                       blurRadius: 20, // Smoothness of shadow
//                       spreadRadius: 06, // Spread of shadow
//                     ),
//                   ],
//                 ),
//               ),
//               Positioned(
//                 bottom: width * 0.26,
//                 left: width * 0.03,
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Text(
//                       "${controller.profiles[0]['name']}, ${controller.profiles[0]['age']}",
//                       style: theme.textTheme.headlineMedium?.copyWith(
//                           fontWeight: FontWeight.w500, color: Colors.white),
//                     ),
//                     SizedBox(height: 4),
//                     Text(
//                       controller.profiles[0]['location']?.toString() ??
//                           '', // Null-safe way
//                       style: theme.textTheme.bodyMedium?.copyWith(
//                           fontWeight: FontWeight.w400, color: Colors.white),
//                     ),
//                     SizedBox(height: 4),
//                     Text(
//                       controller.profiles[0]['details']?.toString() ??
//                           '', // Null-safe way
//                       style: theme.textTheme.bodyMedium?.copyWith(
//                           fontWeight: FontWeight.w500, color: Colors.white),
//                     ),
//                     SizedBox(height: 4),
//                     Text(
//                       controller.profiles[0]['looking_for']?.toString() ??
//                           '', // Null-safe way
//                       style: theme.textTheme.bodyMedium?.copyWith(
//                           fontWeight: FontWeight.w400, color: Colors.white),
//                     ),
//                   ],
//                 ),
//               ),
//               Positioned(
//                 left: width * 0.2,
//                 right: width * 0.2,
//                 bottom: width * 0.00,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     CircleAvatar(
//                       radius: width * 0.08,
//                       backgroundColor: Colors.white,
//                       child: Icon(Icons.close, color: Colors.red, size: 32),
//                     ),
//                     CircleAvatar(
//                       radius: width * 0.08,
//                       backgroundColor: Colors.white,
//                       child: SvgPicture.asset(AppSvg.heart_shine),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ));
//   }
// }
