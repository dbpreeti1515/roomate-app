import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:url_launcher/url_launcher.dart'; // Import the url_launcher package

import '../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../core/constant/app_svg.dart';

class GetInTouchScreen extends StatelessWidget {
  // Function to launch the email app
  Future<void> sendEmail(BuildContext context) async {
    const String email = 'support@roomease.co.in';
    final String subject = Uri.encodeComponent('Help & Support Request');
    final String body = Uri.encodeComponent('Hello, I need assistance with...');
    final Uri emailUri = Uri.parse('mailto:$email?subject=$subject&body=$body');
    try {
      await launchUrl(emailUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      // Catch any other errors
      MySnackBar.showError(message: "An error occurred: $e", context: context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(screenHeight * 0.095),
        child: Column(
          children: [
            InnerAppBar(
              arrowColor: Colors.black,
              title: 'Get In Touch',
              isBack: true,
              centerTitle: true,
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: screenHeight * 0.01),
            Text(
              "We value your feedback, inquiries, and suggestions. Our team is here to assist you.",
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: screenWidth * 0.041,
                color: Colors.black.withOpacity(0.8),
              ),
            ),
            SizedBox(height: screenHeight * 0.04),
            SvgPicture.asset(
              AppSvg.get_in_touch,
              height: screenHeight * 0.35,
            ),
            SizedBox(height: screenHeight * 0.05),
            GestureDetector(
              onTap: () => sendEmail(context), // Call the email function on tap
              child: Container(
                padding: EdgeInsets.symmetric(
                    vertical: screenHeight * 0.02,
                    horizontal: screenWidth * 0.04),
                decoration: BoxDecoration(
                  color: theme.primaryColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(right: screenWidth * 0.04),
                      child: SvgPicture.asset(
                        AppSvg
                            .email_black, // Replace with the actual email SVG icon
                        color: Colors.white,
                        height: screenHeight * 0.04,
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.005),
                    Container(
                      width: screenWidth * 0.0051,
                      height: screenHeight * 0.051,
                      color: Colors.white,
                    ),
                    SizedBox(width: screenWidth * 0.05),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Email us",
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.045,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "support@roomease.co.in",
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: Colors.white,
                            fontSize: screenWidth * 0.038,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
