// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
//
//
// import '../../../theme/theme_helper.dart';
// import '../../common/common_widget.dart';
// import '../../constant/app_colors.dart';
// import '../../constant/app_svg.dart';
// import '../buttons/sideOutlineButton.dart';
// import '../text/card_heading_value.dart';
// class ActiveJobCard extends StatelessWidget {
//    ActiveJobCard({
//     super.key, required this.title,
//      required this.price,
//      required this.schedule, required this.location,
//      this.isCancelCompletedJobs,
//      this.onCancelPressed,
//      this.onCompletedPressed,
//      this.onCardPressed,
//
//
//   });
//
//
//   final String title;
//   final double price;
//   final String schedule;
//   final String location;
//    bool? isCancelCompletedJobs;
//    VoidCallback? onCompletedPressed;
//    VoidCallback? onCancelPressed;
//    VoidCallback? onCardPressed;
//
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return InkWell(
//       onTap:onCardPressed?? () {
//         //Get.to(() => ServiceListScreen());
//         print('Job clicked');
//       },
//       child: Container(
//         margin: EdgeInsets.symmetric(
//           horizontal: width * 0.045,
//           vertical: height * 0.01,
//         ),
//         padding: EdgeInsets.symmetric(
//           horizontal: width * 0.03,
//           vertical: height * 0.015,
//         ),
//         decoration: BoxDecoration(
//           boxShadow: const [
//             BoxShadow(
//               color: Colors.white60,
//               blurRadius: 1,
//               spreadRadius: 0.5,
//               offset: Offset(0, 0),
//             )
//           ],
//           border: Border.all(
//             color: AppColor.lightGrey,
//             width: 1,
//           ),
//           borderRadius: BorderRadius.circular(15),
//           color: Colors.white70,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox (
//                   width: width * 0.65,
//                   child: Text(
//                     title,
//                     style: theme.textTheme.titleMedium?.copyWith(
//                       fontWeight: FontWeight.w600,
//                       fontFamily: 'Roboto',
//                     ),
//                     maxLines: 2,
//                   ),
//                 ),
//                 Text(
//                   '€${price.toStringAsFixed(2)}',
//                   style: theme.textTheme.titleMedium?.copyWith(
//                     fontWeight: FontWeight.w400,
//                     color: theme.primaryColor,
//                     fontFamily: 'Roboto',
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: height * 0.015),
//             CardHeadingValue(
//                 value: schedule, heading: 'Schedule :'),
//             SizedBox(height: height * 0.005),
//             CardHeadingValue(
//                 value: location, heading: 'Location :'),
//             if(isCancelCompletedJobs==true)
//             SizedBox(height: height * 0.015),
//             if(isCancelCompletedJobs==true)
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//
//                 SideOutlineButton(
//                   onPressed: onCancelPressed,
//                   iconpath: AppSvg.cancel,
//                   title: 'Cancel job',
//                   buttonHeight: height * 0.027,
//                   buttonWidth: width * 0.03,
//                   iconHeight: 20,
//                   iconWidth: 20,
//                 ),
//                 CW.commonElevatedButton(
//                     borderRadius: 6,
//                     // width: width * 0.13,
//                     height: height * 0.042,
//                     onPressed: onCompletedPressed??(){
//
//                     },
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         SvgPicture.asset(
//                           AppSvg.check,
//                           width: width * 0.05,
//                         ),
//                         SizedBox(width: width * 0.025),
//                         Text(
//                           'Job completed',
//                           style: theme.textTheme.bodyMedium?.copyWith(
//                             color: Colors.white,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ],
//                     )),
//               ],
//             ),
//             SizedBox(height: height * 0.001),
//
//           ],
//         ),
//       ),
//     );
//   }
// }