//
// // Helper method to build the age range section
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import '../../../../theme/theme_helper.dart';
//
// Widget buildAgeRangeRoomieSection(BuildContext context) {
//   final width = MediaQuery.of(context).size.width;
//   final height = MediaQuery.of(context).size.height;
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(
//         'Preferred age :',
//         style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
//       ),
//       SizedBox(height: 8),
//       Row(
//         children: [
//           // TextFormField for minimum age
//           Container(
//             width: width*0.11, // Set a fixed width to make it small
//             height: height*0.0451, // Set a fixed width to make it small
//             child: TextFormField(
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(
//                 hintText: '20',
//                 hintStyle: theme.textTheme.bodyLarge?.copyWith(
//                     color: Colors.grey,
//                     fontWeight: FontWeight.w500
//                 ),
//                 contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//                 border: OutlineInputBorder(),
//               ),
//             ),
//           ),
//           SizedBox(width: 8),
//
//           // 'Years' text
//           Text('Years', style: theme.textTheme.bodyMedium?.copyWith(
//               fontWeight: FontWeight.w500
//           )
//           ),
//
//           SizedBox(width: 8),
//
//           // 'to' text
//           Text('to', style: Theme.of(context).textTheme.bodyMedium),
//
//           SizedBox(width: 8),
//
//           // TextFormField for maximum age
//           Container(
//             width: width*0.11, // Set a fixed width to make it small
//             height: height*0.0451, // Set a fixed width to make it small
//             child: TextFormField(
//               keyboardType: TextInputType.number,
//               decoration:  InputDecoration(
//                 hintText: '45',
//                 hintStyle: theme.textTheme.bodyLarge?.copyWith(
//                   color: Colors.grey,
//                 ),
//                 contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//                 border: OutlineInputBorder(),
//               ),
//             ),
//           ),
//           SizedBox(width: 8),
//
//           // 'Years' text after the second TextFormField
//           Text('Years', style: theme.textTheme.bodyMedium?.copyWith(
//               fontWeight: FontWeight.w500
//           )),
//         ],
//       ),
//     ],
//   );
// }