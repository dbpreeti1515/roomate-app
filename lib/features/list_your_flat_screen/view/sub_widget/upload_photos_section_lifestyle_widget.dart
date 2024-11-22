import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../core/common/upload_2_photos.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/list_your_flat_controller.dart';
double sectionSpacing = 16.0;
double smallSpacing = 8.0;
double largeSpacing = 24.0;
class UploadPhotosSection extends StatelessWidget {
  final ListYourFlatController controller;

  UploadPhotosSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Upload Personal Images:', style: theme.textTheme.bodyLarge),
        SizedBox(height: smallSpacing),
        Text('*Upload 2 Personal Photos', style: theme.textTheme.bodySmall),
        SizedBox(height: smallSpacing),
        Upload2PhotosWidget(personalImages: controller.personalImages),
      ],
    );
  }
}
