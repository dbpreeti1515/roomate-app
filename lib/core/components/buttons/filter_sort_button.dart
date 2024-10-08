import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' hide SearchController;
import 'package:flutter_svg/flutter_svg.dart';

import '../../constant/app_sizer.dart';
import '../../constant/app_svg.dart';
import '../text/my_text.dart';

class FilterSortButton extends StatelessWidget {
  const FilterSortButton({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            // AppTextRaleway(
            //   text: "Sort By",
            //   fontSize: AppSizer.fontSize12,
            //   fontWeight: FontWeight.w500,
            // ),
            SizedBox(width: width * 0.02),
            // SvgPicture.asset(
            //  // AppSvg.sortBy,
            //   width: width * 0.04,
            // )
          ],
        ),
        Row(
          children: [
            // SvgPicture.asset(
            //   AppSvg.filter,
            //   width: width * 0.04,
            // ),
            SizedBox(width: width * 0.02),
            // AppTextRaleway(
            //   text: "Filter",
            //   fontSize: AppSizer.fontSize12,
            //   fontWeight: FontWeight.w500,
            // ),
          ],
        ),
      ],
    );
  }
}
