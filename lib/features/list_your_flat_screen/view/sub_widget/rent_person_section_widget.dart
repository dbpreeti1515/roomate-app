import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:roomate/features/list_your_flat_screen/view/sub_widget/rent_per_person.dart';

import '../../../../core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/list_your_flat_controller.dart';

class RentPerPersonSection extends StatelessWidget {
  final ListYourFlatController controller;

   double sectionSpacing = 16.0;
   double smallSpacing = 8.0;
   double largeSpacing = 24.0;
  RentPerPersonSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Monthly Rent Per Person:', style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: smallSpacing),
        RentPerPerson(
          controller: controller.rentPerPersonController,
          onChanged: (value) => controller.updateIsReadyToSubmit(),
        ),
      ],
    );
  }
}
