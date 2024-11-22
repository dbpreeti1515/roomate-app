// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_rx/src/rx_types/rx_types.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
//
// import '../../../../theme/theme_helper.dart';
//
// Widget buildRadioSection({
//   required String title,
//   required List<String> options,
//   required RxString selectedValue,
//   required Function(String) onChanged,
// }) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       // Section title
//       Text(
//         title,
//         style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
//       ),
//       SizedBox(height: 8),
//
//       // Wrapping row of radio buttons
//       Wrap(
//         spacing: 8.0, // Space between each radio button
//         runSpacing: 4.0, // Space between lines if wrapped
//         children: options.map((option) {
//           return Obx(
//                 () => Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Radio<String>(
//                   value: option,
//                   groupValue: selectedValue.value,
//                   onChanged: (value) {
//                     onChanged(value!);
//                   },
//                 ),
//                 Text(
//                   option,
//                   style: theme.textTheme.bodyMedium,
//                 ),
//               ],
//             ),
//           );
//         }).toList(),
//       ),
//     ],
//   );
// }