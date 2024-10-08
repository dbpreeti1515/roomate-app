// lib/controllers/calendar_controller.dart
import 'package:flutter/material.dart';


import '../../constant/app_colors.dart';

class AppSwtichButton extends StatelessWidget {
  final double? scale;
  final bool? value;
  final Function(bool)? onChanged;
  const AppSwtichButton({super.key, this.scale, this.value, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale ?? 0.6,
      child: Switch(
        value: value ?? false,
        activeColor: AppColor.black,
        activeTrackColor: AppColor.green,
        inactiveThumbColor: AppColor.white,
        inactiveTrackColor: AppColor.green.withOpacity(0.5),
        trackOutlineColor: MaterialStateProperty.all(Colors.transparent),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        onChanged: onChanged ?? (value) {},
      ),
    );
  }
}
