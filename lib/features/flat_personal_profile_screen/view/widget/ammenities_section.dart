import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';
import '../../../list_your_flat_screen/controller/list_your_flat_controller.dart';
import '../../../list_your_flat_screen/view/screen/list_your_flat_screen.dart';

class AmenitiesSection2 extends StatelessWidget {
  final ListYourFlatScreen listyourFlatScreen;
  final ListYourFlatController controller = Get.put(ListYourFlatController());

  AmenitiesSection2({required this.listyourFlatScreen});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Amenities',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          runSpacing: 10,
          children: [
            buildAmenityIcon('Parking', AppSvg.parking, context),
            buildAmenityIcon('Lift', AppSvg.lift, context),
            buildAmenityIcon('Balcony', AppSvg.balcony, context),
            buildAmenityIcon('Bathroom', AppSvg.bathroom, context),
            buildAmenityIcon('Laundry', AppSvg.laundary, context),
            buildAmenityIcon('Furniture', AppSvg.furniture, context),
            buildAmenityIcon('Gym', AppSvg.gym, context),
            buildAmenityIcon('Internet', AppSvg.internet, context),
            buildAmenityIcon('Swimming', AppSvg.swimming_pool, context),
            buildAmenityIcon('Pet Friendly', AppSvg.pet_friendly, context),
            buildAmenityIcon(
                'Air Conditioner', AppSvg.air_conditioner, context),
            buildAmenityIcon(
                'Safety and Security', AppSvg.safety_and_security, context),
          ],
        ),
      ],
    );
  }

  Widget buildAmenityIcon(String amenity, String icon, BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: () {
        controller.toggleAmenity(amenity);
      },
      child: Obx(() => Container(
        width: width * 0.2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              icon,
              width: width * 0.15,
              height: height * 0.07,
              color: controller.selectedAmenities.contains(amenity)
                  ? theme.primaryColor
                  : Colors.black,
            ),
            SizedBox(height: height * 0.005),
            Text(
              amenity,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: controller.selectedAmenities.contains(amenity)
                    ? theme.primaryColor
                    : Colors.black,
              ),
            ),
          ],
        ),
      )),
    );
  }

}