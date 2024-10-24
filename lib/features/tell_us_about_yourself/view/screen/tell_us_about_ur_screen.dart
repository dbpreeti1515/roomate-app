import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/constant/app_svg.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/my_choice_clip.dart';
import 'package:roomate/core/common/upload_2_photos.dart';
import 'package:roomate/theme/theme_helper.dart';
import '../../../../core/components/appbar/inner_app_bar.dart';
import '../../controller/tell_us_about_ur_controller.dart';
import '../widget/text_form_field.dart';

class TellMeAboutUrScreen extends StatelessWidget {
  final TellMeAboutUrController controller = Get.put(TellMeAboutUrController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.08),
        child: InnerAppBar(
          title: 'Tell Me About Yourself',
          isBack: false,
          centerTitle: true,
          onTap: () => context.go('/home?index=4'),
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
                  "Complete Your Profile to help others know you better"
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormFieldWithContainer.buildTextField(
                    label: "Full Name : ", hintText: "Full Name ", context: context ,
                    style:  theme.textTheme.bodyLarge),
                SizedBox(height: height * 0.02),
                Text('Date Of Birth : ' , style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),),
                SizedBox(height: height * 0.01),
                Row(
                  children: [
                    TextFormFieldWithContainer.buildTextFieldDayMonthYear(
                        label: "Day", hintText: "DD", isKeyboardNum: true,
                        context: context ,
                        screenSize: width*0.125,
                        style:  theme.textTheme.bodyLarge),
                    SizedBox(width: width * 0.02),
                    TextFormFieldWithContainer.buildTextFieldDayMonthYear(
                        label: "Month", hintText: "MM",
                        screenSize: width*0.125,
                        isKeyboardNum: true,context: context ,
                        style:  theme.textTheme.bodyLarge),
                    SizedBox(width: width * 0.02),
                    TextFormFieldWithContainer.buildTextFieldDayMonthYear(
                        label: "Year", hintText: "YYYY", context: context ,
                        screenSize: width*0.165,
                        isKeyboardNum: true,
                        style:  theme.textTheme.bodyLarge),
                    SizedBox(width: width * 0.02),
                  ],
                ),
                SizedBox(height: height * 0.02),
                Text('Gender : ' , style: theme.textTheme.bodyLarge,),
                SizedBox(height: height * 0.01),
                Column(
                  children: [
                    Obx(() => RadioListTile(
                      title: Text('Male',style: theme.textTheme.bodyLarge,),
                      value: 'Male',
                      groupValue: controller.gender.value,
                      onChanged: (value) {
                        controller.updateGender(value.toString());
                      },
                    )),

                    Obx(() => RadioListTile(
                      title: Text('Female'),
                      value: 'Female',
                      groupValue: controller.gender.value,
                      onChanged: (value) {
                        controller.updateGender(value.toString());
                      },
                    )),

                    Obx(() => RadioListTile(
                      title: Text('Non-Binary'),
                      value: 'Non-Binary',
                      groupValue: controller.gender.value,
                      onChanged: (value) {
                        controller.updateGender(value.toString());
                      },
                    )),
                  ],
                ),
                SizedBox(height: height * 0.02),
                Text('Add Your Bio : ',
                  style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),),
                SizedBox(height: height * 0.01),
                Text('Describe yourself in a few words to let others know who you are!',
                style: theme.textTheme.bodySmall,),
                SizedBox(height: height*0.01,),
                TextFormFieldWithContainer.buildTextFieldDescription(
                  hintText: " Write a short description about yourself...",
                    context: context ,
                    screenSize: width*0.12,
                    style:  theme.textTheme.bodyLarge,
                ),
                SizedBox(height: height * 0.02),
                Text('Location : ',
                  style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),),
                SizedBox(height: height * 0.01),
                TextFormFieldWithContainer.buildTextFieldWithPrefix(
                 hintText: 'Location', context: context, svgIcon: AppSvg.location_circle
                ),
                SizedBox(height: height * 0.02),
                SizedBox(height: height * 0.02),
                Text('Upload Personal Images : ',
                  style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),),
                SizedBox(height: height * 0.01),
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
                Text('Select Your Interests:', style:
                  theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600
                  ),),
                SizedBox(height: height * 0.02),
                // Wrap(
                //   spacing: 8.0,
                //   runSpacing: 8.0,
                //   children: List.generate(
                //     interests.length,
                //         (index) => Obx(() => ChoiceChip(
                //           checkmarkColor: Colors.white,
                //       label: Row(
                //         mainAxisSize: MainAxisSize.min,
                //         children: [
                //           SvgPicture.asset(
                //             AppSvg.email_black
                //           ),
                //           SizedBox(width: 10,),
                //           Text(interests[index]),
                //         ],
                //       ),
                //       selected: controller.selectedInterests
                //           .contains(interests[index]),
                //       onSelected: (selected) {
                //         controller.selectInterest(interests[index]);
                //       },
                //     )),
                //   ),
                // ),
                Obx(() => Wrap(
                  spacing: 6, // Adjusted for more filters per row
                  runSpacing: 6, // Vertical space between rows
                  children: [
                    ...MyChoiceClip.buildServiceList(controller.services, context),
                  ],
                )),
                SizedBox(height: height * 0.05),

                SizedBox(height: height * 0.05),
              ],
            ),

          ],
        ),
      ),
      bottomNavigationBar: InkWell(
        onTap: (){
         context.pushNamed(RouteConstants.upload_your_profile_picture_screen);
        },
        child: Container(
          color: Colors.white,
          height: height*0.1,
          child: Container(
            margin:  EdgeInsets.only(right: width*0.05, bottom: width*0.02),
            child: Align(
              alignment: Alignment.bottomRight,
              child:  CircleAvatar(
                backgroundColor: Colors.black87.withOpacity(0.6),
                radius: width*0.06,
                child: Icon(Icons.arrow_forward_ios, color: Colors.white,),
              ),
            ),
          ),
        ),
      ),
    );
   }



}
