// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:roomate/core/common/common_widget.dart';
// import 'package:roomate/core/common/controller/current_user_controller.dart';
// import 'package:roomate/core/constant/app_svg.dart';
// import 'package:roomate/core/routes/route_constant.dart';
// import 'package:roomate/features/tell_us_about_yourself/view/widget/my_choice_clip.dart';
// import 'package:roomate/core/common/upload_2_photos.dart';
// import 'package:roomate/theme/theme_helper.dart';
// import '../../../../../core/components/appbar/inner_app_bar.dart';
// import '../../../../../data/models/overrall_model.dart';
// import '../../../../tell_us_about_yourself/view/widget/text_form_field.dart';
// import '../../controller/profile_detail_controller.dart';
// import '../widget/my_choice_clip_profile_detail.dart';
// import '../widget/profile_updated_dialog.dart';
// import '../widget/text_form_field_profile_detail.dart';
//
//
// class ProfileDetailScreen extends StatelessWidget {
//   final ProfileDetailController controller = Get.put(ProfileDetailController());
//   CurrentUserController currentUserController = Get.put(CurrentUserController());
//
//   @override
//   Widget build(BuildContext context) {
//     TellUsAboutYourself tellusList = currentUserController.currentUserData.value!.tellUsAboutYourself;
//
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     final TextEditingController bioController =
//     TextEditingController(text: controller.bio.value);
//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(height * 0.08),
//         child: InnerAppBar(
//           title: 'Profile Details',
//           isBack: true,
//           arrowColor: Colors.black,
//           centerTitle: true,
//           onTap: () => Navigator.pop(context),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             SizedBox(height: height * 0.02),
//
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 40),
//               child: Text(
//                   textAlign: TextAlign.center,
//                   style: theme.textTheme.bodyLarge,
//                   "Complete Your Profile to help others know you better"
//               ),
//             ),
//
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 TextFormFieldWithContainerProfileDetails.buildTextField(
//                     label: "Full Name : ", hintText: "Full Name ", context: context ,
//                     style:  theme.textTheme.bodyLarge),
//                 SizedBox(height: height * 0.02),
//                 Text('Date Of Birth : ' , style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),),
//                 SizedBox(height: height * 0.01),
//                 Row(
//                   children: [
//                     TextFormFieldWithContainerProfileDetails.buildTextFieldDayMonthYear(
//                         label: "Day", hintText: "DD", isKeyboardNum: true,
//                         context: context ,
//                         screenSize: width*0.125,
//                         style:  theme.textTheme.bodyLarge),
//                     SizedBox(width: width * 0.02),
//                     TextFormFieldWithContainerProfileDetails.buildTextFieldDayMonthYear(
//                         label: "Month", hintText: "MM",
//                         screenSize: width*0.125,
//                         isKeyboardNum: true,context: context ,
//                         style:  theme.textTheme.bodyLarge),
//                     SizedBox(width: width * 0.02),
//                     TextFormFieldWithContainerProfileDetails.buildTextFieldDayMonthYear(
//                         label: "Year", hintText: "YYYY", context: context ,
//                         screenSize: width*0.165,
//                         isKeyboardNum: true,
//                         style:  theme.textTheme.bodyLarge),
//                     SizedBox(width: width * 0.02),
//                   ],
//                 ),
//                 SizedBox(height: height * 0.02),
//                 Text('Gender : ' , style: theme.textTheme.bodyLarge,),
//                 SizedBox(height: height * 0.01),
//                 Column(
//                   children: [
//                     Obx(() => RadioListTile(
//                       title: Text('Male',style: theme.textTheme.bodyLarge,),
//                       value: 'Male',
//                       groupValue: controller.gender.value,
//                       onChanged: (value) {
//                         controller.updateGender(value.toString());
//                       },
//                     )),
//
//                     Obx(() => RadioListTile(
//                       title: Text('Female'),
//                       value: 'Female',
//                       groupValue: controller.gender.value,
//                       onChanged: (value) {
//                         controller.updateGender(value.toString());
//                       },
//                     )),
//
//                     Obx(() => RadioListTile(
//                       title: Text('Non-Binary'),
//                       value: 'Non-Binary',
//                       groupValue: controller.gender.value,
//                       onChanged: (value) {
//                         controller.updateGender(value.toString());
//                       },
//                     )),
//                   ],
//                 ),
//                 SizedBox(height: height * 0.02),
//                 Text('Add Your Bio : ',
//                   style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),),
//                 SizedBox(height: height * 0.01),
//                 Text('Describe yourself in a few words to let others know who you are!',
//                   style: theme.textTheme.bodySmall,),
//                 SizedBox(height: height*0.01,),
//                 TextFormFieldWithContainer.buildTextFieldDescription(
//                   hintText: " Write a short description about yourself...",
//                   context: context ,
//                   screenSize: width*0.12,
//                   style:  theme.textTheme.bodyLarge,
//                   onChanged: (value) {
//                   controller.updateBio(value);
//                    },
//                   controller: bioController,
//                 ),
//                 SizedBox(height: height * 0.02),
//                 Text('Location : ',
//                   style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),),
//                 SizedBox(height: height * 0.01),
//                 TextFormFieldWithContainer.buildTextFieldWithPrefix(
//                     hintText: 'Location', context: context, svgIcon: AppSvg.location_circle
//                 ),
//                 SizedBox(height: height * 0.02),
//                 SizedBox(height: height * 0.02),
//                 Text('Upload Personal Images : ',
//                   style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),),
//                 SizedBox(height: height * 0.01),
//                 Text('*Upload 2 Personal Photos',
//                   style: theme.textTheme.bodySmall,),
//                 SizedBox(height: height*0.01,),
//
//                 // Obx(() => Row(
//                 //   children: List.generate(
//                 //     2,
//                 //     (index) => GestureDetector(
//                 //         onTap: () {
//                 //           // Implement image picker functionality
//                 //         },
//                 //         child: Padding(
//                 //           padding: EdgeInsets.symmetric(horizontal: width*0.02),
//                 //           child: Card(
//                 //             elevation: 2,
//                 //             child: Container(
//                 //               height: height * 0.2,
//                 //               width: width * 0.37,
//                 //               child: Stack(
//                 //                 children: [
//                 //                   Container(
//                 //                     height: height * 0.2,
//                 //                     width: width * 0.37,
//                 //                     decoration: BoxDecoration(
//                 //                       color: Colors.grey.withOpacity(0.1),
//                 //                       border: Border.all(color: Colors.white),
//                 //                       borderRadius: BorderRadius.circular(8),
//                 //                     ),
//                 //                     child: controller.personalImages.length > index
//                 //                         ? Image.network(controller.personalImages[index])
//                 //                         : Padding(padding: EdgeInsets.all(width*0.12),child: SvgPicture.asset(AppSvg.upload_photos),),
//                 //                   ),
//                 //                   Align(alignment: Alignment.topRight,  child: Icon(Icons.more_vert, color: Colors.grey,))
//                 //                 ],
//                 //               ),
//                 //             )
//                 //           ),
//                 //         ),
//                 //       ),
//                 //   ),
//                 // )),
//                 Upload2PhotosWidget(personalImages: controller.personalImages,),
//
//                 SizedBox(height: height * 0.02),
//                 Text('Select Your Interests:', style:
//                 theme.textTheme.bodyLarge?.copyWith(
//                     fontWeight: FontWeight.w600
//                 ),),
//                 SizedBox(height: height * 0.02),
//                 // Wrap(
//                 //   spacing: 8.0,
//                 //   runSpacing: 8.0,
//                 //   children: List.generate(
//                 //     interests.length,
//                 //         (index) => Obx(() => ChoiceChip(
//                 //           checkmarkColor: Colors.white,
//                 //       label: Row(
//                 //         mainAxisSize: MainAxisSize.min,
//                 //         children: [
//                 //           SvgPicture.asset(
//                 //             AppSvg.email_black
//                 //           ),
//                 //           SizedBox(width: 10,),
//                 //           Text(interests[index]),
//                 //         ],
//                 //       ),
//                 //       selected: controller.selectedInterests
//                 //           .contains(interests[index]),
//                 //       onSelected: (selected) {
//                 //         controller.selectInterest(interests[index]);
//                 //       },
//                 //     )),
//                 //   ),
//                 // ),
//                 Obx(() => Wrap(
//                   spacing: 6, // Adjusted for more filters per row
//                   runSpacing: 6, // Vertical space between rows
//                   children: [
//                     ...MyChoiceClipProfileDetail.buildServiceList(controller.services, context),
//                   ],
//                 )),
//                 SizedBox(height: height * 0.05),
//
//                 SizedBox(height: height * 0.05),
//               ],
//             ),
//
//           ],
//         ),
//       ),
//       bottomNavigationBar: InkWell(
//         onTap: (){
//           context.pushNamed(RouteConstants.upload_your_profile_picture_screen);
//         },
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0), // Adjusts horizontal margin
//           child: ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: theme.primaryColor, // Replace with your preferred button color
//               padding: EdgeInsets.symmetric(vertical: width*0.07), // Adjusts vertical padding
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8), // Rounded corners
//               ),
//             ),
//             onPressed: () {
//               showProfileUpdatedDialog(context,"Profile Updated !","Your profile details have been successfully updated.");
//             },
//             child: const Text(
//               'Save Changes',
//               style: TextStyle(
//                 fontSize: 18,
//                 color: Colors.white,
//                 fontWeight: FontWeight.w400, // Optional, if you want bold text
//               ),
//             ),
//           ),
//         )
//         ,
//       ),
//     );
//   }
//
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart'; 
import '../../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../../core/routes/route_constant.dart';
import '../../../../../core/snackBar/mySncakBar.dart';
import '../../../../../theme/theme_helper.dart';
import '../../../../tell_us_about_yourself/view/widget/bio_field_tell_us_screen.dart';
import '../../../../tell_us_about_yourself/view/widget/dob_tell_us_widget.dart';
import '../../../../tell_us_about_yourself/view/widget/full_name_field_tell_us_widget.dart';
import '../../../../tell_us_about_yourself/view/widget/gender_section_tell_us_widget.dart';
import '../../../../tell_us_about_yourself/view/widget/interests_selection_tell_us_widget.dart';
import '../../../../tell_us_about_yourself/view/widget/upload_personal_images_tell_us_widget.dart';
import '../../controller/profile_detail_controller.dart';
import '../widget/location_field_profile_detail.dart';

class ProfileDetailScreen extends StatefulWidget {
  const ProfileDetailScreen({super.key});

  @override
  State<ProfileDetailScreen> createState() => _ProfileDetailScreenState();
}

class _ProfileDetailScreenState extends State<ProfileDetailScreen> {
  final ProfileDetailController controller = Get.put(ProfileDetailController());
  final CurrentUserController currentUserController = Get.put(CurrentUserController());

  @override
  void initState() {
    super.initState();
      try {

        var tellUsList = currentUserController.currentUserData.value?.tellUsAboutYourself;

        if (tellUsList != null) {
          controller.fullNameController.text = tellUsList.fullName ?? '';
          controller.dayOfBirth.value = tellUsList.dayOfBirth ?? '';
          controller.monthOfBirth.value = tellUsList.monthOfBirth ?? '';
          controller.yearOfBirth.value = tellUsList.yearOfBirth ?? '';
          controller.gender.value = tellUsList.gender ?? '';
          controller.bio.value = tellUsList.bio ?? '';
          controller.location.value = tellUsList.location ?? '';
          controller.latitude.value = tellUsList.latitude ?? '';
          controller.longitude.value = tellUsList.longitude ?? '';
          controller.personalImagesUrls.value = tellUsList.personalImages ?? [];
          controller.selectedServiceTypes.value = tellUsList.selectedServiceTypes ?? [];
          controller.selectedServiceTypes.refresh();
          print("-----------------${controller.selectedServiceTypes.value} ${tellUsList.selectedServiceTypes}---------");
          // print("-----------------${tellUsList.fullName} ${tellUsList.bio}");
        } else {
          print("tellUsList is not initialized or is null");
        }
      }catch(e){

      }
    finally{
      controller.isInitialised.value = true;
    }


  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(
      () => Stack(
        children: [
      Scaffold(
            appBar: PreferredSize(
            preferredSize: Size.fromHeight(height * 0.08),
        child: InnerAppBar(
        title: 'Profile Details',
        isBack: true,
        arrowColor: Colors.black,
        centerTitle: true,
        onTap: () => Navigator.pop(context),
        ),
        ),
        
          body: Obx(
              ()=>controller.isInitialised.value ? SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: width * 0.034),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: height * 0.02),
        
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge,
                          "Complete Your Profile to help others know you better"
                      ),
                    ),
                    FullNameFieldProfileWidget(),
                    DobProfileWidget(width: width),
                    GenderSelectionProfileWidget(controller: controller),
                    BioFieldProfileWidget(width: width),
                    LocationFieldProfileDetail(),
                    UploadPersonalImagesProfileWidget(controller: controller),
                    InterestsSelectionProfileWidget(controller: controller),
                  ],
                ),
              ),
            ) : Center(child: CircularProgressIndicator(),),
          ),
        //
          bottomNavigationBar: Obx(
                ()=>controller.isInitialised.value ? Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 16.0,vertical: height*0.02), // Adjusts horizontal margin
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.primaryColor, // Replace with your preferred button color
                      padding: EdgeInsets.symmetric(vertical: width*0.07), // Adjusts vertical padding
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8), // Rounded corners
                      ),
                    ),
                    onPressed: () {

                      controller.isProfileComplete()  ?
                         controller.saveUserDataToFirebase(context)
                          : MySnackBar.showError(message: "Please Fill all the details", context: context);


                      },
                    child: controller.isSaved.value ?
        
                       CircularProgressIndicator(color: Colors.white,strokeWidth: 3,)
                    :  const Text(
                      'Save Changes',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w400, // Optional, if you want bold text
                      ),
        
                    ),
                  ),
                ) : const SizedBox(),
          ),
        ),
        if (controller.isSaved.value)
            Container(
              color: Colors.black.withOpacity(0.5),
            ),
        ] 
      ),
    );

  }
}
