import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../../core/constant/app_svg.dart';
import '../../controller/instagram_verification_controller.dart';

class InstagramVerificationScreen extends StatelessWidget {
  final InstagramController controller = Get.put(InstagramController());

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(screenHeight * 0.08),
        child: AppBar(
          title: const Text(
            'Instagram Verification',
            style: TextStyle(color: Colors.black),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          elevation: 0,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Text(
              'Connect your Instagram to verify your profile.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
            SizedBox(height: screenHeight * 0.12),
            SvgPicture.asset(
              AppSvg.instagram, // Use your Instagram icon here
              width: 120,
              height: 120,
            ),
            SizedBox(height: screenHeight * 0.12),
            // Connect/Verified button with gradient and reactive state
            Obx(() {
              return GestureDetector(
                onTap: () {
                  if (controller.isVerified.value) {
                    controller.disconnectInstagram();
                  } else {
                    controller.connectInstagram(context); // Pass context here
                  }
                },
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: instaLinearGradient(),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      controller.isVerified.value ? 'Instagram Verified' : 'Connect Instagram',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              );
            }),
            SizedBox(height: 16),
            // Disconnect/Skip button with gradient border and reactive state
            Obx(() {
              return GestureDetector(
                onTap: () {
                  if (controller.isVerified.value) {
                    controller.disconnectInstagram();
                  }
                },
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    gradient: instaLinearGradient(),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(2.0), // Adjust padding to control border thickness
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: ShaderMask(
                          shaderCallback: (Rect bounds) {
                            return instaLinearGradient().createShader(bounds);
                          },
                          child: Text(
                            controller.isVerified.value ? 'Disconnect Instagram' : 'Skip for now',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  LinearGradient instaLinearGradient() {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Colors.purple,
        Colors.pink,
        Colors.orange,
      ],
    );
  }
}
