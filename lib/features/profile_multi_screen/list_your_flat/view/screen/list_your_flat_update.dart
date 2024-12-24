
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:roomate/features/list_your_flat_screen/widget/upload_photos_for_flat.dart';
import 'package:roomate/features/profile_multi_screen/gallery/view/widget/video_player_update.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/text_form_field.dart';
import '../../../../../core/common/controller/current_user_controller.dart';
import '../../../../../core/common/upload_1_video.dart';
import '../../../../../core/common/upload_2_photos.dart';
import '../../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../../core/constant/app_colors.dart';
import '../../../../../core/constant/app_svg.dart';
import '../../../../../data/models/overrall_model.dart';
import '../../../../../theme/theme_helper.dart';
import '../../../../list_your_flat_screen/controller/list_your_flat_controller.dart';
import '../../../../list_your_flat_screen/view/sub_widget/rent_per_person.dart';
import '../../controller/list_your_flat_doc_update_controller.dart';

class ListYourFlatUpdateScreen extends StatefulWidget {
  final String docId;
  ListYourFlatUpdateScreen({required this.docId, super.key});

  @override
  State<ListYourFlatUpdateScreen> createState() => _ListYourFlatUpdateScreenState();
}

class _ListYourFlatUpdateScreenState extends State<ListYourFlatUpdateScreen> {
  final ListYourFlatDocUpdateController controller = Get.put(ListYourFlatDocUpdateController());

  final List<Map<String, String>> listings = [];
  final CurrentUserController currentUserController = Get.put(CurrentUserController());
  final TextEditingController textEditingController = TextEditingController();

  bool isCreateEnabled = false;

  bool isClearEnabled = false;

  ListYourFlat? flatData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    controller.isInitialized.value = false;
    fetchFlatData();
  }

  Future<void> fetchFlatData() async {
    try {
      // Fetch the document from Firestore using the provided docId
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('Users')
          .doc(currentUserController.currentUserData.value?.userData.userId) // Replace with the actual userId or fetch dynamically
          .collection('list_your_flats')
          .doc(widget.docId)
          .get();

      if (doc.exists) {

        setState(() {
          flatData = ListYourFlat.fromJson(doc.data() as Map<String, dynamic>);
          isLoading = false;
        });

      } else {
        print('Document does not exist');
      }
    } catch (e) {
      print('Error fetching flat data: $e');
      setState(() {
        isLoading = false;
      });
    }
    finally{

      log("-----------${widget.docId}-------");
      log("-----------${flatData?.flatDescription}-------");

      controller.selectedFlatType.value = flatData!.flatType!;
      controller.flatDescription.value = flatData!.flatDescription!;
      controller.rentPerPersonController.text = flatData!.rentPerPerson!;
      controller.personalImagesUrls.value = flatData!.personalImages!;
      controller.personalVideoUrl.value = flatData!.personalVideo!;
      controller.selectedAmenities.value = flatData!.selectedAmenities!;
      controller.isInitialized.value = true;

    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final TextEditingController bioController =
    TextEditingController(text: controller.flatDescription.value);
    return Scaffold(
      appBar:  PreferredSize(
        preferredSize: Size.fromHeight(height * 0.088),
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
      body: Obx(
          () => controller.isInitialized.value ?  SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical : height * 0.01, horizontal: width * 0.05 ),
            child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: width*0.14),
                  child: Text(
                    'Specify the key features of your flat.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColor.grey.withOpacity(0.9)
                    ),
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
                    Obx(() => Container(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColor.grey.withOpacity(0.5)), // Grey border
                        borderRadius: BorderRadius.circular(10), // Rounded corners
                      ),
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value: controller.selectedFlatType.value == '' ? null : controller.selectedFlatType.value,
                        hint: Text('Flat Type',style: theme.textTheme.bodyLarge ,),
                        underline: SizedBox(),
                        items: [ '1 RK', '1 BHK', '2 BHK', '3 BHK'].map((String type) {
                          return DropdownMenuItem<String>(
                            value: type,
                            child: Text(type),
                          );
                        }).toList(),
                        borderRadius:BorderRadius.circular(10),
                        onChanged: (value) {
                          controller.updateIsReadyToSubmit();
                          controller.updateFlatType(value!);
                          controller.updateIsReadyToSubmit();
                        },
                      ),
                    )),
                    SizedBox(height: height * 0.03),

                    // Flat Description
                    Text('Flat Description', style: theme.textTheme.bodyLarge),
                    SizedBox(height: width*0.001),
                    Text(
                      'Briefly describe your flat in 300 characters.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColor.grey.withOpacity(0.9)
                      ),
                    ),
                    SizedBox(height: 8),
                    TextFormFieldWithContainer.buildTextFieldDescription(
                      maxLine: 5,
                      hintText: 'Write a short description about your flat...',
                      context: context,
                      onChanged: (value) {
                        controller.updateFlatDescription(value);
                        controller.updateIsReadyToSubmit();
                      }, controller: bioController,
                    ),

                    SizedBox(height: height * 0.03),

                    // Monthly Rent Per Person
                    Text('Monthly Rent Per Person:',  style: theme.textTheme.bodyLarge),
                    SizedBox(height: 8),
                    RentPerPerson(controller: controller.rentPerPersonController, onChanged: (value){ controller.updateIsReadyToSubmit();},),
                    SizedBox(height: height * 0.03),

                    // Amenities Section
                    Text('Amenities',  style: theme.textTheme.bodyLarge),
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

                    // Upload2PhotosFlatWidget(personalImages: controller.personalImages,),

                    Upload2PhotosFlatUpdateWidget(personalImages: controller.personalImages,personalImagesUrls : controller.personalImagesUrls),

                    SizedBox(height: height * 0.02),

                    Text('Upload Flat Video : ',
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

                    // Upload1VideoWidget(),
                    Upload1VideoWidgetUp(personalVideo: controller.personalVideo, personalVideoUrl: controller.personalVideoUrl),

                    SizedBox(height: height * 0.02),


                  ],
                ),
              ],
            ),

          ),
        ) : const Center(
            child : CircularProgressIndicator()
          ),
      ),

      bottomNavigationBar: Obx(() {
        return   Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0), // Adjusts horizontal margin
        child: ElevatedButton(
        style: ElevatedButton.styleFrom(
        backgroundColor: controller.isReadyToSubmit.value ?theme.primaryColor : Colors.grey, // Replace with your preferred button color
        padding: EdgeInsets.symmetric(vertical: width*0.07), // Adjusts vertical padding
        shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8), // Rounded corners
        ),
        ),
        onPressed: controller.isReadyToSubmit.value
            ? () async {
          try {
            await controller.saveFlatData(context, docId: widget.docId);
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(e.toString())),
            );
          }
        }  : (){  },
        child: Obx(
        ()=> controller.isSaved.value ? const CircularProgressIndicator(color: Colors.white,) :  const Text(
        'Save Changes',
        style: TextStyle(
        fontSize: 18,
        color: Colors.white,
        fontWeight: FontWeight.w400, // Optional, if you want bold text
        ),
        ),
        ),
        ),
        );
      }),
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
            ), ),
          ],
        ),
      )),
    );

  }


}
