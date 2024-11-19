import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/common/upload_2_photos.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/text_form_field.dart';
import '../../../../core/common/upload_1_video.dart';
import '../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/list_your_flat_controller.dart';
import '../widget/rent_per_person.dart';

class ListYourFlatScreen extends StatelessWidget {
  final ListYourFlatController controller = Get.put(ListYourFlatController());
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final TextEditingController bioController =
    TextEditingController(text: controller.flatDescription.value);
    return Scaffold(
      appBar:  PreferredSize(
        preferredSize: Size.fromHeight(height * 0.095),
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
          padding: EdgeInsets.all(width * 0.05),
          child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: width*0.14),
                  child: Text(
                    'Specify the key features of your flat.',
                    style: theme.textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: height * 0.03),

                Text('Flat Description', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                // Flat Type Dropdown
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Flat Type', style: theme.textTheme.bodyLarge),
                    SizedBox(height: 8),
                    Obx(() => DropdownButton<String>(
                      isExpanded: true,
                      value: controller.selectedFlatType.value == '' ? null : controller.selectedFlatType.value,
                      hint: Text('Flat Type',style: theme.textTheme.bodyLarge ,),
                      items: ['1 RK', '1 BHK', '2 BHK', '3 BHK'].map((String type) {
                        return DropdownMenuItem<String>(
                          value: type,
                          child: Text(type),
                        );
                      }).toList(),
                      onChanged: (value) {
                        controller.updateFlatType(value!);
                      },
                    )),
                    SizedBox(height: height * 0.03),

                    // Flat Description
                    Text('Flat Description', style: theme.textTheme.bodyLarge),
                    SizedBox(height: width*0.001),
                    Text(
                      'Briefly describe your flat in 300 characters.',
                      style: theme.textTheme.bodyMedium,
                    ),
                    SizedBox(height: 8),
                    TextFormFieldWithContainer.buildTextFieldDescription(
                      maxLine: 5,
                      hintText: 'Write a short description about your flat...',
                      context: context,
                      onChanged: (value) {
                        controller.updateFlatDescription(value);
                      }, controller: bioController,
                    ),
                    SizedBox(height: height * 0.03),

                    // Monthly Rent Per Person
                    Text('Monthly Rent Per Person:', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    RentPerPerson(),
                    SizedBox(height: height * 0.03),

                    // Amenities Section
                    Text('Amenities', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: height * 0.01),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 10,  // Adjust the spacing between items
                      runSpacing: 10,  // Adjust the spacing between rows
                      children: [
                        buildAmenityIcon('Parking', AppSvg.parking, context),
                        buildAmenityIcon('Lift', AppSvg.lift, context),
                        buildAmenityIcon('Balcony', AppSvg.balcony, context),
                        buildAmenityIcon('Bathroom', AppSvg.bathroom, context),
                        buildAmenityIcon('Laundry', AppSvg.laundary, context),
                        buildAmenityIcon('Furniture', AppSvg.furniture, context),
                        buildAmenityIcon('Gym', AppSvg.gym, context),
                        buildAmenityIcon('Internet', AppSvg.internet, context),
                        buildAmenityIcon('Swimming', AppSvg.swimming_pool, context),
                        buildAmenityIcon('Pet Friendly', AppSvg.pet_friendly, context),
                        buildAmenityIcon('Air Conditioner', AppSvg.air_conditioner, context),
                        buildAmenityIcon('Safety and Security', AppSvg.safety_and_security, context),
                      ],
                    ),

                    SizedBox(height: height * 0.02),
                    Text('Upload Personal Images : ',
                      style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),),
                    SizedBox(height: height * 0.005),
                    Text('*Upload 2 Personal Photos',
                      style: theme.textTheme.bodySmall,),
                    SizedBox(height: height*0.01,),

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

                    Upload2PhotosWidget(personalImages: controller.personalImages,),

                    SizedBox(height: height * 0.02),

                    Text('Upload Flat Images : ',
                      style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),),
                    SizedBox(height: height * 0.005),
                    Text('*Upload 1 Video',
                      style: theme.textTheme.bodySmall,),
                    SizedBox(height: height*0.01,),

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

                    Upload1VideoWidget(personalVideo : controller.personalVideo),

                    SizedBox(height: height * 0.02),


                  ],
                ),
              ],
            ),

        ),
      ),
      bottomNavigationBar: InkWell(
        onTap: () {
          context.pushNamed(RouteConstants.room_preference_screen);
        },
        child: Container(
          color: Colors.white,
          height: height * 0.1,
          child: Container(
            margin: EdgeInsets.only(right: width * 0.05, bottom: width * 0.06),
            child: Align(
              alignment: Alignment.bottomRight,
              child: CircleAvatar(
                backgroundColor: theme.primaryColor,
                radius: width * 0.06,
                child: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Helper method to build amenity icons with toggling
  Widget buildAmenityIcon(String amenity, String icon, BuildContext context) {
   final width = MediaQuery.of(context).size.width;
   final height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: () {
        controller.toggleAmenity(amenity);
      },
      child: Obx(() => Container(
        width: width*0.2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              icon,
              width: width*0.15,
              height: height*0.07,
              color: controller.selectedAmenities.contains(amenity) ? theme.primaryColor : Colors.black,
            ),
            SizedBox(
              height: height*0.005,
            ),
            Text(amenity, textAlign: TextAlign.center, style: theme.textTheme.bodyMedium?.copyWith(
              color:  controller.selectedAmenities.contains(amenity) ? theme.primaryColor : Colors.black,
            )),
          ],
        ),
      )),
    );
  }
}
