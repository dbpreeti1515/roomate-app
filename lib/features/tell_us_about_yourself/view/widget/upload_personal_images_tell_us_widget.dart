import 'package:flutter/cupertino.dart';
import 'package:roomate/features/profile_multi_screen/profile_details/controller/profile_detail_controller.dart';

import '../../../../core/common/upload_2_photos.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/tell_us_about_ur_controller.dart';

class UploadPersonalImagesTellUsWidget extends StatelessWidget {
  final TellMeAboutUrController controller;

  const UploadPersonalImagesTellUsWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          'Upload Personal Images : ',
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: width * 0.041,
          ),
        ),
        // SizedBox(height: 8),
        // Text(
        //   '*Upload 2 Personal Photos',
        //   style: theme.textTheme.bodySmall,
        // ),
        SizedBox(height: 8),
        Text(
          '(Profile images help personalize your profile and improve the roommate-matching experience)',
          style: theme.textTheme.bodySmall,
        ),
        SizedBox(height: 8),
        Upload2PhotosWidget(personalImages: controller.personalImages),
      ],
    );
  }
}


class UploadPersonalImagesProfileWidget extends StatelessWidget {
  final ProfileDetailController controller;

  const UploadPersonalImagesProfileWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          'Upload Personal Images : ',
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: width * 0.041,
          ),
        ),
        SizedBox(height: 8),
        Text(
          '*Upload 2 Personal Photos',
          style: theme.textTheme.bodySmall,
        ),
        SizedBox(height: 8),
        Upload2PhotosProfileUpdateWidget(personalImages: controller.personalImages,personalImagesUrls : controller.personalImagesUrls),
      ],
    );
  }
}

