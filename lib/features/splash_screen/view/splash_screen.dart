import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/constant/app_sizer.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/core/network/network_manager.dart';
import '../../../theme/theme_helper.dart';
import '../controller/splash_screen_controller.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});
  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    Get.put(NetworkManager());
    AppRes.init(context);
    final GoRouter router = GoRouter.of(context);
    controller.manageSession(router);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              AppSvg.app_icon,
              width: 120,
              height: 120,
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              'RoomEase',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: theme.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//SvgPicture.asset(AppSvg.app_icon,width: 120,height: 120,)
