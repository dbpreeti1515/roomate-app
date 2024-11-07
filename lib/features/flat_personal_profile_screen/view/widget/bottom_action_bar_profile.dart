import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constant/app_svg.dart';

class BottomActionBarProfile extends StatelessWidget {
  final double screenWidth;
  final double screenHeight;

  BottomActionBarProfile({required this.screenWidth, required this.screenHeight});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: screenHeight * 0.01),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Material(
            elevation: 6,
            shape: CircleBorder(),
            shadowColor: Colors.grey.withOpacity(0.5),
            child: CircleAvatar(
              radius: screenWidth * 0.08,
              backgroundColor: Colors.white,
              child: Icon(Icons.close, color: Colors.red, size: 40),
            ),
          ),
          SizedBox(width: screenWidth * 0.1),
          Material(
            elevation: 6,
            shape: CircleBorder(),
            shadowColor: Colors.grey.withOpacity(0.5),
            child: CircleAvatar(
              radius: screenWidth * 0.08,
              backgroundColor: Colors.white,
              child: SvgPicture.asset(AppSvg.heart_shine, width: 30, height: 30),
            ),
          ),
        ],
      ),
    );
  }
}
