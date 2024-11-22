import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../theme/theme_helper.dart';
import '../controller/list_your_flat_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constant/app_svg.dart';

class AmenitiesSection extends StatelessWidget {
  final ListYourFlatController controller;

  AmenitiesSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Amenities',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: height * 0.01),
        Wrap(
          spacing: width * 0.02,
          runSpacing: height * 0.01,
          children: [
            _buildAmenityIcon('Parking', AppSvg.parking, context),
            _buildAmenityIcon('Lift', AppSvg.lift, context),
            _buildAmenityIcon('Balcony', AppSvg.balcony, context),
            _buildAmenityIcon('Bathroom', AppSvg.bathroom, context),
            _buildAmenityIcon('Laundry', AppSvg.laundary, context),
            _buildAmenityIcon('Furniture', AppSvg.furniture, context),
            _buildAmenityIcon('Gym', AppSvg.gym, context),
            _buildAmenityIcon('Internet', AppSvg.internet, context),
            _buildAmenityIcon('Swimming', AppSvg.swimming_pool, context),
            _buildAmenityIcon('Pet Friendly', AppSvg.pet_friendly, context),
            _buildAmenityIcon('Air Conditioner', AppSvg.air_conditioner, context),
            _buildAmenityIcon('Safety and Security', AppSvg.safety_and_security, context),
          ],
        ),
      ],
    );
  }

  Widget _buildAmenityIcon(String amenity, String icon, BuildContext context) {
    return GestureDetector(
      onTap: () {
        controller.toggleAmenity(amenity);
      },
      child: Obx(() => Column(
        children: [
          Icon(
            Icons.check_circle,
            color: controller.selectedAmenities.contains(amenity) ? Colors.green : Colors.grey,
          ),
          Text(
            amenity,
            style: TextStyle(
              color: controller.selectedAmenities.contains(amenity) ? Colors.green : Colors.black,
            ),
          ),
        ],
      )),
    );
  }
}

