import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/components/appbar/inner_app_bar.dart';
import 'package:roomate/core/routes/route_constant.dart';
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

  // Constructor for the widget, allowing dynamic size adjustments
  const LikedUserProfileWidget({
    Key? key,
    this.borderRadius = 20.0,
    this.nameFontSize = 12.0,
    this.locationFontSize = 10.0,
    this.detailsFontSize = 10.0,
    this.buttonSize = 64.0,       // Circle button size
    this.buttonIconSize = 32.0,   // Size of icons inside buttons
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ExploreController controller = Get.put(ExploreController());

    return InkWell(
      onTap: (){
        context.pushNamed(RouteConstants.flat_personal_profile_screen);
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
        child: Obx(
              () => Stack(
            children: [
              // Profile Image
              ClipRRect(
                borderRadius: BorderRadius.circular(borderRadius),
                child: Image.asset(
                  AppImage.indian_girl, // Replace with the actual image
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
                      "${controller.profiles[0]['name']}, ${controller.profiles[0]['age']}",
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: nameFontSize, // Explicit font size
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Location
                    Text(
                      controller.profiles[0]['location']?.toString() ?? '',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white70,
                        fontSize: locationFontSize, // Explicit font size
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Details
                    Text(
                      controller.profiles[0]['details']?.toString() ?? '',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white70,
                        fontSize: detailsFontSize, // Explicit font size
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Looking for
                    Text(
                      controller.profiles[0]['looking_for']?.toString() ?? '',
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
      ),
    );
  }
}
