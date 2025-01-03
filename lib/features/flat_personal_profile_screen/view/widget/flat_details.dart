// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
//
// import '../../../../data/models/overrall_model.dart';
// import '../../controller/flat_personal_profile_controller.dart';
//
// class FlatDetailsFP extends StatelessWidget {
//   final FlatPersonalProfileController controller;
//   final OverallModel likedProfileData;
//   final double screenWidth;
//
//   FlatDetailsFP({required this.controller,required this.likedProfileData, required this.screenWidth});
//
//   @override
//   Widget build(BuildContext context) {
//     controller.showFlatDetails.value  = likedProfileData.listYourFlat.flatDescription.length>70;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "${likedProfileData.listYourFlat.flatType} Flat",
//           style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//             fontSize: screenWidth * 0.049,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         Obx(() {
//           return Text(
//               controller.showFlatDetails.value ? likedProfileData.listYourFlat.flatDescription
//                 .substring(0, controller.isExpanded.value ? null : 10) +
//                 (controller.isExpanded.value ? "" : "...") : likedProfileData.listYourFlat.flatDescription ,
//             style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: screenWidth * 0.036, color: Colors.black54),
//           );
//         }),
//         Obx(() {
//           return controller.showFlatDetails.value ? GestureDetector(
//             onTap: controller.toggleExpanded,
//             child: Text(
//               controller.isExpanded.value ? "Read Less" : "Read More",
//               style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                 fontSize: screenWidth * 0.036,
//                 color: Theme.of(context).primaryColor,
//               ),
//             ),
//           ) : SizedBox();
//         }),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/overrall_model.dart';
import '../../controller/flat_personal_profile_controller.dart';

// updated by tushar

class FlatDetailsFP extends StatelessWidget {
  final FlatPersonalProfileController controller;
  final OverallModel likedProfileData;
  final double screenWidth;

  const FlatDetailsFP({
    super.key,
    required this.controller,
    required this.likedProfileData,
    required this.screenWidth,
  });

  @override
  Widget build(BuildContext context) {
    // commented by tushar
    // // Check if description length is greater than 70 characters
    // controller.showFlatDetails.value = likedProfileData.listYourFlat.flatDescription.length > 70;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Flat Type
        Text(
          "${likedProfileData.listYourFlat?.flatType} Flat",
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontSize: screenWidth * 0.049,
                fontWeight: FontWeight.w500,
              ),
        ),

        // Flat Description (with Read More/Read Less functionality)
        Obx(() {
          // -- Updated by Tushar
          final description = likedProfileData.listYourFlat?.flatDescription ?? "description not available";
          final isExpanded = controller.isExpanded.value;
          final shouldTruncate = description.length > 70 && !isExpanded;

          return Text(
            shouldTruncate ? "${description.substring(0, 70)}..." : description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: screenWidth * 0.036,
                  color: Colors.black54,
                ),
          );

          // -- commented code
          // return Text(
          //   // Only show Read More/Read Less if description is longer than 70 characters
          //   controller.showFlatDetails.value
          //       ? likedProfileData.listYourFlat.flatDescription
          //       .substring(0, controller.isExpanded.value ? null : 70) +
          //       (controller.isExpanded.value ? "" : "...")
          //       : likedProfileData.listYourFlat.flatDescription,
          //   style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          //     fontSize: screenWidth * 0.036,
          //     color: Colors.black54,
          //   ),
          // );
        }),

        // "Read More" / "Read Less" button
        Obx(() {
          return controller.showFlatDetails.value
              ? GestureDetector(
                  onTap: controller.toggleExpanded,
                  child: Text(
                    controller.isExpanded.value ? "Read Less" : "Read More",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: screenWidth * 0.036,
                          color: Theme.of(context).primaryColor,
                        ),
                  ),
                )
              : SizedBox();
        }),
      ],
    );
  }
}
