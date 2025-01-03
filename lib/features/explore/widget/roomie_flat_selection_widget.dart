import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/features/explore/widget/filter_explore_widget.dart';
import '../../../theme/theme_helper.dart';

class RoomieFlatSelectionWidget extends StatelessWidget {
  final FilterExploreController filterExploreController = Get.put(FilterExploreController());

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          'What are you looking for:',
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: width * 0.041,
          ),
        ),
        SizedBox(height: 8),
        Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Radio<String>(
              value: 'Roomie',
              groupValue: filterExploreController.selectedOption.value,
              onChanged: (value) => filterExploreController.setSelectedOption(value!),
              visualDensity: VisualDensity.compact, // Minimizes spacing
            ),
            Text('Roomie', style: TextStyle(fontSize: 16),),
            SizedBox(width: width*0.051,),
            Radio<String>(
              value: 'Flat',
              groupValue: filterExploreController.selectedOption.value,
              onChanged: (value) => filterExploreController.setSelectedOption(value!),
              visualDensity: VisualDensity.compact, // Minimizes spacing
            ),
            Text('Flat', style: TextStyle(fontSize: 16),),
            SizedBox(width: width*0.051,),
            Radio<String>(
              value: 'Both',
              groupValue: filterExploreController.selectedOption.value,
              onChanged: (value) => filterExploreController.setSelectedOption(value!),
              visualDensity: VisualDensity.compact, // Minimizes spacing
            ),
            Text('Both', style: TextStyle(fontSize: 16),),
          ],
        )),
      ],
    );
  }
}
