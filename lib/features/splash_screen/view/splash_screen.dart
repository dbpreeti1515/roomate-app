import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/core/network/network_manager.dart';

import '../../signup_contact/controller/signup_contact_controller.dart';
import '../controller/splash_screen_controller.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});
  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    Get.put(NetworkManager());
    final GoRouter router = GoRouter.of(context);
    controller.manageSession(router);
    return Scaffold(
      body: Center(
          child: Image.asset(
        'assets/lottie/splash_gif.gif',
            width: double.infinity,
            height: double.infinity,
            fit : BoxFit.cover,
      )),
    );

  }
}

//SvgPicture.asset(AppSvg.app_icon,width: 120,height: 120,)
