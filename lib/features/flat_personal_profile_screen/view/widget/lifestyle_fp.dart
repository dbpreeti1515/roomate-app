import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roomate/core/constant/app_svg.dart';

class LifeStyleFP extends StatelessWidget {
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
            buildLifestyleItem(AppSvg.cheers, "Sometimes"),
            buildLifestyleItem(AppSvg.smoke, "No"),
            buildLifestyleItem(AppSvg.spoon_plat, "Veg"),
            buildLifestyleItem(AppSvg.spark, "Super Tidy"),
            buildLifestyleItem(AppSvg.spin_ball, "Ambivert"),
            buildLifestyleItem(AppSvg.twin_heart, "Single"),
            buildLifestyleItem(AppSvg.music, "Music Enthusiast"),
            buildLifestyleItem(AppSvg.moon_star, "Night Owl"),
            buildLifestyleItem(AppSvg.on_a_budget, "On a Budget"),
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
