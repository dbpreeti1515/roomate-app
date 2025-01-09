import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/components/appbar/inner_app_bar.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/data/models/overrall_model.dart';
import 'package:roomate/features/flat_personal_profile_screen/view/screen/flat_personal_profile_screen.dart';
import 'package:roomate/features/liked_user/controller/liked_user_controller.dart';
import '../../../core/utils/calculate_age.dart';
import '../../explore/controller/explore_controller.dart';
import '../../../core/constant/app_images.dart';
import '../../../theme/theme_helper.dart';

class LikedUserProfileWidget extends StatelessWidget {
  // Defining variables for dynamic sizing
  final double borderRadius;
  final double nameFontSize;
  final double locationFontSize;
  final double detailsFontSize;
  final double buttonSize;
  final double buttonIconSize;
  final String name;
  final String location;
  final String details;
  final String imageUrl;
  final OverallModel likedOverallModel;
  // Constructor for the widget, allowing dynamic size adjustments
  const LikedUserProfileWidget({
    Key? key,
    this.borderRadius = 20.0,
    this.nameFontSize = 12.0,
    this.locationFontSize = 10.0,
    this.detailsFontSize = 10.0,
    this.buttonSize = 64.0, // Circle button size
    this.buttonIconSize = 32.0, // Size of icons inside buttons
    required this.name,
    required this.location,
    required this.details,
    required this.imageUrl,
    required this.likedOverallModel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String roomiePref =
        likedOverallModel.roomiePreference.lookingFor.join(", ");

    return InkWell(
      onTap: () {
        context.pushNamed(RouteConstants.flat_personal_profile_screen,
 
            extra: {
              'user': likedOverallModel as OverallModel,
              'fromScreen': 'liked', // Pass your string value here
            }
        );

 
        // Navigator.pushNamed(context, MaterialPageRoute(builder: FlatPersonalProfileScreen()));
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              offset: const Offset(2, 2),
              blurRadius: 10,
              spreadRadius: 5,
            ),
          ],
        ),
        child: Stack(
          children: [
            // Profile Image
            ClipRRect(
              borderRadius: BorderRadius.circular(borderRadius),
              child: Image.network(
                imageUrl, // Replace with the actual image
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),

            // Gradient overlay
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.7),
                  ],
                ),
              ),
            ),
            // User Information
            Positioned(
              bottom: 8,
              left: 8,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and Age
                  Text(
                    '${likedOverallModel.tellUsAboutYourself.fullName}, ${calculateAge(int.parse(likedOverallModel.tellUsAboutYourself.dayOfBirth), int.parse(likedOverallModel.tellUsAboutYourself.monthOfBirth), int.parse(likedOverallModel.tellUsAboutYourself.yearOfBirth))}',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: nameFontSize, // Explicit font size
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Location
                  Text(
                    'Lived in ' +
                        likedOverallModel.tellUsAboutYourself.location,
                    // controller.profiles[0]['location']?.toString() ?? '',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white70,
                      fontSize: locationFontSize, // Explicit font size
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Details
                  Text(
                    likedOverallModel.hasFlat == null
                        ? 'Detail : Unavailable'
                        : likedOverallModel.hasFlat!
                            ? "${likedOverallModel.listYourFlat?.flatType} , ${likedOverallModel.listYourFlat?.rentPerPerson} / month"
                            : 'Also looking for a flat',

                    // controller.profiles[0]['details']?.toString() ?? '',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white70,
                      fontSize: detailsFontSize, // Explicit font size
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Looking for
                  Text(
                    'Looking for $roomiePref rommate',
                    // controller.profiles[0]['looking_for']?.toString() ?? '',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white70,
                      fontSize: detailsFontSize, // Explicit font size
                    ),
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
