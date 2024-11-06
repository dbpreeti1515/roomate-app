import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../core/constant/app_svg.dart';

class GetInTouchScreen extends StatelessWidget {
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
              onTap: () {
                // Add email functionality
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: screenHeight * 0.02,horizontal: screenWidth*0.04),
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
                        AppSvg.email_black, // Replace with the actual email SVG icon
                        color: Colors.white,
                        height: screenHeight * 0.04,
                      ),
                    ),
                    SizedBox(width: screenWidth*0.005,),
                    Container(
                      width: screenWidth*0.0051,
                      height: screenHeight*0.051,
                      color: Colors.white,
                    ),
                    SizedBox(width: screenWidth*0.05,),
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
                          "info@roomies.com",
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
