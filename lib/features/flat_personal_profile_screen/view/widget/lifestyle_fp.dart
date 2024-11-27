import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roomate/core/constant/app_svg.dart';

class LifeStyleFP extends StatelessWidget {
  final lifeFitData;
  LifeStyleFP({required this.lifeFitData});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Lifestyle :",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        SizedBox(height: 10),
        Wrap(
          spacing: 20,
          runSpacing: 15,
          children: [
            buildLifestyleItem(AppSvg.cheers, lifeFitData['drinking']),
            buildLifestyleItem(AppSvg.smoke, lifeFitData['smoking']),
            buildLifestyleItem(AppSvg.spoon_plat, lifeFitData['diet']),
            buildLifestyleItem(AppSvg.spark, lifeFitData['cleanliness']),
            buildLifestyleItem(AppSvg.spin_ball, lifeFitData['outgoingness']),
            buildLifestyleItem(AppSvg.twin_heart, lifeFitData['relationshipStatus']),
            buildLifestyleItem(AppSvg.music, lifeFitData['musicLover']),
            buildLifestyleItem(AppSvg.moon_star, lifeFitData['sleepingSchedule']),
            buildLifestyleItem(AppSvg.on_a_budget, lifeFitData['spendingHabits']),
          ],
        ),
      ],
    );
  }

  Widget buildLifestyleItem(String svgPath, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          svgPath,
          width: 24,
          height: 24,
        ),
        SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}
