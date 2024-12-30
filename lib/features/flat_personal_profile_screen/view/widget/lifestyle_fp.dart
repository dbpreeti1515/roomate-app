import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/data/models/flat_overall_model.dart';
import 'package:roomate/data/models/overrall_model.dart';

class LifeStyleFP extends StatelessWidget {
  final OverallModel overallData;
  LifeStyleFP({required this.overallData});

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
            buildLifestyleItem(AppSvg.cheers, overallData.lifestyleFit?.drinking ?? ''),
            buildLifestyleItem(AppSvg.smoke, overallData.lifestyleFit?.smoking?? ''),
            buildLifestyleItem(AppSvg.spoon_plat, overallData.lifestyleFit?.diet ?? ''),
            buildLifestyleItem(AppSvg.spark, overallData.lifestyleFit?.cleanliness ?? ''),
            buildLifestyleItem(AppSvg.spin_ball, overallData.lifestyleFit?.outgoingness ?? ''),
            buildLifestyleItem(AppSvg.twin_heart, overallData.lifestyleFit?.relationshipStatus ?? ''),
            buildLifestyleItem(AppSvg.music, overallData.lifestyleFit?.musicLover  ?? ''),
            buildLifestyleItem(AppSvg.moon_star, overallData.lifestyleFit?.sleepingSchedule ?? ''),
            buildLifestyleItem(AppSvg.on_a_budget, overallData.lifestyleFit?.spendingHabits ?? ''),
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