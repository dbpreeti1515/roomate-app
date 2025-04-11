import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:roomate/features/sign_up/controller/signup_controller.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

// class SideOutlineButton extends StatelessWidget {
//   SideOutlineButton({
//     super.key,
//     required this.title,
//     this.iconpath,
//     this.buttonWidth,
//     this.buttonHeight,
//     this.iconWidth,
//     this.iconHeight,
//     this.buttonTextStyle,
//     this.onPressed,
//     this.alignment,
//   });
//
//   final String title;
//   String? iconpath;
//   final VoidCallback? onPressed;
//   double? buttonWidth, buttonHeight, iconWidth, iconHeight;
//   TextStyle? buttonTextStyle;
//   Alignment? alignment;
//   final SignupController controller = Get.put(SignupController());
//   @override
//   Widget build(BuildContext context) {
//      // const _appleIconSizeScale = 28 / 44;
//
//     final width = MediaQuery.sizeOf(context).width;
//     final height = MediaQuery.sizeOf(context).height;
//
//      // var buttonHeight1 = _appleIconSizeScale * height + 2;
//
//     return Align(
//       alignment: alignment ?? Alignment.centerRight,
//       child: OutlinedButton(
//         style: OutlinedButton.styleFrom(
//           padding: EdgeInsets.symmetric(
//             horizontal: buttonWidth ?? width * 0.040,
//             vertical: buttonHeight ?? height * 0.020,
//           ),
//           minimumSize: Size(0, 0),
//           tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//           side: BorderSide(color: Colors.grey.withOpacity(0.4), width: 1.3),
//         ),
//         onPressed: onPressed,
//         child: Row(
//           children: [
//             if (iconpath != null)
//               SvgPicture.asset(
//                 iconpath!,
//                 width: iconWidth ?? width * 0.035,
//                 height: iconHeight ?? height * 0.025,
//               ),
//             if (iconpath != null) SizedBox(width: width * 0.02),
//             Text(
//               title,
//               style: buttonTextStyle ??
//                   Theme.of(context).textTheme.bodyMedium?.copyWith(
//                         color: Colors.black,
//                         fontWeight: FontWeight.w600,
//                       ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


class SideOutlineButton extends StatelessWidget {
  SideOutlineButton({
    super.key,
    required this.title,
    this.iconpath,
    this.buttonWidth,
    this.buttonHeight,
    // this.iconWidth,
    // this.iconHeight,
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

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Align(
      alignment: alignment ?? Alignment.center,
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: width*0.045),
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(

            // padding: EdgeInsets.symmetric(
            //   horizontal: buttonWidth ?? width * 0.01, // Button's horizontal padding
            //   vertical: buttonHeight ?? height * 0.02, // Button's vertical padding
            // ),
            minimumSize: Size.fromHeight(height*0.078), // Button's full width
            // tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            side: BorderSide(color: Colors.grey.withOpacity(0.4), width: 1.3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10), // Rounded corners for the button
            ),
          ),
          onPressed: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center, // Center the content
            children: [
              if (iconpath != null)
                SvgPicture.asset(
                  iconpath!,
                  width: iconWidth ?? width * 0.05, // Icon width
                  height: iconHeight ?? height * 0.02, // Icon height
                ),
              if (iconpath != null) SizedBox(width: width * 0.03), // Space between icon and text
              Text(
                title,
                style: buttonTextStyle ??
                    Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: 16, // Font size for the text
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



class SideOutlineButtonForApple extends StatelessWidget {
  SideOutlineButtonForApple({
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
           backgroundColor: Colors.black,
          padding: EdgeInsets.symmetric(
            horizontal: buttonWidth ?? width * 0.040,
            vertical: buttonHeight ?? height * 0.020,
          ),
          minimumSize: Size(0, 0),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          side: BorderSide(color: Colors.black.withOpacity(0.4), width: 1.3),
        ),
        onPressed: onPressed,
        child: Row(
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
                    color: Colors.white,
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
          child: CircularProgressIndicator()),
    );
  }
}


class AppleSignInButton extends StatelessWidget {
  //add ontap parameter
  final VoidCallback? onPressed;
  AppleSignInButton({
    super.key,
    this.onPressed,
  });
  @override
  Widget build(BuildContext context) {
    // Obtain the screen width using MediaQuery
    double screenWidth = MediaQuery.of(context).size.width;

    return Center(
      child: Container(
        width: screenWidth * 0.8, // Set the width to 80% of the screen width
        height: 44.0, // Standard height for the button
        decoration: BoxDecoration(
          color: Colors.black, // Button background color
          borderRadius: BorderRadius.circular(8.0), // Rounded corners
        ),
        child: SignInWithAppleButton(
          onPressed: () async {
            if(onPressed != null ){
              onPressed!();
            }
          },

          style: SignInWithAppleButtonStyle.black, // Black button style
          borderRadius: BorderRadius.circular(8.0), // Consistent border radius
        ),
      ),
    );
  }
}

class AppleSignUpButton extends StatelessWidget {
  //add ontap parameter
  final VoidCallback? onPressed;
  AppleSignUpButton({
    super.key,
    this.onPressed,
  });
  @override
  Widget build(BuildContext context) {
    // Obtain the screen width using MediaQuery
    double screenWidth = MediaQuery.of(context).size.width;

    return Center(
      child: Container(
        width: screenWidth * 0.8, // Set the width to 80% of the screen width
        height: 44.0, // Standard height for the button
        decoration: BoxDecoration(
          color: Colors.black, // Button background color
          borderRadius: BorderRadius.circular(8.0), // Rounded corners
        ),
        child: SignInWithAppleButton(
          onPressed: () async {
            if(onPressed != null ){
              onPressed!();
            }
          },
          text: 'Sign up with Apple',
          style: SignInWithAppleButtonStyle.black, // Black button style
          borderRadius: BorderRadius.circular(8.0), // Consistent border radius
        ),
      ),
    );
  }
}


