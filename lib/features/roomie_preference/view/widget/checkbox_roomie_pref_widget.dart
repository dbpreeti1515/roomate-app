// // Helper method to build checkbox sections
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_rx/src/rx_types/rx_types.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
//
// import '../../../../theme/theme_helper.dart';
//
// // Helper method to build checkbox sections
// Widget buildCheckboxSection({
//   required BuildContext context,
//   required String title,
//   required List<String> options,
//   required RxList<String> selectedValues,
//   required Function(String) onChanged,
// }) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(title, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
//       SizedBox(height: 8),
//       // Constrain the Row or List to avoid infinite width
//       SizedBox(
//         width: double.infinity,
//         child: Wrap(
//           alignment: WrapAlignment.start,
//           children: options.map((option) {
//             return Obx(() => SizedBox(
//               width: MediaQuery.of(context).size.width * 0.3,
//               child: CheckboxListTile(
//                 contentPadding: EdgeInsets.zero,
//                 dense: true,
//                 materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                 controlAffinity: ListTileControlAffinity.leading, // Align the checkbox next to the text
//                 title: Text(option, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),),
//                 value: selectedValues.contains(option),
//                 checkColor: Colors.white,
//                 onChanged: (bool? value) {
//                   if (value == true) {
//                     onChanged(option);
//                   } else {
//                     selectedValues.remove(option);
//                   }
//                 },
//               ),
//             ));
//           }).toList(),
//         ),
//       ),
//     ],
//   );
// }
//
// // Helper method to build the age range section
//   Widget buildAgeRangeSection(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           'Preferred age :',
//           style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
//         ),
//         SizedBox(height: 8),
//         Row(
//           children: [
//             // TextFormField for minimum age
//             Container(
//               width: width*0.11, // Set a fixed width to make it small
//               height: height*0.0451, // Set a fixed width to make it small
//               child: TextFormField(
//                 keyboardType: TextInputType.number,
//                 decoration: InputDecoration(
//                   hintText: '20',
//                   hintStyle: theme.textTheme.bodyLarge?.copyWith(
//                     color: Colors.grey,
//                     fontWeight: FontWeight.w500
//                   ),
//                   contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//             ),
//             SizedBox(width: 8),
//
//             // 'Years' text
//             Text('Years', style: theme.textTheme.bodyMedium?.copyWith(
//                 fontWeight: FontWeight.w500
//             )
//             ),
//
//             SizedBox(width: 8),
//
//             // 'to' text
//             Text('to', style: Theme.of(context).textTheme.bodyMedium),
//
//             SizedBox(width: 8),
//
//             // TextFormField for maximum age
//             Container(
//               width: width*0.11, // Set a fixed width to make it small
//               height: height*0.0451, // Set a fixed width to make it small
//               child: TextFormField(
//                 keyboardType: TextInputType.number,
//                 decoration:  InputDecoration(
//                   hintText: '45',
//                   hintStyle: theme.textTheme.bodyLarge?.copyWith(
//                     color: Colors.grey,
//                   ),
//                   contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//             ),
//             SizedBox(width: 8),
//
//             // 'Years' text after the second TextFormField
//             Text('Years', style: theme.textTheme.bodyMedium?.copyWith(
//                 fontWeight: FontWeight.w500
//             )),
//           ],
//         ),
//       ],
//     );
//   }