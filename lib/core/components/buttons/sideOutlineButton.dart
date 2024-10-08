import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../image/custom_image_view.dart';
import '../../../theme/theme_helper.dart';
class SideOutlineButton extends StatelessWidget {



   SideOutlineButton({
    super.key, required this.title,  this.iconpath,
     this.buttonWidth, this.buttonHeight, this.iconWidth, this.iconHeight,
     this.buttonTextStyle, this.onPressed,this.alignment

  });

  final String title;
   String? iconpath ;
   final VoidCallback? onPressed;
   double? buttonWidth,buttonHeight,iconWidth,iconHeight;
   TextStyle? buttonTextStyle;
   Alignment? alignment;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Align(
      alignment: alignment??Alignment.centerRight,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(
              horizontal: buttonWidth??width * 0.035,
              vertical: buttonHeight??height * 0.025), // Adjust padding as needed
          minimumSize: Size(0, 0), // Ensure there's no fixed minimum size
          tapTargetSize: MaterialTapTargetSize.shrinkWrap, // Removes extra padding around the button
          side:  BorderSide(color: Colors.grey.withOpacity(0.4),width: 1.3), // Optional: border color
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          mainAxisSize: MainAxisSize.min, // This ensures the button adjusts to the content size
          children: [
            if (iconpath!=null)
              SvgPicture.asset(
                iconpath??'',
                width: iconWidth??width * 0.035,
                height: iconHeight??height * 0.025,
              ),
            if(iconpath!=null)
            SizedBox(width: width * 0.02),
            Text(
              title,
              style:buttonTextStyle?? theme.textTheme.bodyMedium?.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      )
      ,
    );
  }
}