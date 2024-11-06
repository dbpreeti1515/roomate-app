import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:roomate/theme/theme_helper.dart';
import '../../../../core/constant/app_svg.dart';

class InstagramController extends GetxController {
  var isVerified = false.obs;

  void connectInstagram(BuildContext context) {
    isVerified.value = true;
    showBottomSheet(context);
  }

  void disconnectInstagram() {
    isVerified.value = false;
  }

  void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Congratulations!",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      foreground: Paint()
                        ..shader = LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.purple,
                            Colors.pink,
                            Colors.orange,
                          ],
                        ).createShader(Rect.fromLTWH(0, 0, 200, 70)),
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.celebration, color: Colors.red, size: 24),
                ],
              ),
              SizedBox(height: 8),
               Text(
                "Your profile is now verified with Instagram.",
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 16, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              SvgPicture.asset(
                AppSvg.instagram,
                width: 80,
                height: 80,
              ),
            ],
          ),
        );
      },
    );
  }
}
