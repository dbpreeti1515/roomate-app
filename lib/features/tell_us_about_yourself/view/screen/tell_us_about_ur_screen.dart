import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/tell_us_about_ur_controller.dart';
import '../widget/text_form_field.dart';

class TellMeAboutUrScreen extends StatelessWidget {
  final TellMeAboutUrController controller = Get.put(TellMeAboutUrController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text('Tell Me About Yourself'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height * 0.02),
            TextFormFieldWithContainer.buildTextField(
                label: "Full Name : ", hintText: "Full Name ", context: context),
            SizedBox(height: height * 0.02),
            Row(
              children: [
                  Expanded(
                  child: TextField(
                    decoration: InputDecoration(labelText: 'Day'),
                    keyboardType: TextInputType.number,
                  ),
                ),
                SizedBox(width: width * 0.02),
                  Expanded(
                  child: TextField(
                    decoration: InputDecoration(labelText: 'Month'),
                    keyboardType: TextInputType.number,
                  ),
                ),
                SizedBox(width: width * 0.02),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(labelText: 'Year'),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            SizedBox(height: height * 0.02),
            Row(
              children: [
                Expanded(
                  child: Obx(() => RadioListTile(
                    title: Text('Male'),
                    value: 'Male',
                    groupValue: controller.gender.value,
                    onChanged: (value) {
                      controller.updateGender(value.toString());
                    },
                  )),
                ),
                Expanded(
                  child: Obx(() => RadioListTile(
                    title: Text('Female'),
                    value: 'Female',
                    groupValue: controller.gender.value,
                    onChanged: (value) {
                      controller.updateGender(value.toString());
                    },
                  )),
                ),
                Expanded(
                  child: Obx(() => RadioListTile(
                    title: Text('Non-Binary'),
                    value: 'Non-Binary',
                    groupValue: controller.gender.value,
                    onChanged: (value) {
                      controller.updateGender(value.toString());
                    },
                  )),
                ),
              ],
            ),
            SizedBox(height: height * 0.02),
            TextField(
              decoration: InputDecoration(
                labelText: 'Add Your Bio',
                hintText: 'Describe yourself...',
              ),
              maxLines: 3,
              onChanged: controller.updateBio,
            ),
            SizedBox(height: height * 0.02),
            TextField(
              decoration: InputDecoration(
                labelText: 'Location',
                prefixIcon: Icon(Icons.location_on),
              ),
              onChanged: controller.updateLocation,
            ),
            SizedBox(height: height * 0.02),
            Text('Upload Personal Images'),
            SizedBox(height: height * 0.02),
            Obx(() => Row(
              children: List.generate(
                2,
                    (index) => Expanded(
                  child: GestureDetector(
                    onTap: () {
                      // Implement image picker functionality
                    },
                    child: Container(
                      height: height * 0.1,
                      width: width * 0.4,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: controller.personalImages.length > index
                          ? Image.network(controller.personalImages[index])
                          : Icon(Icons.add_a_photo),
                    ),
                  ),
                ),
              ),
            )),
            SizedBox(height: height * 0.02),
            Text('Select Your Interests:'),
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: List.generate(
                interests.length,
                    (index) => Obx(() => ChoiceChip(
                  label: Text(interests[index]),
                  selected: controller.selectedInterests
                      .contains(interests[index]),
                  onSelected: (selected) {
                    controller.selectInterest(interests[index]);
                  },
                )),
              ),
            ),
            SizedBox(height: height * 0.05),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Implement submit functionality
                },
                child: Text('Submit'),
              ),
            ),
            SizedBox(height: height * 0.05),
          ],
        ),
      ),
    );

   }

  // Sample interests list
  final List<String> interests = [
    'Skin Care',
    'Drawing',
    'Gardening',
    'Movie/Web Series',
    'Photography',
    'Traveling',
    'Camping',
    'Gym',
    'Writing',
    'Reading',
    'Cooking',
    'Video Games',
    'Trading',
    'Card Games',
    'Music',
    'Socializing',
    'Shopping',
    'Yoga',
    'Dancing',
    'Board Games',
  ];

}
