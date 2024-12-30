import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/components/appbar/inner_app_bar.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/data/models/flat_overall_model.dart';
import 'package:roomate/data/models/overrall_model.dart';
import 'package:roomate/features/flat_personal_profile_screen/view/screen/flat_personal_profile_screen.dart';
import 'package:roomate/features/liked_user/controller/liked_user_controller.dart';
import '../../../core/utils/calculate_age.dart';
import '../../explore/controller/explore_controller.dart';
import '../../../core/constant/app_images.dart';
import '../../../theme/theme_helper.dart';

class LikedFlatsCardWidget extends StatelessWidget {
  // Defining variables for dynamic sizing
  final double borderRadius;
  final double flatTypeFontSize;
  final double locationFontSize;
  final double rentFontSize;
  final double buttonSize;
  final double buttonIconSize;
  final String flatType;
  final String location;
  final String rent;
  final String listedBy;
  final String imageUrl;
  final FlatOverallModel flatOverallModel;
  // Constructor for the widget, allowing dynamic size adjustments
  const LikedFlatsCardWidget({
    Key? key,
    this.borderRadius = 20.0,
    this.flatTypeFontSize = 12.0,
    this.locationFontSize = 10.0,
    this.rentFontSize = 10.0,
    this.buttonSize = 64.0, // Circle button size
    this.buttonIconSize = 32.0, // Size of icons inside buttons
    required this.flatType,
    required this.location,
    required this.rent,
    required this.listedBy,
    required this.imageUrl,
    required this.flatOverallModel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var likedOverallModel = flatOverallModel.overrallModel;
    var listYourFlat = flatOverallModel.listYourFlat;
    String roomiePref =
    likedOverallModel.roomiePreference.lookingFor.join(", ");

    return InkWell(
      onTap: () {
        context.pushNamed(RouteConstants.flat_personal_profile_screen,
            extra: likedOverallModel as OverallModel);
        // Navigator.pushflatTyped(context, MaterialPageRoute(builder: FlatPersonalProfileScreen()));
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
                  // flatType and Age
                  Text(
                    '$flatType',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: flatTypeFontSize, // Explicit font size
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Location
                  Text(
                    'Location ${likedOverallModel.tellUsAboutYourself.location}',
                    // controller.profiles[0]['location']?.toString() ?? '',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white70,
                      fontSize: locationFontSize, // Explicit font size
                    ),
                  ),
                  const SizedBox(height: 4),

                  // rent
                  Text(
                    likedOverallModel.hasFlat == null
                        ? 'Detail : Unavailable'
                        : likedOverallModel.hasFlat!
                        ? "Rent : $rent / month"
                        : 'Also looking for a flat',

                    // controller.profiles[0]['rent']?.toString() ?? '',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white70,
                      fontSize: rentFontSize, // Explicit font size
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Looking for
                  Text(
                    'Listed By - $listedBy',
                    // controller.profiles[0]['looking_for']?.toString() ?? '',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white70,
                      fontSize: rentFontSize, // Explicit font size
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