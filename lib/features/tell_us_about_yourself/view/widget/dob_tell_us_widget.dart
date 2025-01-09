import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:roomate/features/profile_multi_screen/profile_details/controller/profile_detail_controller.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/tell_us_about_ur_controller.dart';
import 'text_form_field.dart';

// class DobTellUsWidget extends StatefulWidget {
//   final double width;
//   const DobTellUsWidget({required this.width, Key? key}) : super(key: key);
//
//   @override
//   _DobTellUsWidgetState createState() => _DobTellUsWidgetState();
// }
//
// class _DobTellUsWidgetState extends State<DobTellUsWidget> {
//   final TextEditingController _dayController = TextEditingController();
//   final TextEditingController _monthController = TextEditingController();
//   final TextEditingController _yearController = TextEditingController();
//
//   final FocusNode _dayFocusNode = FocusNode();
//   final FocusNode _monthFocusNode = FocusNode();
//   final FocusNode _yearFocusNode = FocusNode();
//
//   @override
//   void initState() {
//     super.initState();
//     _dayController.addListener(_onDayChanged);
//     _monthController.addListener(_onMonthChanged);
//   }
//
//   @override
//   void dispose() {
//     _dayController.dispose();
//     _monthController.dispose();
//     _yearController.dispose();
//     _dayFocusNode.dispose();
//     _monthFocusNode.dispose();
//     _yearFocusNode.dispose();
//     super.dispose();
//   }
//
//   void _onDayChanged() {
//     if (_dayController.text.length == 2) {
//       FocusScope.of(context).requestFocus(_monthFocusNode);
//     }
//   }
//
//   void _onMonthChanged() {
//     if (_monthController.text.length == 2) {
//       FocusScope.of(context).requestFocus(_yearFocusNode);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         SizedBox(height: 16),
//         Text(
//           'Date Of Birth : ',
//           style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
//         ),
//         SizedBox(height: 8),
//         Row(
//           children: [
//             TextFormFieldWithContainer.buildTextFieldDayMonthYear(
//               label: "Day",
//               hintText: "DD",
//               isKeyboardNum: true,
//               context: context,
//               controller: _dayController,
//               focusNode: _dayFocusNode,
//               screenSize: widget.width * 0.125,
//               maxLength: 2,
//               style: theme.textTheme.bodyLarge,
//             ),
//             SizedBox(width: widget.width * 0.02),
//             TextFormFieldWithContainer.buildTextFieldDayMonthYear(
//               label: "Month",
//               hintText: "MM",
//               isKeyboardNum: true,
//               context: context,
//               controller: _monthController,
//               focusNode: _monthFocusNode,
//               screenSize: widget.width * 0.125,
//               maxLength: 2,
//               style: theme.textTheme.bodyLarge,
//             ),
//             SizedBox(width: widget.width * 0.02),
//             TextFormFieldWithContainer.buildTextFieldDayMonthYear(
//               label: "Year",
//               hintText: "YYYY",
//               isKeyboardNum: true,
//               context: context,
//               controller: _yearController,
//               focusNode: _yearFocusNode,
//               screenSize: widget.width * 0.165,
//               maxLength: 4,
//               style: theme.textTheme.bodyLarge,
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

import 'package:get/get.dart';



class DobTellUsWidget extends StatelessWidget {
  final double width;

   const DobTellUsWidget({required this.width, super.key});

  // // Controllers for text fields
  @override
  Widget build(BuildContext context) {
    final TellMeAboutUrController controller = Get.find<TellMeAboutUrController>();

    // -------------------
    // // Define controllers and focus nodes
    // final TextEditingController dayController =
    //     TextEditingController(text: controller.dayOfBirth.value);
    // final TextEditingController monthController =
    //     TextEditingController(text: controller.monthOfBirth.value);
    // final TextEditingController yearController =
    //     TextEditingController(text: controller.yearOfBirth.value);
    //
    // final FocusNode dayFocusNode = FocusNode();
    // final FocusNode monthFocusNode = FocusNode();
    // final FocusNode yearFocusNode = FocusNode();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          'Date Of Birth : ',
          style:
          theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 8),
        InkWell(
          onTap: () async {
            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now().subtract(const Duration(days: 6570)), // Default age ~18 years
              firstDate: DateTime(1900), // Earliest selectable date
              lastDate: DateTime.now(), // Latest selectable date
            );

            if (pickedDate != null) {
              // Update the controller with selected date parts
              controller.updateDayOfBirth(pickedDate.day.toString());
              controller.updateMonthOfBirth(pickedDate.month.toString());
              controller.updateYearOfBirth(pickedDate.year.toString());
            }
          },
          child: Obx(() {
            // Display the selected date in a readable format
            String selectedDate = '';
            if (controller.dayOfBirth.value.isNotEmpty &&
                controller.monthOfBirth.value.isNotEmpty &&
                controller.yearOfBirth.value.isNotEmpty) {
              selectedDate =
              '${controller.dayOfBirth.value}/${controller.monthOfBirth.value}/${controller.yearOfBirth.value}';
            } else {
              selectedDate = 'Tap to select your date of birth';
            }

            return Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                selectedDate,
                style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
              ),
            );
          }),
        ),
        Obx(() {
          return controller.dayError.value.isNotEmpty ||
              controller.monthError.value.isNotEmpty ||
              controller.yearError.value.isNotEmpty
              ? Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Please enter a valid date of birth',
              textAlign: TextAlign.start,
              style: const TextStyle(color: Colors.red),
            ),
          )
              : const SizedBox.shrink();
        }),
      ],
    );
  }
}
        // Row(
        //   children: [
        //     // Day Field
        //     Column(
        //       children: [
        //         TextFormFieldWithContainer.buildTextFieldDayMonthYear(
        //           label: "Day",
        //           hintText: "DD",
        //           isKeyboardNum: true,
        //           context: context,
        //           controller: dayController,
        //           focusNode: dayFocusNode,
        //           maxLength: 2,
        //           onChanged: (value) {
        //             controller.updateDayOfBirth(value);
        //             if (value.length == 2) {
        //               FocusScope.of(context).requestFocus(monthFocusNode);
        //             }
        //           },
        //           screenSize: width * 0.135,
        //           style: theme.textTheme.bodyLarge,
        //           validator: (value) {
        //             // Validate full name field
        //             if (controller.dayOfBirth.value.trim().isEmpty) {
        //               return 'Day required';
        //             } else if (int.parse(controller.dayOfBirth.value) > 31) {
        //               //int.parse(controller.dayOfBirth.value) <= 31
        //               return 'Enter valid day';
        //             }
        //             return null;
        //           },
        //         ),
        //         Obx(() {
        //           return controller.dayError.value.isNotEmpty
        //               ? Align(
        //             alignment: Alignment.topLeft,
        //             child: Text(controller.dayError.value,
        //                 textAlign: TextAlign.start,
        //                 style: const TextStyle(color: Colors.red)),
        //           )
        //               : const SizedBox.shrink();
        //         }),
        //       ],
        //     ),
        //     SizedBox(width: width * 0.02),
        //     // Month Field
        //     Column(
        //       children: [
        //         TextFormFieldWithContainer.buildTextFieldDayMonthYear(
        //           label: "Month",
        //           hintText: "MM",
        //           isKeyboardNum: true,
        //           context: context,
        //           controller: monthController,
        //           focusNode: monthFocusNode,
        //           maxLength: 2,
        //           onChanged: (value) {
        //             controller.updateMonthOfBirth(value);
        //             if (value.length == 2) {
        //               FocusScope.of(context).requestFocus(yearFocusNode);
        //             }
        //           },
        //           screenSize: width * 0.140,
        //           style: theme.textTheme.bodyLarge,
        //           validator: (value) {
        //             // Validate full name field
        //             if (controller.monthOfBirth.value.trim().isEmpty) {
        //               return 'Month required';
        //             } else if (int.parse(controller.monthOfBirth.value) > 12) {
        //               //int.parse(controller.monthOfBirth.value) <= 12
        //               return 'Enter valid Month';
        //             }
        //             return null;
        //           },
        //         ),
        //         Obx(() {
        //           return controller.dayError.value.isNotEmpty
        //               ? Align(
        //             alignment: Alignment.topLeft,
        //             child: Text(controller.dayError.value,
        //                 textAlign: TextAlign.start,
        //                 style: const TextStyle(color: Colors.red)),
        //           )
        //               : const SizedBox.shrink();
        //         }),
        //       ],
        //     ),
        //     SizedBox(width: width * 0.02),
        //     // Year Field
        //     Column(
        //       children: [
        //         TextFormFieldWithContainer.buildTextFieldDayMonthYear(
        //           label: "Year",
        //           hintText: "YYYY",
        //           isKeyboardNum: true,
        //           context: context,
        //           controller: yearController,
        //           focusNode: yearFocusNode,
        //           maxLength: 4,
        //           onChanged: (value) {
        //             controller.updateYearOfBirth(value);
        //           },
        //           screenSize: width * 0.180,
        //           validator: (value) {
        //             // Validate full name field
        //             if (controller.yearOfBirth.value.trim().isEmpty) {
        //               return 'Year required';
        //             } else if (controller.yearOfBirth.value.length != 4) {
        //               return 'Enter valid Year';
        //             }
        //             return null;
        //           },
        //         ),
        //         Obx(() {
        //           return controller.dayError.value.isNotEmpty
        //               ? Align(
        //             alignment: Alignment.topLeft,
        //             child: Text(controller.dayError.value,
        //                 textAlign: TextAlign.start,
        //                 style: const TextStyle(color: Colors.red)),
        //           )
        //               : const SizedBox.shrink();
        //         }),
        //       ],
        //     ),
        //   ],
        // ),
//       ],
//     );
//   }
// }

class DobProfileWidget extends StatelessWidget {
  final double width;

  const DobProfileWidget({required this.width, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ProfileDetailController controller = Get.find();

    // Define controllers and focus nodes
    final TextEditingController dayController = TextEditingController(text: controller.dayOfBirth.value);
    final TextEditingController monthController = TextEditingController(text: controller.monthOfBirth.value);
    final TextEditingController yearController = TextEditingController(text: controller.yearOfBirth.value);

    final FocusNode dayFocusNode = FocusNode();
    final FocusNode monthFocusNode = FocusNode();
    final FocusNode yearFocusNode = FocusNode();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          'Date Of Birth : ',
          style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 8),
        Row(
          children: [
            // Day Field
            Column(
              children: [
                TextFormFieldWithContainer.buildTextFieldDayMonthYear(
                  label: "Day",
                  hintText: "DD",
                  isKeyboardNum: true,
                  context: context,
                  controller: dayController,
                  focusNode: dayFocusNode,
                  maxLength: 2,
                  onChanged: (value) {
                    controller.updateDayOfBirth(value);
                    if (value.length == 2) {
                      FocusScope.of(context).requestFocus(monthFocusNode);
                    }
                  },
                  screenSize: width * 0.130,
                  style: theme.textTheme.bodyLarge,
                  validator: (value) {
                    // Validate full name field
                    if (controller.dayOfBirth.value.trim().isEmpty) {
                      return 'Day required';
                    } else if (int.parse(controller.dayOfBirth.value)<=31) {
                      return 'Enter valid day';
                    }
                    return null;
                  },
                ),
                Obx(() {
                  return controller.dayError.value.isNotEmpty
                      ? Align(
                    alignment: Alignment.topLeft,
                    child: Text(controller.dayError.value,
                        textAlign: TextAlign.start,
                        style: const TextStyle(color: Colors.red)),
                  )
                      : const SizedBox.shrink();
                }),
              ],
            ),
            SizedBox(width: width * 0.02),
            // Month Field
            Column(
              children: [
                TextFormFieldWithContainer.buildTextFieldDayMonthYear(
                  label: "Month",
                  hintText: "MM",
                  isKeyboardNum: true,
                  context: context,
                  controller: monthController,
                  focusNode: monthFocusNode,
                  maxLength: 2,
                  onChanged: (value) {
                    controller.updateMonthOfBirth(value);
                    if (value.length == 2) {
                      FocusScope.of(context).requestFocus(yearFocusNode);
                    }
                  },
                  screenSize: width * 0.135,
                  style: theme.textTheme.bodyLarge,
                  validator: (value) {
                    // Validate full name field
                    if (controller.monthOfBirth.value.trim().isEmpty) {
                      return 'Month required';
                    } else if (int.parse(controller.monthOfBirth.value)<=12) {
                      return 'Enter valid Month';
                    }
                    return null;
                  },
                ),
                Obx(() {
                  return controller.dayError.value.isNotEmpty
                      ? Align(
                    alignment: Alignment.topLeft,
                    child: Text(controller.dayError.value,
                        textAlign: TextAlign.start,
                        style: const TextStyle(color: Colors.red)),
                  )
                      : const SizedBox.shrink();
                }),
              ],
            ),
            SizedBox(width: width * 0.02),
            // Year Field
            Column(
              children: [
                TextFormFieldWithContainer.buildTextFieldDayMonthYear(
                  label: "Year",
                  hintText: "YYYY",
                  isKeyboardNum: true,
                  context: context,
                  controller: yearController,
                  focusNode: yearFocusNode,
                  maxLength: 4,
                  onChanged: (value) {
                    controller.updateYearOfBirth(value);
                  },
                  screenSize: width * 0.180,
                  validator: (value) {
                    // Validate full name field
                    if (controller.yearOfBirth.value.trim().isEmpty) {
                      return 'Year required';
                    } else if (controller.yearOfBirth.value.length!=4) {
                      return 'Enter valid Year';
                    }
                    return null;
                  },
                ),
                Obx(() {
                  return controller.dayError.value.isNotEmpty
                      ? Align(
                    alignment: Alignment.topLeft,
                    child: Text(controller.dayError.value,
                        textAlign: TextAlign.start,
                        style: const TextStyle(color: Colors.red)),
                  )
                      : const SizedBox.shrink();
                }),
              ],
            ),

          ],
        ),
      ],
    );
  }
}



