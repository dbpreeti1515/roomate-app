import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:roomate/core/constant/app_colors.dart';
import 'package:roomate/data/data%20sources/local/app_local_storage.dart';
import 'package:roomate/data/services/location_rk/address_pickup_screen.dart';
import 'package:roomate/features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/text_form_field.dart';

import '../../../../core/constant/app_svg.dart';
import '../../../../data/services/location/location_service.dart';
import '../../../../theme/theme_helper.dart';
import '../../../profile_multi_screen/profile_details/controller/profile_detail_controller.dart';

class LocationsFieldTellUsWidget extends StatelessWidget {
  const LocationsFieldTellUsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    TellMeAboutUrController controller = Get.put(TellMeAboutUrController());
    final width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text('Location : ',
            style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500, fontSize: width * 0.041)),
        const SizedBox(height: 8),
        Obx(() {
          if (controller.isLoading.value) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          return buildTextContainerWithPrefix(
            hintText: 'Location',
            context: context,
            svgIcon: AppSvg.location_circle,
          );
        }),
      ],
    );
  }

  Widget buildTextContainerWithPrefix({
    required String hintText,
    required BuildContext context,
    required String svgIcon,
    // required TellMeAboutUrController controller,
    TextStyle? style,
    Color? colorHeading,
    Color? colorHint,
  }) {
    final controller = TellMeAboutUrController.instance;
    log('------------qq ------ ${controller.location.value}');
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.02,
        vertical: height * 0.01,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Padding(
            padding: EdgeInsets.only(right: width * 0.02),
            child: SvgPicture.asset(
              svgIcon,
              width: width * 0.05,
              height: width * 0.05,
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () async {
                // Map<String, String> map = await LocationService.getCurrentLocation(context);
                // String locality = map['locality'] ?? "Unknown" ;
                // String city = map['city'] ?? "Unknown";
                // String error = map['error'] ?? "error";
                //
                //
                // Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.low);
                // print(position.latitude);
                // print(position.longitude);
                // String latitude = position.latitude.toString() ?? "Unknown";
                // String longitude = position.longitude.toString() ?? "Unknown";
                //
                //
                // // print("___________________________");
                // // print("${position.latitude}  ${position.longitude}");
                // // print("___________________________");
                // // print("$city  $locality");
                //
                // if(controller.location.value != 'Location'){
                //
                // }else{
                //   controller.location.value = "$locality $city" ;
                //   controller.latitude.value = latitude ;
                //   controller.longitude.value = longitude ;
                // }

                controller.isLoading.value = true;

                final String? newLocation = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AddressPickupScreen(
                      selectedAddress: controller.location.value,
                    ),
                  ),
                );

                // Update location when returning from the address picker
                if (newLocation != null) {
                  controller.location.value = newLocation;
                }

                controller.isLoading.value = false;

                // commented
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => AddressPickupScreen(
                //       selectedAddress: '',
                //     ),
                //   ),
                // );
              },
              child: Obx(
                () => Text(
                  controller.location.value,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: controller.location.value.isNotEmpty
                            ? Colors.black
                            : AppColor.grey,
                      ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BuildTextContainerWithPrefix extends StatelessWidget {
  const BuildTextContainerWithPrefix({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

// class LocationsFieldProfileWidget extends StatelessWidget {
//   ProfileDetailController controller = Get.put(ProfileDetailController());
//
//   @override
//   Widget build(BuildContext context) {
//
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//     String locality = '';
//     String city = '';
//
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         SizedBox(height: 16),
//         Text(
//             'Location : ',
//             style: theme.textTheme.bodyLarge?.copyWith(
//                 fontWeight: FontWeight.w500,
//                 fontSize: width*0.041
//             )     ),
//         const SizedBox(height: 8),
//         buildTextContainerWithPrefix(
//           hintText: 'Location',
//           context: context,
//           svgIcon: AppSvg.location_circle,
//           locationText: 'Location',
//         ),
//       ],
//     );
//   }
//   //
//   // Widget buildTextContainerWithPrefix({
//   //   required String hintText,
//   //   required BuildContext context,
//   //   required String locationText,
//   //   required String svgIcon,
//   //   TextStyle? style,
//   //   Color? colorHeading,
//   //   Color? colorHint,
//   // }) {
//   //
//   //   final width = MediaQuery.of(context).size.width;
//   //   final height = MediaQuery.of(context).size.height;
//   //
//   //   return Container(
//   //     padding: EdgeInsets.symmetric(
//   //       horizontal: width * 0.02,
//   //       vertical: height * 0.01,
//   //     ),
//   //     decoration: BoxDecoration(
//   //       border: Border.all(color: Colors.grey.shade400, width: 1),
//   //       borderRadius: BorderRadius.circular(8),
//   //     ),
//   //     child: Row(
//   //       children: [
//   //         Padding(
//   //           padding: EdgeInsets.only(right: width * 0.02),
//   //           child: SvgPicture.asset(
//   //             svgIcon,
//   //             width: width * 0.05,
//   //             height: width * 0.05,
//   //           ),
//   //         ),
//   //         Obx(
//   //               ()=> Expanded(
//   //             child: InkWell(
//   //               onTap: () async {
//   //
//   //                 Map<String, String> map = await LocationService.getCurrentLocation(context);
//   //                 String locality = map['locality'] ?? "Unknown" ;
//   //                 String city = map['city'] ?? "Unknown";
//   //                 String error = map['error'] ?? "error";
//   //
//   //
//   //                 Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.low);
//   //                 print(position.latitude);
//   //                 print(position.longitude);
//   //                 String latitude = position.latitude.toString() ?? "Unknown";
//   //                 String longitude = position.longitude.toString() ?? "Unknown";
//   //
//   //
//   //                 // print("___________________________");
//   //                 // print("${position.latitude}  ${position.longitude}");
//   //                 // print("___________________________");
//   //                 // print("$city  $locality");
//   //
//   //                 if(controller.location.value != 'Location'){
//   //
//   //                 }else{
//   //                   controller.location.value = "$locality $city" ;
//   //                   controller.latitude.value = latitude ;
//   //                   controller.longitude.value = longitude ;
//   //                 }
//   //
//   //               },
//   //               child: Text(
//   //                 controller.location.value.isNotEmpty ? controller.location.value : hintText,
//   //                 style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//   //                   color: locationText.isNotEmpty ? Colors.black : AppColor.grey,
//   //                 ),
//   //               ),
//   //             ),
//   //           ),
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }
// }
