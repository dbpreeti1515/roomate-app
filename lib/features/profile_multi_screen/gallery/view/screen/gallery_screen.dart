import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/common/upload_1_video.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/core/common/upload_2_photos.dart';
import 'package:roomate/theme/theme_helper.dart';
import '../../../../../core/common/controller/current_user_controller.dart';
import '../../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../tell_us_about_yourself/view/widget/text_form_field.dart';
import '../../../profile_details/view/widget/my_choice_clip_profile_detail.dart';
import '../../../../../core/snackBar/mySncakBar.dart';
import '../../../profile_details/view/widget/text_form_field_profile_detail.dart';
import '../../controller/gallery_controller.dart';
import '../../../../tell_us_about_yourself/view/widget/upload_personal_images_tell_us_widget.dart';
import '../widget/video_player_update.dart';

class GalleryScreen extends StatefulWidget {
  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {

  final GalleryController controller = Get.put(GalleryController());
  final CurrentUserController currentUserController = Get.put(CurrentUserController());

  @override
  void initState() {
    super.initState();
    // Delay the execution until after the build is complete
    try {

      var tellUsList = currentUserController.currentUserData.value?.tellUsAboutYourself;
      var listYourFlat = currentUserController.currentUserData.value?.listYourFlat;

      if (tellUsList != null && listYourFlat!=null) {
        controller.personalImagesUrls.value = tellUsList.personalImages ?? [];
        controller.personalFlatImagesUrls.value = listYourFlat.personalImages ?? [];
        controller.personalFlatVideoUrl.value = listYourFlat.personalVideo ?? '';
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
    print('-------------------${controller.personalFlatVideoUrl.value}');

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.08),
        child: InnerAppBar(
          title: 'Gallery',
          isBack: true,
          arrowColor: Colors.black,
          centerTitle: true,
          onTap: () => Navigator.pop(context),

        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            SizedBox(height: height * 0.02),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge,
                  "Upload, Preview, and Organize your media with ease."
              ),
            ),
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  SizedBox(height: height * 0.04),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Upload Personal Images : ',
                        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),),
                      SizedBox(height: height * 0.01),
                      Text('*Upload 2 Personal Photos',
                        style: theme.textTheme.bodySmall,),
                      SizedBox(height: height*0.01,),
                      // Upload2PhotosWidget(personalImages: controller.personalImages,)
                      Upload2PhotosProfileUpdateWidget(personalImages: controller.personalImages,personalImagesUrls : controller.personalImagesUrls),
                      SizedBox(height: height*0.05,),

                      Text('Upload Flat Images : ',
                        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),),
                      SizedBox(height: height * 0.01),
                      Text('*Upload 2 Flat Photos',
                        style: theme.textTheme.bodySmall,),
                      SizedBox(height: height*0.01,),
                      Upload2PhotosFlatUpdateWidget(personalImages: controller.personalFlatImages,personalImagesUrls : controller.personalFlatImagesUrls),

                      SizedBox(height: height*0.05,),

                      Text('Upload Flat Video : ',
                        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),),
                      SizedBox(height: height * 0.01),
                      Text('*Upload 1 Video',
                        style: theme.textTheme.bodySmall,),
                      SizedBox(height: height*0.01,),
                      Upload1VideoWidgetUp(personalVideo: controller.personalFlatVideoUrl, personalVideoUrl: controller.personalFlatVideoUrl,),
                      SizedBox(height: height*0.01,),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: InkWell(
        onTap: (){
          context.pushNamed(RouteConstants.upload_your_profile_picture_screen);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0), // Adjusts horizontal margin
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.primaryColor, // Replace with your preferred button color
              padding: EdgeInsets.symmetric(vertical: width*0.07), // Adjusts vertical padding
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8), // Rounded corners
              ),
            ),
            onPressed: ()  async {

              if(controller.isProfileComplete() && !controller.isSaved.value ){

                await  controller.saveUserDataToFirebasePersonal(context);
                await  controller.saveUserDataToFirebaseFlat(context);
                await  controller.saveUserDataToFirebaseFlatVideo(context);

              } else MySnackBar.showError(message: "Please Fill all the details", context: context);

            },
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
        )
        ,
      ),
    );
  }
}