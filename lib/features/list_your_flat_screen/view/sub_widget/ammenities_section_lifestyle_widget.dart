import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/list_your_flat_controller.dart';

class AmenitiesSection extends StatelessWidget {
  final ListYourFlatController controller;
  double sectionSpacing = 16.0;
  double smallSpacing = 8.0;
  double largeSpacing = 24.0;
  AmenitiesSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Amenities', style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: smallSpacing),
        Wrap(
          spacing: 10.0,
          runSpacing: 10.0,
          children: [
            buildAmenityIcon('Parking', AppSvg.parking, controller),
            buildAmenityIcon('Lift', AppSvg.lift, controller),
            buildAmenityIcon('Balcony', AppSvg.balcony, controller),
            buildAmenityIcon('Bathroom', AppSvg.bathroom, controller),
            buildAmenityIcon('Laundry', AppSvg.laundary, controller),
            buildAmenityIcon('Furniture', AppSvg.furniture, controller),
            buildAmenityIcon('Gym', AppSvg.gym, controller),
            buildAmenityIcon('Internet', AppSvg.internet, controller),
            buildAmenityIcon('Swimming', AppSvg.swimming_pool, controller),
          ],
        ),
      ],
    );
  }

  Widget buildAmenityIcon(String amenity, String icon, ListYourFlatController controller) {
    return Obx(() => GestureDetector(
      onTap: () => controller.toggleAmenity(amenity),
      child: Column(
        children: [
          SvgPicture.asset(
            icon,
            color: controller.selectedAmenities.contains(amenity)
                ? theme.primaryColor
                : Colors.black,
          ),
          Text(
            amenity,
            style: TextStyle(
              color: controller.selectedAmenities.contains(amenity)
                  ? theme.primaryColor
                  : Colors.black,
            ),
          ),
        ],
      ),
    ));
  }
}
