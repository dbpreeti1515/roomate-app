import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:roomate/features/list_your_flat_screen/widget/upload_photos_for_flat.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/text_form_field.dart';
import '../../../../core/common/upload_1_video.dart';
import '../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/list_your_flat_controller.dart';
import '../sub_widget/rent_per_person.dart';

class ListYourFlatScreen extends StatelessWidget {
  final ListYourFlatController controller = Get.put(ListYourFlatController());

  ListYourFlatScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final TextEditingController bioController =
        TextEditingController(text: controller.flatDescription.value);

    return Obx(
      () => Stack(children: [
        Scaffold(
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(height * 0.090),
            child: Column(
              children: [
                InnerAppBar(
                  arrowColor: Colors.black,
                  title: 'List Your Flat',
                  isBack: true,
                  centerTitle: true,
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                  vertical: height * 0.01, horizontal: width * 0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.14),
                    child: Text(
                      'Specify the key features of your flat.',
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: AppColor.grey.withOpacity(0.9)),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: height * 0.03),

                  Text('Flat Description',
                      style: theme.textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  // Flat Type Dropdown
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Flat Type', style: theme.textTheme.bodyLarge),
                      SizedBox(height: 8),
                      Obx(() => Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: AppColor.grey
                                      .withOpacity(0.5)), // Grey border
                              borderRadius:
                                  BorderRadius.circular(10), // Rounded corners
                            ),
                            child: DropdownButton<String>(
                              isExpanded: true,
                              value: controller.selectedFlatType.value == ''
                                  ? null
                                  : controller.selectedFlatType.value,
                              hint: Text(
                                'Flat Type',
                                style: theme.textTheme.bodyLarge,
                              ),
                              underline: SizedBox(),
                              items: ['1 RK', '1 BHK', '2 BHK', '3 BHK']
                                  .map((String type) {
                                return DropdownMenuItem<String>(
                                  value: type,
                                  child: Text(type),
                                );
                              }).toList(),
                              borderRadius: BorderRadius.circular(10),
                              onChanged: (value) {
                                controller.updateIsReadyToSubmit();
                                controller.updateFlatType(value!);
                                controller.updateIsReadyToSubmit();
                              },
                            ),
                          )),
                      SizedBox(height: height * 0.03),

                      // Flat Description
                      Text('Flat Description',
                          style: theme.textTheme.bodyLarge),
                      SizedBox(height: width * 0.001),
                      Text(
                        'Briefly describe your flat in 300 characters.',
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(color: AppColor.grey.withOpacity(0.9)),
                      ),
                      SizedBox(height: 8),
                      TextFormFieldWithContainer.buildTextFieldDescription(
                        maxLine: 5,
                        hintText:
                            'Write a short description about your flat...',
                        context: context,
                        onChanged: (value) {
                          controller.updateFlatDescription(value);
                          controller.updateIsReadyToSubmit();
                        },
                        controller: bioController,
                      ),
                      SizedBox(height: height * 0.03),

                      // Monthly Rent Per Person
                      Text('Monthly Rent Per Person:',
                          style: theme.textTheme.bodyLarge),
                      SizedBox(height: 8),
                      RentPerPerson(
                        controller: controller.rentPerPersonController,
                        onChanged: (value) {
                          controller.updateIsReadyToSubmit();
                        },
                      ),
                      SizedBox(height: height * 0.03),

                      // Amenities Section
                      Text('Amenities', style: theme.textTheme.bodyLarge),
                      SizedBox(height: height * 0.01),
                      Wrap(
                        // crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 10, // Adjust the spacing between items
                        runSpacing: 10, // Adjust the spacing between rows
                        children: [
                          buildAmenityIcon('Parking', AppSvg.parking, context),
                          buildAmenityIcon('Lift', AppSvg.lift, context),
                          buildAmenityIcon('Balcony', AppSvg.balcony, context),
                          buildAmenityIcon(
                              'Bathroom', AppSvg.bathroom, context),
                          buildAmenityIcon('Laundry', AppSvg.laundary, context),
                          buildAmenityIcon(
                              'Furniture', AppSvg.furniture, context),
                          buildAmenityIcon('Gym', AppSvg.gym, context),
                          buildAmenityIcon(
                              'Internet', AppSvg.internet, context),
                          buildAmenityIcon(
                              'Swimming', AppSvg.swimming_pool, context),
                          buildAmenityIcon(
                              'Pet Friendly', AppSvg.pet_friendly, context),
                          buildAmenityIcon('Air \nConditioner',
                              AppSvg.air_conditioner, context),
                          buildAmenityIcon('Safety and Security',
                              AppSvg.safety_and_security, context),
                        ],
                      ),

                      SizedBox(height: height * 0.02),
                      Text(
                        'Upload Flat Images : ',
                        style: theme.textTheme.bodyLarge
                            ?.copyWith(fontWeight: FontWeight.w400),
                      ),
                      SizedBox(height: height * 0.005),
                      Text(
                        '(Photos of your space give others a better feel of your lifestyle and help find the right roommate match)',
                        style: theme.textTheme.bodySmall,
                      ),
                      SizedBox(
                        height: height * 0.01,
                      ),

                      // Obx(() => Row(
                      //   children: List.generate(
                      //     2,
                      //     (index) => GestureDetector(
                      //         onTap: () {
                      //           // Implement image picker functionality
                      //         },
                      //         child: Padding(
                      //           padding: EdgeInsets.symmetric(horizontal: width*0.02),
                      //           child: Card(
                      //             elevation: 2,
                      //             child: Container(
                      //               height: height * 0.2,
                      //               width: width * 0.37,
                      //               child: Stack(
                      //                 children: [
                      //                   Container(
                      //                     height: height * 0.2,
                      //                     width: width * 0.37,
                      //                     decoration: BoxDecoration(
                      //                       color: Colors.grey.withOpacity(0.1),
                      //                       border: Border.all(color: Colors.white),
                      //                       borderRadius: BorderRadius.circular(8),
                      //                     ),
                      //                     child: controller.personalImages.length > index
                      //                         ? Image.network(controller.personalImages[index])
                      //                         : Padding(padding: EdgeInsets.all(width*0.12),child: SvgPicture.asset(AppSvg.upload_photos),),
                      //                   ),
                      //                   Align(alignment: Alignment.topRight,  child: Icon(Icons.more_vert, color: Colors.grey,))
                      //                 ],
                      //               ),
                      //             )
                      //           ),
                      //         ),
                      //       ),
                      //   ),
                      // )),

                      Upload2PhotosFlatWidget(
                        personalImages: controller.personalImages,
                      ),

                      SizedBox(height: height * 0.02),

                      Text(
                        'Upload Flat Video : ',
                        style: theme.textTheme.bodyLarge
                            ?.copyWith(fontWeight: FontWeight.w400),
                      ),
                      SizedBox(height: height * 0.005),
                      Text(
                        '(A quick video tour adds personality to your profile and enhances the matching experience)',
                        style: theme.textTheme.bodySmall,
                      ),
                      SizedBox(
                        height: height * 0.01,
                      ),

                      // Obx(() => Row(
                      //   children: List.generate(
                      //     2,
                      //     (index) => GestureDetector(
                      //         onTap: () {
                      //           // Implement image picker functionality
                      //         },
                      //         child: Padding(
                      //           padding: EdgeInsets.symmetric(horizontal: width*0.02),
                      //           child: Card(
                      //             elevation: 2,
                      //             child: Container(
                      //               height: height * 0.2,
                      //               width: width * 0.37,
                      //               child: Stack(
                      //                 children: [
                      //                   Container(
                      //                     height: height * 0.2,
                      //                     width: width * 0.37,
                      //                     decoration: BoxDecoration(
                      //                       color: Colors.grey.withOpacity(0.1),
                      //                       border: Border.all(color: Colors.white),
                      //                       borderRadius: BorderRadius.circular(8),
                      //                     ),
                      //                     child: controller.personalImages.length > index
                      //                         ? Image.network(controller.personalImages[index])
                      //                         : Padding(padding: EdgeInsets.all(width*0.12),child: SvgPicture.asset(AppSvg.upload_photos),),
                      //                   ),
                      //                   Align(alignment: Alignment.topRight,  child: Icon(Icons.more_vert, color: Colors.grey,))
                      //                 ],
                      //               ),
                      //             )
                      //           ),
                      //         ),
                      //       ),
                      //   ),
                      // )),

                      Upload1VideoWidget(),

                      SizedBox(height: height * 0.02),
                    ],
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: Obx(() {
            return Container(
              height: height * 0.1,
              child: Container(
                margin:
                    EdgeInsets.only(right: width * 0.05, bottom: width * 0.06),
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: InkWell(
                    onTap: controller.isReadyToSubmit.value
                        ? () async {
                            try {
                              await controller.saveFlatData(context);
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(e.toString())),
                              );
                              log('------------------$e');
                            }
                          }
                        : () {},
                    child: CircleAvatar(
                      backgroundColor: controller.isReadyToSubmit.value
                          ? theme.primaryColor
                          : Colors.grey,
                      radius: width * 0.06,
                      child: controller.isSaved.value
                          ? const Padding(
                              padding: EdgeInsets.all(12.0),
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.arrow_forward_ios,
                              color: Colors.white),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        if (controller.isSaved.value)
          Container(
            color: Colors.black.withOpacity(0.5),
          ),
      ]),
    );
  }

  // Helper method to build amenity icons with toggling
  Widget buildAmenityIcon(String amenity, String icon, BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: () {
        controller.toggleAmenity(amenity);
        controller.updateIsReadyToSubmit();
      },
      child: Obx(() => Container(
            width: width * 0.2,
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  icon,
                  width: width * 0.15,
                  height: height * 0.07,
                  color: controller.selectedAmenities.contains(amenity)
                      ? theme.primaryColor
                      : Colors.black,
                ),
                SizedBox(
                  height: height * 0.005,
                ),
                Text(
                  amenity,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: width * 0.032,
                    color: controller.selectedAmenities.contains(amenity)
                        ? theme.primaryColor
                        : Colors.black,
                  ),
                ),
              ],
            ),
          )),
    );
  }
}

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
//
// import '../../../../core/components/appbar/inner_app_bar.dart';
// import '../../../../core/constant/app_svg.dart';
// import '../../../../theme/theme_helper.dart';
// import '../../../flat_personal_profile_screen/view/widget/ammenities_section.dart';
// import '../../controller/list_your_flat_controller.dart';
// import '../../widget/amenities_section_lifestyle_widget.dart';
// import '../widget/bottom_nav_lifestyle_widget.dart';
// import '../widget/flat_description_lifestyle_widget.dart';
// import '../widget/flat_type_section_lifestyle_widget.dart';
// import '../widget/rent_person_section_widget.dart';
// import '../widget/upload_photos_section_lifestyle_widget.dart';
// import '../widget/upload_video_section_lifestyle_widget.dart';
// class ListYourFlatScreen extends StatelessWidget {
//   final ListYourFlatController controller = Get.put(ListYourFlatController());
//   ListYourFlatScreen listYourFlatScreen = new ListYourFlatScreen();
//   @override
//   Widget build(BuildContext context) {
//     final double width = MediaQuery.of(context).size.width;
//     final double height = MediaQuery.of(context).size.height;
//     double sectionSpacing = 16.0;
//     double smallSpacing = 8.0;
//     double largeSpacing = 24.0;
//     return Scaffold(
//       appBar: _buildAppBar(height),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(width * 0.05),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildIntroSection(width),
//             SizedBox(height: sectionSpacing),
//             FlatTypeSection(controller: controller),
//             SizedBox(height: sectionSpacing),
//             FlatDescriptionSection(controller: controller),
//             SizedBox(height: sectionSpacing),
//             RentPerPersonSection(controller: controller),
//             SizedBox(height: sectionSpacing),
//             AmenitiesSection(controller: controller),
//             SizedBox(height: sectionSpacing),
//             UploadPhotosSection(controller: controller),
//             SizedBox(height: sectionSpacing),
//             UploadVideoSection(controller: controller),
//           ],
//         ),
//       ),
//       bottomNavigationBar: BottomNavigationBarSection(controller: controller),
//     );
//   }
//
//   PreferredSizeWidget _buildAppBar(double height) {
//     return PreferredSize(
//       preferredSize: Size.fromHeight(height * 0.095),
//       child: Column(
//         children: [
//           InnerAppBar(
//             arrowColor: Colors.black,
//             title: 'List Your Flat',
//             isBack: true,
//             centerTitle: true,
//             onTap: () => Get.back(),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildIntroSection(double width) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: width * 0.14),
//       child: Text(
//         'Specify the key features of your flat.',
//         style: theme.textTheme.bodyMedium,
//         textAlign: TextAlign.center,
//       ),
//     );
//   }
// }
