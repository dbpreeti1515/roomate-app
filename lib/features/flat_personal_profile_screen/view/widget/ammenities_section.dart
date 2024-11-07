import 'package:flutter/cupertino.dart';

import '../../../../core/constant/app_svg.dart';
import '../../../list_your_flat_screen/view/screen/list_your_flat_screen.dart';

class AmenitiesSection extends StatelessWidget {
  final ListYourFlatScreen listyourFlatScreen;

  AmenitiesSection({required this.listyourFlatScreen});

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
            listyourFlatScreen.buildAmenityIcon('Parking', AppSvg.parking, context),
            listyourFlatScreen.buildAmenityIcon('Lift', AppSvg.lift, context),
            listyourFlatScreen.buildAmenityIcon('Balcony', AppSvg.balcony, context),
            listyourFlatScreen.buildAmenityIcon('Bathroom', AppSvg.bathroom, context),
            listyourFlatScreen.buildAmenityIcon('Laundry', AppSvg.laundary, context),
            listyourFlatScreen.buildAmenityIcon('Furniture', AppSvg.furniture, context),
            listyourFlatScreen.buildAmenityIcon('Gym', AppSvg.gym, context),
            listyourFlatScreen.buildAmenityIcon('Internet', AppSvg.internet, context),
            listyourFlatScreen.buildAmenityIcon('Swimming', AppSvg.swimming_pool, context),
            listyourFlatScreen.buildAmenityIcon('Pet Friendly', AppSvg.pet_friendly, context),
            listyourFlatScreen.buildAmenityIcon('Air Conditioner', AppSvg.air_conditioner, context),
            listyourFlatScreen.buildAmenityIcon('Safety and Security', AppSvg.safety_and_security, context),
          ],
        ),
      ],
    );
  }
}
