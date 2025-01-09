import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:roomate/data/models/flat_overall_model.dart';
import 'package:roomate/data/models/overrall_model.dart';

import '../../../../core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';
import '../../../list_your_flat_screen/controller/list_your_flat_controller.dart';
import '../../../list_your_flat_screen/view/screen/list_your_flat_screen.dart';

class AmenitiesSectionPersonal extends StatelessWidget {
  final ListYourFlatScreen listyourFlatScreen;
  final OverallModel overallModel;
  final ListYourFlatController controller = Get.put(ListYourFlatController());

  AmenitiesSectionPersonal({required this.listyourFlatScreen, required this.overallModel});

  @override
  Widget build(BuildContext context) {
    List<String> userAmenities = overallModel.listYourFlat?.selectedAmenities ?? [];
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
            if(userAmenities.contains("Parking"))  buildAmenityIcon('Parking', AppSvg.parking, context),
            if(userAmenities.contains("Lift")) buildAmenityIcon('Lift', AppSvg.lift, context),
            if(userAmenities.contains("Balcony")) buildAmenityIcon('Balcony', AppSvg.balcony, context),
            if(userAmenities.contains("Bathroom")) buildAmenityIcon('Bathroom', AppSvg.bathroom, context),
            if(userAmenities.contains("Laundry")) buildAmenityIcon('Laundry', AppSvg.laundary, context),
            if(userAmenities.contains("Furniture")) buildAmenityIcon('Furniture', AppSvg.furniture, context),
            if(userAmenities.contains("Gym")) buildAmenityIcon('Gym', AppSvg.gym, context),
            if(userAmenities.contains("Internet")) buildAmenityIcon('Internet', AppSvg.internet, context),
            if(userAmenities.contains("Swimming"))  buildAmenityIcon('Swimming', AppSvg.swimming_pool, context),
            if(userAmenities.contains("Pet Friendly")) buildAmenityIcon('Pet Friendly', AppSvg.pet_friendly, context),
            if(userAmenities.contains("Air Conditioner")) buildAmenityIcon(
                'Air Conditioner', AppSvg.air_conditioner, context),
            if(userAmenities.contains("Safety and Security")) buildAmenityIcon(
                'Safety and Security', AppSvg.safety_and_security, context),
          ],
        ),
      ],
    );
  }

  Widget buildAmenityIcon(String amenity, String icon, BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    return  Container(
      width: width * 0.2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            icon,
            width: width * 0.15,
            height: height * 0.07,
            color:  theme.primaryColor,
          ),
          SizedBox(height: height * 0.005),
          Text(
            amenity,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color:  theme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

}

class AmenitiesSection2 extends StatelessWidget {
  final ListYourFlatScreen listyourFlatScreen;
  final FlatOverallModel overallModel;
  final ListYourFlatController controller = Get.put(ListYourFlatController());

  AmenitiesSection2({required this.listyourFlatScreen, required this.overallModel});

  @override
  Widget build(BuildContext context) {
    List<String> userAmenities = overallModel.listYourFlat.selectedAmenities ?? [];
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
            if(userAmenities.contains("Parking"))  buildAmenityIcon('Parking', AppSvg.parking, context),
            if(userAmenities.contains("Lift")) buildAmenityIcon('Lift', AppSvg.lift, context),
            if(userAmenities.contains("Balcony")) buildAmenityIcon('Balcony', AppSvg.balcony, context),
            if(userAmenities.contains("Bathroom")) buildAmenityIcon('Bathroom', AppSvg.bathroom, context),
            if(userAmenities.contains("Laundry")) buildAmenityIcon('Laundry', AppSvg.laundary, context),
            if(userAmenities.contains("Furniture")) buildAmenityIcon('Furniture', AppSvg.furniture, context),
            if(userAmenities.contains("Gym")) buildAmenityIcon('Gym', AppSvg.gym, context),
            if(userAmenities.contains("Internet")) buildAmenityIcon('Internet', AppSvg.internet, context),
            if(userAmenities.contains("Swimming"))  buildAmenityIcon('Swimming', AppSvg.swimming_pool, context),
            if(userAmenities.contains("Pet Friendly")) buildAmenityIcon('Pet Friendly', AppSvg.pet_friendly, context),
            if(userAmenities.contains("Air Conditioner")) buildAmenityIcon(
                'Air Conditioner', AppSvg.air_conditioner, context),
            if(userAmenities.contains("Safety and Security")) buildAmenityIcon(
                'Safety and Security', AppSvg.safety_and_security, context),
          ],
        ),
      ],
    );
  }

  Widget buildAmenityIcon(String amenity, String icon, BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    return  Container(
      width: width * 0.2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            icon,
            width: width * 0.15,
            height: height * 0.07,
            color:  theme.primaryColor,
          ),
          SizedBox(height: height * 0.005),
          Text(
            amenity,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color:  theme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

}