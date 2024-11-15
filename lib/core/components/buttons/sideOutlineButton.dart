// SideOutlineButton Component
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:roomate/features/sign_up/controller/signup_controller.dart';

class SideOutlineButton extends StatelessWidget {
  SideOutlineButton({
    super.key,
    required this.title,
    this.iconpath,
    this.buttonWidth,
    this.buttonHeight,
    this.iconWidth,
    this.iconHeight,
    this.buttonTextStyle,
    this.onPressed,
    this.alignment,
  });

  final String title;
  String? iconpath;
  final VoidCallback? onPressed;
  double? buttonWidth, buttonHeight, iconWidth, iconHeight;
  TextStyle? buttonTextStyle;
  Alignment? alignment;
  final SignupController controller = Get.put(SignupController());
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Align(
      alignment: alignment ?? Alignment.centerRight,
      child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.symmetric(
                horizontal: buttonWidth ?? width * 0.035,
                vertical: buttonHeight ?? height * 0.025),
            minimumSize: Size(0, 0),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            side: BorderSide(color: Colors.grey.withOpacity(0.4), width: 1.3),
          ),
          onPressed: onPressed,
          child:    Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (iconpath != null)
                SvgPicture.asset(
                  iconpath!,
                  width: iconWidth ?? width * 0.035,
                  height: iconHeight ?? height * 0.025,
                ),
              if (iconpath != null) SizedBox(width: width * 0.02),
              Text(
                title,
                style: buttonTextStyle ??
                    Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
    );
  }
}

class SideOutlineButtonWithProgressBar extends StatelessWidget {
  SideOutlineButtonWithProgressBar({
    super.key,
    this.buttonWidth,
    this.buttonHeight,
    this.buttonTextStyle,
    this.onPressed,
    this.alignment,
  });

  String? iconpath;
  final VoidCallback? onPressed;
  double? buttonWidth, buttonHeight;
  TextStyle? buttonTextStyle;
  Alignment? alignment;
  final SignupController controller = Get.put(SignupController());
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Align(
      alignment: alignment ?? Alignment.centerRight,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(
              horizontal: buttonWidth ?? width * 0.4,
              vertical: buttonHeight ?? height * 0.025),
          minimumSize: Size(0, 0),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          side: BorderSide(color: Colors.grey.withOpacity(0.4), width: 1.3),
        ),
        onPressed: onPressed,
        child:    CircularProgressIndicator()
      ),
    );
  }
}