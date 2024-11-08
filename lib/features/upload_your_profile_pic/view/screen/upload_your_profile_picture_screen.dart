import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/constant/app_images.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/my_choice_clip.dart';
import 'package:roomate/theme/theme_helper.dart';
import '../../../../core/components/appbar/inner_app_bar.dart';

class UploadYourProfilePictureScreen extends StatelessWidget {
  // final UploadYourProfilePictureController controller = Get.put(UploadYourProfilePictureController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(

        children: [
          SizedBox(
            height: height*0.02,
          ),
          InnerAppBar2Liner(
            arrowColor: Colors.black,
            title: 'Upload Your Profile Picture',
            isBack: true,
            centerTitle: true,
            onTap: () => Navigator.pop(context),
            heightPadding: height*0.03,
            widthPadding: width*0.08,
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: height * 0.02),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.1),
                  child: const Text(
                    'Make your profile more engaging with a picture.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.04),

                // Profile Picture Circle Avatar
                Stack(
                  alignment: Alignment.center, // Ensure the image is centered
                  children: [
                    // Outer padding and CircleAvatar container
                    Padding(
                      padding: EdgeInsets.all(8.0), // Adjust the padding as needed
                      child: CircleAvatar(
                        backgroundColor: Colors.grey.withOpacity(0.1), // Background color for the avatar
                        radius: width * 0.28, // Adjust the size of the avatar
                        child: ClipOval(
                          child: Padding(
                            padding: const EdgeInsets.all(30.0),
                            child: Image.asset(
                              AppImage.user, // Use your actual asset image here
                              width: width * 0.56, // Adjust width to match the avatar size
                              height: width * 0.56, // Adjust height to match the avatar size
                              fit: BoxFit.cover, // Ensures the image fits properly within the circle
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Positioned Edit Icon at the bottom right
                    Positioned(
                      bottom: 8, // Adjust the position relative to the image
                      right: 8,  // Adjust the position relative to the image
                      child: Material(
                        elevation: 1,
                        shape: CircleBorder(),
                        shadowColor: Colors.black,
                        child: CircleAvatar(
                          backgroundColor:Colors.white,
                          radius: width * 0.08,
                          child: Icon(
                            Icons.edit,
                            color: Colors.black87,
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: height * 0.02),

                // Upload Button
                Container(
                  margin: EdgeInsets.symmetric(horizontal: width *0.05),
                  child: ElevatedButton(

                    onPressed: () {
                      // Handle upload logic here
                    },
                    child: Padding(
                        padding: EdgeInsets.symmetric(vertical: width * 0.04),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(AppSvg.upload_icon),
                          SizedBox(width: width*0.05,),
                          Text(
                            'Upload from Device',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,

                            ),
                          ),
                        ],
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white, // Background color
                      side: BorderSide(color: Colors.grey.shade300),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: InkWell(
        onTap: () {
          context.pushNamed(RouteConstants.lifestyle_fit_screen);
        },
        child: Container(
          color: Colors.white,
          height: height * 0.1,
          child: Container(
            margin: EdgeInsets.only(right: width * 0.05, bottom: width * 0.06),
            child: Align(
              alignment: Alignment.bottomRight,
              child: CircleAvatar(
                backgroundColor: theme.primaryColor,
                radius: width * 0.06,
                child:  Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
