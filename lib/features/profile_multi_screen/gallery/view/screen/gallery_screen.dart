import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/common/upload_1_video.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/core/common/upload_2_photos.dart';
import 'package:roomate/theme/theme_helper.dart';
import '../../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../tell_us_about_yourself/view/widget/text_form_field.dart';
import '../../../profile_details/view/widget/my_choice_clip_profile_detail.dart';
import '../../../profile_details/view/widget/profile_updated_dialog.dart';
import '../../../profile_details/view/widget/text_form_field_profile_detail.dart';
import '../../controller/gallery_controller.dart';


class GalleryScreen extends StatelessWidget {
  final GalleryController controller = Get.put(GalleryController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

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
                      Upload2PhotosWidget(personalImages: controller.personalImages,),

                      SizedBox(height: height*0.05,),

                      Text('Upload Flat Images : ',
                        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),),
                      SizedBox(height: height * 0.01),
                      Text('*Upload 2 Flat Photos',
                        style: theme.textTheme.bodySmall,),
                      SizedBox(height: height*0.01,),
                      Upload2PhotosWidget(personalImages: controller.personalImages,),


                      SizedBox(height: height*0.05,),

                      Text('Upload Flat Video : ',
                        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),),
                      SizedBox(height: height * 0.01),
                      Text('*Upload 1 Video',
                        style: theme.textTheme.bodySmall,),
                      SizedBox(height: height*0.01,),
                      Upload1VideoWidget(personalVideo: controller.personalImages,),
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
            onPressed: () {
              showProfileUpdatedDialog(context,"Media Gallery Updated !","Your media gallery has been update ! New Photos and videos will give potential roommates a better glimpse into your life and flat.");
            },
            child: const Text(
              'Save Changes',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.w400, // Optional, if you want bold text
              ),
            ),
          ),
        )
        ,
      ),
    );
  }
}