import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/route_constant.dart';

class BottomNavTellUsWidget extends StatelessWidget {
  final double width;
  final double height;

  BottomNavTellUsWidget({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(RouteConstants.upload_your_profile_picture_screen);
      },
      child: Container(
        color: Colors.white,
        height: height * 0.08,
        child: Container(
          margin: EdgeInsets.only(right: width * 0.05, bottom: width * 0.02),
          child: Align(
            alignment: Alignment.bottomRight,
            child: CircleAvatar(
              backgroundColor: Colors.black87.withOpacity(0.6),
              radius: width * 0.06,
              child: Icon(Icons.arrow_forward_ios, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
