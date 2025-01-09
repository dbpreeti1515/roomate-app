 // import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:roomate/core/components/appbar/inner_app_bar.dart';
// import 'package:roomate/core/routes/route_constant.dart';
// import 'package:roomate/features/explore/controller/explore_controller.dart';
// import 'package:roomate/features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';
// import '../../../../core/common/common_widget.dart';
// import '../../../../theme/theme_helper.dart';
// import '../../../core/constant/app_colors.dart';
// import '../../../core/constant/app_images.dart';
// import '../../../core/constant/app_svg.dart';
// import '../../tell_us_about_yourself/view/widget/my_choice_clip.dart';
// import 'my_choice_clip_filter.dart';
//
// class FilterExploreFlatController extends GetxController {
//   // Reactive variables for range sliders (min and max values)
//   Rx<RangeValues> locationRange =
//       RangeValues(0, 20).obs; // Default range for location slider
//   Rx<RangeValues> rentRange =
//       RangeValues(2000, 10000).obs; // Default range for rent slider
//
//   // Text controllers for manual input
//
//   TextEditingController locationMinController = TextEditingController();
//   TextEditingController locationMaxController = TextEditingController();
//   TextEditingController rentMinController = TextEditingController();
//   TextEditingController rentMaxController = TextEditingController();
//
//   // TextEditingController minAgeController = TextEditingController();
//   // TextEditingController maxAgeController = TextEditingController();
//
//   var selectedFlatType = ''.obs;
//   var selectedAmenities = <String>[].obs;
//
//   // Reactive variables for gender checkboxes
//   // RxBool isMaleSelected = false.obs;
//   // RxBool isFemaleSelected = false.obs;
//   // RxBool isNonBinarySelected = false.obs;
//   // RxBool appliedFilter = false.obs;
//   // RxBool isFilterRequired = false.obs;
//   RxBool isFilterFlatRequired = false.obs;
//   RxBool isFilterLoading = false.obs;
//
//   void updateFlatType(String value) {
//     selectedFlatType.value = value;
//   }
//
//   void toggleAmenity(String amenity) {
//     if (selectedAmenities.contains(amenity)) {
//       selectedAmenities.remove(amenity);
//     } else {
//       selectedAmenities.add(amenity);
//     }
//   }
//
//   // Form fields
//   // var fullName = ''.obs;
//   // var dateOfBirth = DateTime.now().obs;
//   // var gender = ''.obs;
//   // var bio = ''.obs;
//   var location = ''.obs;
//
//   // var personalImages = <String>[].obs; // Store image paths
//
//   var services = [
//     {'title': 'Skin Care', 'icon': AppImage.skin_care, 'selected': false},
//     {'title': 'Drawing', 'icon': AppImage.drawing, 'selected': false},
//     {'title': 'Gardening', 'icon': AppImage.gardening, 'selected': false},
//     {
//       'title': 'Movie/Web Series',
//       'icon': AppImage.movie_and_web,
//       'selected': false
//     },
//     {'title': 'Photography', 'icon': AppImage.photography, 'selected': false},
//     {'title': 'Traveling', 'icon': AppImage.traveling, 'selected': false},
//     {'title': 'Camping', 'icon': AppImage.camping, 'selected': false},
//     {'title': 'Gym', 'icon': AppImage.gym, 'selected': false},
//     {
//       'title': 'Writing',
//       'icon': AppImage.reading_video_game,
//       'selected': false
//     },
//     {
//       'title': 'Reading',
//       'icon': AppImage.reading_video_game,
//       'selected': false
//     },
//     {'title': 'Cooking', 'icon': AppImage.cooking, 'selected': false},
//     {
//       'title': 'Video Game',
//       'icon': AppImage.reading_video_game,
//       'selected': false
//     },
//     {'title': 'Trading', 'icon': AppImage.trading, 'selected': false},
//     {'title': 'Card Game', 'icon': AppImage.card_game, 'selected': false},
//     {'title': 'Music', 'icon': AppImage.music, 'selected': false},
//     {'title': 'Socializing', 'icon': AppImage.socializing, 'selected': false},
//     {'title': 'Shopping', 'icon': AppImage.shoping, 'selected': false},
//     {'title': 'Dancing', 'icon': AppImage.dancing, 'selected': false},
//     {'title': 'Board Game', 'icon': AppImage.board_game, 'selected': false},
//     {'title': 'Long Drive', 'icon': AppImage.long_drive, 'selected': false},
//     {'title': 'Riding', 'icon': AppImage.riding, 'selected': false},
//     {'title': 'Fashion', 'icon': AppImage.fashion, 'selected': false},
//   ].obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     // Initialize controllers with default slider values
//     locationMinController.text = locationRange.value.start.toStringAsFixed(0);
//     locationMaxController.text = locationRange.value.end.toStringAsFixed(0);
//     rentMinController.text = rentRange.value.start.toStringAsFixed(0);
//     rentMaxController.text = rentRange.value.end.toStringAsFixed(0);
//   }
//
//   // Method to reset all filters
//   void clearAllFilters() {
//     // Reset location slider range and controllers
//
//     locationRange.value = RangeValues(0, 20);
//     locationMinController.text = locationRange.value.start.toStringAsFixed(0);
//     locationMaxController.text = locationRange.value.end.toStringAsFixed(0);
//
//     // Reset rent slider range and controllers
//     rentRange.value = RangeValues(2000, 10000);
//     rentMinController.text = rentRange.value.start.toStringAsFixed(0);
//     rentMaxController.text = rentRange.value.end.toStringAsFixed(0);
//
//     // Reset selected services (if any)
//     selectedAmenities.clear();
//     selectedFlatType.value = '1 RK';
//   }
//
//   var selectedServiceTypes = <String>[].obs;
//
//   void updateLocation(String loc) {
//     location.value = loc;
//   }
// }
//
// class FilterExploreFlatScreen extends StatelessWidget {
//   final FilterExploreFlatController controller =
//       Get.put(FilterExploreFlatController());
//   final TellMeAboutUrController tellMeAboutUrController =
//       Get.put(TellMeAboutUrController());
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//         backgroundColor: Colors.white,
//         appBar: AppBar(
//           backgroundColor: Colors.white,
//           elevation: 0,
//           leading: IconButton(
//             icon: Icon(Icons.arrow_back_ios,
//                 color: Colors.black, size: width * 0.05),
//             onPressed: () => Navigator.of(context).pop(),
//           ),
//           title: Text(
//             'Filters',
//             style: theme.textTheme.headlineSmall
//                 ?.copyWith(fontWeight: FontWeight.w500),
//           ),
//           actions: [
//             Padding(
//               padding: EdgeInsets.all(8.0),
//               child: Center(
//                 child: GestureDetector(
//                   onTap: () {
//                     // Call the clearAllFilters method when CLEAR ALL is clicked
//                     controller.clearAllFilters();
//                     controller.isFilterFlatRequired.value = false;
//                   },
//                   child: Text(
//                     'CLEAR ALL',
//                     style: theme.textTheme.bodyMedium?.copyWith(
//                       color: theme.primaryColor,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//         body: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Flat Type',
//                   style: theme.textTheme.bodyLarge?.copyWith(
//                     fontWeight: FontWeight.w600,
//                     fontSize: width * 0.041,
//                   ),
//                 ),
//                 SizedBox(height: 8),
//                 Obx(() => Container(
//                       padding: EdgeInsets.symmetric(horizontal: 10),
//                       decoration: BoxDecoration(
//                         border:
//                             Border.all(color: AppColor.grey.withOpacity(0.5)),
//                         // Grey border
//                         borderRadius:
//                             BorderRadius.circular(10), // Rounded corners
//                       ),
//                       child: DropdownButton<String>(
//                         isExpanded: true,
//                         value: controller.selectedFlatType.value == ''
//                             ? null
//                             : controller.selectedFlatType.value,
//                         hint: Text(
//                           'Flat Type',
//                           style: theme.textTheme.bodyLarge?.copyWith(
//                               // fontWeight: FontWeight.w500
//                               ),
//                         ),
//                         underline: SizedBox(),
//                         items: ['1 RK', '1 BHK', '2 BHK', '3 BHK']
//                             .map((String type) {
//                           return DropdownMenuItem<String>(
//                             value: type,
//                             child: Text(type),
//                           );
//                         }).toList(),
//                         borderRadius: BorderRadius.circular(10),
//                         onChanged: (value) {
//                           // controller.updateIsReadyToSubmit();
//                           controller.updateFlatType(value!);
//                           // controller.updateIsReadyToSubmit();
//                         },
//                       ),
//                     )),
//
//                 Divider(
//                   height: height * 0.1,
//                   color: Colors.grey.withOpacity(0.4),
//                 ),
//                 // Location Range Section with Sliders and Input Fields
//                 buildRangeSection(
//                   context,
//                   'Location',
//                   controller.locationRange,
//                   controller.locationMinController,
//                   controller.locationMaxController,
//                   unit: 'km',
//                   minRange: 0,
//                   maxRange: 20,
//                 ),
//
//                 Divider(
//                   height: height * 0.1,
//                   color: Colors.grey.withOpacity(0.4),
//                 ),
//
//                 // Rent Range Section with Sliders and Input Fields
//                 buildRangeSection(
//                   context,
//                   'Rent',
//                   controller.rentRange,
//                   controller.rentMinController,
//                   controller.rentMaxController,
//                   unit: 'Rs',
//                   minRange: 1000,
//                   maxRange: 20000,
//                 ),
//
//                 Divider(
//                   height: height * 0.1,
//                   color: Colors.grey.withOpacity(0.4),
//                 ),
//
//                 Text('Amenities',
//                     style: theme.textTheme.bodyLarge?.copyWith(
//                       fontWeight: FontWeight.w600,
//                       fontSize: width * 0.041,
//                     )),
//                 SizedBox(height: height * 0.01),
//                 Wrap(
//                   crossAxisAlignment: WrapCrossAlignment.center,
//                   spacing: 10, // Adjust the spacing between items
//                   runSpacing: 10, // Adjust the spacing between rows
//                   children: [
//                     buildAmenityIcon('Parking', AppSvg.parking, context),
//                     buildAmenityIcon('Lift', AppSvg.lift, context),
//                     buildAmenityIcon('Balcony', AppSvg.balcony, context),
//                     buildAmenityIcon('Bathroom', AppSvg.bathroom, context),
//                     buildAmenityIcon('Laundry', AppSvg.laundary, context),
//                     buildAmenityIcon('Furniture', AppSvg.furniture, context),
//                     buildAmenityIcon('Gym', AppSvg.gym, context),
//                     buildAmenityIcon('Internet', AppSvg.internet, context),
//                     buildAmenityIcon('Swimming', AppSvg.swimming_pool, context),
//                     buildAmenityIcon(
//                         'Pet Friendly', AppSvg.pet_friendly, context),
//                     buildAmenityIcon(
//                         'Air Conditioner', AppSvg.air_conditioner, context),
//                     buildAmenityIcon('Safety and Security',
//                         AppSvg.safety_and_security, context),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//         bottomNavigationBar: Obx(
//           () => controller.isFilterLoading.value
//               ? SizedBox(
//                   height: height * 0.08,
//                   child: Center(child: CircularProgressIndicator()))
//               : InkWell(
//                   onTap: () async {
//                     controller.isFilterLoading.value = true;
//                     ExploreController exploreController =
//                         Get.put(ExploreController());
//                     // controller.appliedFilter.value = true ;
//                     controller.isFilterFlatRequired.value = true;
//                     exploreController.isLoading = true.obs;
//                     await exploreController.fetchUserDataForFlat(context);
//
//                     controller.isFilterLoading.value = false;
//                     // context.pushReplacementNamed(RouteConstants.custom_bottom_bar);
//                     Navigator.pop(context);
//                   },
//                   child: Container(
//                     color: theme.primaryColor,
//                     height: 60,
//                     child: const Center(
//                       child: Text(
//                         'Apply Filters',
//                         style: TextStyle(
//                             color: Colors.white, fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ),
//                 ),
//         ));
//   }
//
//   //
//   // // Method to build range section with sliders and input fields
//   // Widget buildRangeSection(
//   //     BuildContext context,
//   //     String title,
//   //     Rx<RangeValues> rangeValues,
//   //     TextEditingController minController,
//   //     TextEditingController maxController, {
//   //       required String unit,
//   //       required double minRange,
//   //       required double maxRange,
//   //     }) {
//   //   final width = MediaQuery.of(context).size.width;
//   //   final height = MediaQuery.of(context).size.height;
//   //   return Column(
//   //     crossAxisAlignment: CrossAxisAlignment.start,
//   //     children: [
//   //       Text(
//   //         '$title :',
//   //         style: theme.textTheme.bodyLarge?.copyWith(
//   //           fontWeight: FontWeight.w600,
//   //           fontSize: width * 0.041,
//   //         ),
//   //       ),
//   //       Obx(() => Column(
//   //         children: [
//   //           // Slider
//   //           SliderTheme(
//   //             data: SliderTheme.of(context).copyWith(
//   //               activeTrackColor: theme.primaryColor,
//   //               inactiveTrackColor: Colors.grey.shade300,
//   //               thumbColor: theme.primaryColor,
//   //               overlayColor: theme.primaryColor.withOpacity(0.2),
//   //               valueIndicatorColor: theme.primaryColor,
//   //               valueIndicatorTextStyle: const TextStyle(color: Colors.white),
//   //               thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
//   //               overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
//   //               valueIndicatorShape: const PaddleSliderValueIndicatorShape(),
//   //             ),
//   //             child: RangeSlider(
//   //               values: rangeValues.value,
//   //               min: minRange,
//   //               max: maxRange,
//   //               divisions: (maxRange - minRange).toInt(),
//   //               labels: RangeLabels(
//   //                 '${rangeValues.value.start.toStringAsFixed(0)} $unit',
//   //                 '${rangeValues.value.end.toStringAsFixed(0)} $unit',
//   //               ),
//   //               onChanged: (RangeValues values) {
//   //                 minController.text = values.start.toStringAsFixed(0);
//   //                 maxController.text = values.end.toStringAsFixed(0);
//   //                 rangeValues.value = values;
//   //               },
//   //             ),
//   //           ),
//   //           Row(
//   //             mainAxisAlignment: MainAxisAlignment.center,
//   //             crossAxisAlignment: CrossAxisAlignment.center,
//   //             children: [
//   //               // Minimum input field
//   //               Container(
//   //                 width: width * 0.22,
//   //                 height: height * 0.0451,
//   //                 padding: EdgeInsets.symmetric(horizontal: width * 0.01),
//   //                 decoration: BoxDecoration(
//   //                   borderRadius: BorderRadius.circular(width * 0.03),
//   //                   border: Border.all(
//   //                     color: Colors.grey,
//   //                   ),
//   //                 ),
//   //                 child: Row(
//   //                   children: [
//   //                     Expanded(
//   //                       child: TextFormField(
//   //                         controller: minController,
//   //                         keyboardType: TextInputType.number,
//   //                         decoration: InputDecoration(
//   //                           hintText: '20 $unit',
//   //                           border: InputBorder.none,
//   //                           hintStyle: theme.textTheme.bodyLarge?.copyWith(
//   //                             color: Colors.grey,
//   //                             fontWeight: FontWeight.w500,
//   //                           ),
//   //                           contentPadding: EdgeInsets.only(
//   //                               top: width * 0.01, bottom: width * 0.026, left: width * 0.012),
//   //                         ),
//   //                         onChanged: (value) {
//   //                           double? newMin = double.tryParse(value);
//   //                           if (newMin != null && newMin >= minRange && newMin <= rangeValues.value.end) {
//   //                             rangeValues.value = RangeValues(newMin, rangeValues.value.end);
//   //                           }
//   //                             minController.text = value + unit;
//   //                         },
//   //                       ),
//   //                     ),
//   //                     // Text(unit, style: theme.textTheme.bodyLarge),
//   //                   ],
//   //                 ),
//   //               ),
//   //               SizedBox(width: width * 0.05),
//   //               Text('-', style: Theme.of(context).textTheme.bodyLarge),
//   //               SizedBox(width: width * 0.05),
//   //               // Maximum input field
//   //               Container(
//   //                 width: width * 0.22,
//   //                 height: height * 0.0451,
//   //                 padding: EdgeInsets.symmetric(horizontal: width * 0.01),
//   //                 decoration: BoxDecoration(
//   //                   borderRadius: BorderRadius.circular(width * 0.03),
//   //                   border: Border.all(
//   //                     color: Colors.grey,
//   //                   ),
//   //                 ),
//   //                 child: Row(
//   //                   children: [
//   //                     Expanded(
//   //                       child: TextFormField(
//   //                         controller: maxController,
//   //                         keyboardType: TextInputType.number,
//   //                         decoration: InputDecoration(
//   //                           hintText: '20 $unit',
//   //                           border: InputBorder.none,
//   //                           hintStyle: theme.textTheme.bodyLarge?.copyWith(
//   //                             color: Colors.grey,
//   //                             fontWeight: FontWeight.w500,
//   //                           ),
//   //                           contentPadding: EdgeInsets.only(
//   //                               top: width * 0.01, bottom: width * 0.026, left: width * 0.012),
//   //                         ),
//   //                         onChanged: (value) {
//   //                           double? newMax = double.tryParse(value);
//   //                           if (newMax != null && newMax >= rangeValues.value.start && newMax <= maxRange) {
//   //                             rangeValues.value = RangeValues(rangeValues.value.start, newMax);
//   //                           }
//   //                         },
//   //                       ),
//   //                     ),
//   //                     // Text(unit, style: theme.textTheme.bodyLarge),
//   //                   ],
//   //                 ),
//   //               ),
//   //             ],
//   //           ),
//   //         ],
//   //       )),
//   //     ],
//   //   );
//   // }
//
//   // Method to display the modal bottom sheet
//
//   Widget buildRangeSection(
//     BuildContext context,
//     String title,
//     Rx<RangeValues> rangeValues,
//     TextEditingController minController,
//     TextEditingController maxController, {
//     required String unit,
//     required double minRange,
//     required double maxRange,
//   }) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           '$title :',
//           style: theme.textTheme.bodyLarge?.copyWith(
//             fontWeight: FontWeight.w600,
//             fontSize: width * 0.041,
//           ),
//         ),
//         Obx(() => Column(
//               children: [
//                 // Slider
//                 SliderTheme(
//                   data: SliderTheme.of(context).copyWith(
//                     activeTrackColor: theme.primaryColor,
//                     inactiveTrackColor: Colors.grey.shade300,
//                     thumbColor: theme.primaryColor,
//                     overlayColor: theme.primaryColor.withOpacity(0.2),
//                     valueIndicatorColor: theme.primaryColor,
//                     valueIndicatorTextStyle:
//                         const TextStyle(color: Colors.white),
//                     thumbShape:
//                         const RoundSliderThumbShape(enabledThumbRadius: 12),
//                     overlayShape:
//                         const RoundSliderOverlayShape(overlayRadius: 24),
//                     valueIndicatorShape:
//                         const PaddleSliderValueIndicatorShape(),
//                   ),
//                   child: RangeSlider(
//                     values: rangeValues.value,
//                     min: minRange,
//                     max: maxRange,
//                     divisions: (maxRange - minRange).toInt(),
//                     labels: RangeLabels(
//                       '${rangeValues.value.start.toStringAsFixed(0)}',
//                       '${rangeValues.value.end.toStringAsFixed(0)}',
//                     ),
//                     onChanged: (RangeValues values) {
//                       rangeValues.value = values;
//                       minController.text = '${values.start.toStringAsFixed(0)}';
//                       maxController.text = '${values.end.toStringAsFixed(0)}';
//                     },
//                   ),
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     // Minimum input field
//                     _buildInputField(
//                       context: context,
//                       controller: minController,
//                       rangeValues: rangeValues,
//                       isMinField: true,
//                       unit: unit,
//                       minRange: minRange,
//                       maxRange: rangeValues.value.end,
//                     ),
//                     SizedBox(width: width * 0.05),
//                     Text('-', style: Theme.of(context).textTheme.bodyLarge),
//                     SizedBox(width: width * 0.05),
//                     // Maximum input field
//                     _buildInputField(
//                       context: context,
//                       controller: maxController,
//                       rangeValues: rangeValues,
//                       isMinField: false,
//                       unit: unit,
//                       minRange: rangeValues.value.start,
//                       maxRange: maxRange,
//                     ),
//                   ],
//                 ),
//               ],
//             )),
//       ],
//     );
//   }
//
//   Widget _buildInputField({
//     required BuildContext context,
//     required TextEditingController controller,
//     required Rx<RangeValues> rangeValues,
//     required bool isMinField,
//     required String unit,
//     required double minRange,
//     required double maxRange,
//   }) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Container(
//       width: width * 0.22,
//       height: height * 0.0451,
//       padding: EdgeInsets.symmetric(horizontal: width * 0.01),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(width * 0.03),
//         border: Border.all(
//           color: Colors.grey,
//         ),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: TextFormField(
//               controller: controller,
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(
//                 hintText: isMinField
//                     ? '${minRange.toStringAsFixed(0)}'
//                     : '${maxRange.toStringAsFixed(0)}',
//                 border: InputBorder.none,
//                 hintStyle: theme.textTheme.bodyLarge?.copyWith(
//                   color: Colors.grey,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 contentPadding: EdgeInsets.only(
//                     top: width * 0.01,
//                     bottom: width * 0.026,
//                     left: width * 0.012),
//               ),
//               onChanged: (value) {
//                 double? newValue = double.parse(value);
//                 if (newValue != null &&
//                     newValue >= minRange &&
//                     newValue <= maxRange) {
//                   rangeValues.value = isMinField
//                       ? RangeValues(newValue, rangeValues.value.end)
//                       : RangeValues(rangeValues.value.start, newValue);
//                 }
//                 controller.text = '${newValue?.toStringAsFixed(0) ?? ''}';
//                 controller.selection = TextSelection.fromPosition(
//                   TextPosition(offset: controller.text.length),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget buildAmenityIcon(String amenity, String icon, BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//     return GestureDetector(
//       onTap: () {
//         controller.toggleAmenity(amenity);
//         // controller.updateIsReadyToSubmit();
//       },
//       child: Obx(() => Container(
//             width: width * 0.2,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 SvgPicture.asset(
//                   icon,
//                   width: width * 0.15,
//                   height: height * 0.07,
//                   color: controller.selectedAmenities.contains(amenity)
//                       ? theme.primaryColor
//                       : Colors.black,
//                 ),
//                 SizedBox(
//                   height: height * 0.005,
//                 ),
//                 Text(
//                   amenity,
//                   textAlign: TextAlign.center,
//                   style: theme.textTheme.bodyMedium?.copyWith(
//                     color: controller.selectedAmenities.contains(amenity)
//                         ? theme.primaryColor
//                         : Colors.black,
//                   ),
//                 ),
//               ],
//             ),
//           )),
//     );
//   }
//
//   void showFilterExploreScreen(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (BuildContext context) {
//         return FractionallySizedBox(
//           heightFactor: 0.9,
//           // This sets the height of the bottom sheet to 90% of the screen height
//           child: FilterExploreFlatScreen(),
//         );
//       },
//     );
//   }
// }
