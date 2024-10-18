import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/explore_controller.dart';

class ExploreScreen extends StatelessWidget {
  final ExploreController controller = Get.put(ExploreController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leadingWidth: double.infinity,
        leading: Padding(
          padding:  EdgeInsets.only(left: 18.0, top: 30),
          child: Text(
            "Hi, ${controller.firstName.value}",
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.05, vertical: height * 0.02),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                    text: "Let's find your ideal ",
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
                    children: [
                      TextSpan(
                        text: "Roomie",
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.primaryColor,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.041),
                  child: Row(
                    children: [
                      Text(
                        'Filter',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 4),
                      SvgPicture.asset(
                        AppSvg.filter,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: height * 0.02),


          Obx(
            () => Container(
              width: width*0.88,
              height: height*0.71,
              padding: EdgeInsets.all(10),
              child: Stack(
                children: [
                  Container(
                    padding: EdgeInsets.all(1),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.3),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          offset: Offset(
                              0, 0), // Horizontal and vertical offset
                          blurRadius: 10, // Smoothness of shadow
                          spreadRadius: 06, // Spread of shadow
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        AppImage
                            .indian_girl, // Replace with the actual image
                        fit: BoxFit.cover,
                        height: height * 0.65,
                        width: double.infinity,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom:width*0.26,
                    left: width*0.03,
                    child: Column(
                      mainAxisAlignment : MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "${controller.profiles[0]['name']}, ${controller.profiles[0]['age']}",
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w500, color: Colors.white
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          controller.profiles[0]['location']
                                  ?.toString() ??
                              '', // Null-safe way
                          style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w400, color: Colors.white
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          controller.profiles[0]['details']
                                  ?.toString() ??
                              '', // Null-safe way
                          style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500, color: Colors.white
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          controller.profiles[0]['looking_for']
                                  ?.toString() ??
                              '', // Null-safe way
                          style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w400, color: Colors.white
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: width * 0.2,
                    right: width * 0.2,
                    bottom: width*0.00,
                    child: Row(
                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                      children: [
                        CircleAvatar(
                          radius: width * 0.08,
                          backgroundColor: Colors.white,
                          child:  Icon(Icons.close,
                              color: Colors.red, size: 32),
                        ),
                        CircleAvatar(
                          radius: width * 0.08,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.favorite,
                              color: Colors.pink, size: 32),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppSvg.explore),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppSvg.liked_users),
            label: 'Liked Users',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppSvg.messages),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppSvg.profile),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
