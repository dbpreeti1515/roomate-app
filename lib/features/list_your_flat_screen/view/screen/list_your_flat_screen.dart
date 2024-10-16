import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:roomate/features/tell_us_about_yourself/view/widget/text_form_field.dart';
import '../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/list_your_flat_controller.dart';
import '../widget/rent_per_person.dart';

class ListYourFlatScreen extends StatelessWidget {
  final ListYourFlatController controller = Get.put(ListYourFlatController());
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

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
                      // onChanged: (value) {
                      //   controller.updateFlatDescription(value);
                      // },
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

                  ],
                ),
              ],
            ),

        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            // Handle form submission
          },
          child: Text('Submit'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            padding: EdgeInsets.symmetric(vertical: 16),
            textStyle: TextStyle(fontSize: 18),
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
