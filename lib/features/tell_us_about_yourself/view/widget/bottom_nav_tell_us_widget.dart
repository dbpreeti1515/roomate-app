import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../core/snackBar/mySncakBar.dart';
import '../../../../theme/theme_helper.dart';

class BottomNavTellUsWidget extends StatelessWidget {
  const BottomNavTellUsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final controller = Get.put(TellMeAboutUrController());
    final isComplete = controller.isProfileComplete(); // ✅ Run outside builde
    return InkWell(
      onTap: () {
        // log('${controller.isProfileComplete()}------- ');
        // log('${controller.saveUserDataToFirebase(context).toString()}');
        isComplete && controller.selectedServiceTypes.value.isNotEmpty
            ? controller.saveUserDataToFirebase(context)
            :(){
          MySnackBar.showError(
              message: "Please Fill all the details", context: context);
          controller.validateFullName();//
          controller.validateBio();
        } ;
        // context.pushNamed(RouteConstants.upload_your_profile_picture_screen);
        // context.pushNamed(RouteConstants.list_your_flat_screen);
        // context.pushNamed(RouteConstants.room_preference_screen );

        // context.pushNamed(RouteConstants.custom_bottom_bar);
      },
      child: Container(
        color: Colors.white,
        height: height * 0.1,
        child: Container(
          margin: EdgeInsets.only(right: width * 0.05, bottom: width * 0.06),
          child: Align(
            alignment: Alignment.bottomRight,
            child: Obx(
              () => CircleAvatar(
                backgroundColor :
                    isComplete && controller.selectedServiceTypes.value.isNotEmpty ? theme.primaryColor : Colors.black87,
                radius: width * 0.06,
                child: controller.isSaving.value
                    ? const Padding(
                        padding: EdgeInsets.all(12.0),
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                      ),
              ),
            ),
          ),
        ),
      ),

      // child: Container(
      //   color: Colors.white,
      //   height: height * 0.08,
      //   child: Container(
      //     margin: EdgeInsets.only(right: width * 0.05, bottom: width * 0.02),
      //     child: Align(
      //       alignment: Alignment.bottomRight,
      //       child:  CircleAvatar(
      //         backgroundColor: Colors.black87.withOpacity(0.6),
      //         radius: width * 0.06,
      //         child: controller.isSaved.value ?  const Padding(
      //           padding: EdgeInsets.all(12.0),
      //           child: CircularProgressIndicator(color : Colors.white,strokeWidth: 2,),
      //         ): const Icon(Icons.arrow_forward_ios, color: Colors.white) ,
      //       ),
      //     ),
      //   ),
      // ),
    );
  }
}

// onTap: ()  {
//         // log('${controller.isProfileComplete()}------- ');
//         // log('${controller.saveUserDataToFirebase(context).toString()}');
//         controller.isProfileComplete()
//             ?  controller.saveUserDataToFirebase(context)
//             : MySnackBar.showError(
//                 message: "Please Fill all the details", context: context);
//         // context.pushNamed(RouteConstants.upload_your_profile_picture_screen);
//         // context.pushNamed(RouteConstants.list_your_flat_screen);
//         // context.pushNamed(RouteConstants.room_preference_screen );

//         // context.pushNamed(RouteConstants.custom_bottom_bar);

//       },
