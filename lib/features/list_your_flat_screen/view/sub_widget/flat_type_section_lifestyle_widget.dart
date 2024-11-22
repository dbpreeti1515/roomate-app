import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/list_your_flat_controller.dart';

class FlatTypeSection extends StatelessWidget {
  final ListYourFlatController controller;
  double sectionSpacing = 16.0;
  double smallSpacing = 8.0;
  double largeSpacing = 24.0;
  FlatTypeSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Flat Type', style: theme.textTheme.bodyLarge),
        SizedBox(height: smallSpacing),
        Obx(() {
          return DropdownButton<String>(
            isExpanded: true,
            value: controller.selectedFlatType.value == '' ? null : controller.selectedFlatType.value,
            hint: Text('Flat Type', style: theme.textTheme.bodyLarge),
            items: ['1 RK', '1 BHK', '2 BHK', '3 BHK'].map((String type) {
              return DropdownMenuItem<String>(
                value: type,
                child: Text(type),
              );
            }).toList(),
            onChanged: (value) {
              controller.updateFlatType(value!);
              controller.updateIsReadyToSubmit();
            },
          );
        }),
      ],
    );
  }
}
