import 'package:flutter/material.dart';

import '../../../theme/theme_helper.dart';
import '../../constant/app_colors.dart';

class AddSection extends StatelessWidget {
  const AddSection({
    super.key,
    required this.onTap,
    required this.width,
    required this.text,
  });

  final GestureTapCallback? onTap;
  final double width;
  final String text;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width * 0.53,
        height: height * 0.05,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            //color: AppColor.greenbackground
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: theme.textTheme.bodyMedium!
                  .copyWith(fontWeight: FontWeight.w700),
            ),
            SizedBox(width: width * 0.02),
            Icon(Icons.add_circle_outline_sharp)
          ],
        ),
      ),
    );
  }
}
