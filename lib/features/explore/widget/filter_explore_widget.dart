import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/common/common_widget.dart';
import '../../../../theme/theme_helper.dart';
import '../../../core/constant/app_images.dart';
import '../../tell_us_about_yourself/view/widget/my_choice_clip.dart';

class FilterExploreController extends GetxController {
  // Reactive variables for range sliders (min and max values)
  Rx<RangeValues> locationRange = RangeValues(1, 20).obs; // Default range for location slider
  Rx<RangeValues> rentRange = RangeValues(2000, 10000).obs;   // Default range for rent slider

  // Text controllers for manual input
  TextEditingController locationMinController = TextEditingController();
  TextEditingController locationMaxController = TextEditingController();
  TextEditingController rentMinController = TextEditingController();
  TextEditingController rentMaxController = TextEditingController();

  // Reactive variables for gender checkboxes
  RxBool isMaleSelected = false.obs;
  RxBool isFemaleSelected = false.obs;
  RxBool isNonBinarySelected = false.obs;

  var services = [
    {'title': 'Skin Care', 'icon': AppImage.skin_care},
    {'title': 'Drawing', 'icon': AppImage.drawing},
    {'title': 'Gardening', 'icon': AppImage.gardening},
    {'title': 'Movie/Web Series', 'icon': AppImage.movie_and_web},
    {'title': 'Photography', 'icon': AppImage.photography},
    {'title': 'Traveling', 'icon': AppImage.traveling},
    {'title': 'Camping', 'icon': AppImage.camping},
    {'title': 'Gym', 'icon': AppImage.gym},
    {'title': 'Writing', 'icon': AppImage.reading_video_game},
    {'title': 'Reading', 'icon': AppImage.reading_video_game},
    {'title': 'cooking', 'icon': AppImage.cooking},
    {'title': ' Video Game', 'icon': AppImage.reading_video_game},
    {'title': 'Trading', 'icon': AppImage.trading},
    {'title': 'Card Game', 'icon': AppImage.card_game},
    {'title': 'Music', 'icon': AppImage.music},
    {'title': 'Socializing', 'icon': AppImage.socializing},
    {'title': 'Shoping', 'icon': AppImage.shoping},
    {'title': 'Dancing', 'icon': AppImage.dancing},
    {'title': 'Board Game', 'icon': AppImage.board_game},
    {'title': 'Long Drive', 'icon': AppImage.long_drive},
    {'title': 'Riding', 'icon': AppImage.riding},
    {'title': 'Fashion', 'icon': AppImage.fashion},
    // {'title': 'Carpenter', 'icon': AppSvg.carpenter},
    // {'title': 'CCTV/Satellite/Alarms', 'icon': AppSvg.cctv},
    // {'title': 'Cleaner', 'icon': AppSvg.clean},
    // {'title': 'Curtains', 'icon': AppSvg.curtains},
    // {'title': 'Mobility Service', 'icon': AppSvg.mobilityService},
    // {'title': 'Drainage Specialist', 'icon': AppSvg.drainageSpecialist},
    // {'title': 'Driveway', 'icon': AppSvg.driveway},
    // {'title': 'Electrician', 'icon': AppSvg.electrician},
    // {'title': 'Electrical Installation', 'icon': AppSvg.electricalInstallation},
    // {'title': 'Energy Efficiency', 'icon': AppSvg.energyEfficiency},
    // {'title': 'Fire Systems', 'icon': AppSvg.fireSystem},
    // {'title': 'Flooring', 'icon': AppSvg.flooring},
    // {'title': 'Future Assembly', 'icon': AppSvg.futureAssembly},
    // {'title': 'Gardener', 'icon': AppSvg.gardening},
    // {
    //   'title': 'Installation & Maintenance',
    //   'icon': AppSvg.installationMaintainence
    // },
    // {'title': 'Handyman', 'icon': AppSvg.handyman},
    // {'title': 'Heat Pump', 'icon': AppSvg.heatPump},
    // {'title': 'Heating', 'icon': AppSvg.heating},
    // {'title': 'Home Accessibility', 'icon': AppSvg.homeAccessibility},
    // {'title': 'Home Safety', 'icon': AppSvg.houseSafety},
    // {'title': 'Interior Designer', 'icon': AppSvg.interiorDesigner},
    // {'title': 'Kitchen Specialist', 'icon': AppSvg.kitchenSpecialist},
    // {'title': 'Locksmith', 'icon': AppSvg.locksmith},
    // {'title': 'Loft Conversion Specialist', 'icon': AppSvg.loftConversion},
    // {'title': 'Metal Fabricator', 'icon': AppSvg.metalFabricator},
    // {'title': 'Packers & Movers', 'icon': AppSvg.packersMovers},
    // {'title': 'Painting', 'icon': AppSvg.painter},
    // {'title': 'Personal Security', 'icon': AppSvg.personalSecurity},
    // {'title': 'Pest Control', 'icon': AppSvg.pestControl},

  ].obs;




  @override
  void onInit() {
    super.onInit();
    // Initialize controllers with default slider values
    locationMinController.text = locationRange.value.start.toStringAsFixed(0);
    locationMaxController.text = locationRange.value.end.toStringAsFixed(0);
    rentMinController.text = rentRange.value.start.toStringAsFixed(0);
    rentMaxController.text = rentRange.value.end.toStringAsFixed(0);
  }
}

class FilterExploreScreen extends StatelessWidget {
  final FilterExploreController controller = Get.put(FilterExploreController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black, size: width * 0.05),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Filters',
          style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w500),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                'CLEAR ALL',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.teal,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Age Range Section
              CW.buildAgeRangeSection(context, title: 'Age Range'),

              Divider(
                height: height*0.1,
                color: Colors.grey.withOpacity(0.4),

              ),


              // Location Range Section with Sliders and Input Fields
              buildRangeSection(
                context,
                'Location',
                controller.locationRange,
                controller.locationMinController,
                controller.locationMaxController,
                unit: 'km',
                minRange: 1,
                maxRange: 20,
              ),

              Divider(
                height: height*0.1,
                color: Colors.grey.withOpacity(0.4),

              ),

              // Rent Range Section with Sliders and Input Fields
              buildRangeSection(
                context,
                'Rent',
                controller.rentRange,
                controller.rentMinController,
                controller.rentMaxController,
                unit: 'Rs',
                minRange: 1000,
                maxRange: 20000,
              ),

              Divider(
                height: height*0.1,
                color: Colors.grey.withOpacity(0.4),

              ),

              // Gender Section
              Text(
                'Gender :',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: width * 0.041,
                ),
              ),
              Obx(
                    () => Row(
                  children: [
                    Checkbox(
                      checkColor: Colors.white,
                      value: controller.isMaleSelected.value,
                      onChanged: (bool? value) {
                        controller.isMaleSelected.value = value ?? false;
                      },
                      activeColor: Colors.teal,
                    ),
                    Text('Male'),
                    Checkbox(
                      checkColor: Colors.white,
                      value: controller.isFemaleSelected.value,
                      onChanged: (bool? value) {
                        controller.isFemaleSelected.value = value ?? false;
                      },
                      activeColor: Colors.teal,
                    ),
                    Text('Female'),
                    Checkbox(
                      checkColor: Colors.white,
                      value: controller.isNonBinarySelected.value,
                      onChanged: (bool? value) {
                        controller.isNonBinarySelected.value = value ?? false;
                      },
                      activeColor: Colors.teal,
                    ),
                    Text('Non-Binary'),
                  ],
                ),
              ),
              Divider(
                height: height*0.1,
                color: Colors.grey.withOpacity(0.4),

              ),

              // Search by Interests Section
              Text(
                'Search By Interests :',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: width * 0.041,
                ),
              ),

              Obx(() => Wrap(
                spacing: 6, // Adjusted for more filters per row
                runSpacing: 6, // Vertical space between rows
                children: [
                  ...MyChoiceClip.buildServiceList(controller.services, context),
                ],
              )),

              SizedBox(
                height: height*0.05,
              )

            ],
          ),
        ),
      ),
      bottomNavigationBar: InkWell(
        onTap: () {
          Navigator.pop(context);
        },
        child: Container(
          color: Colors.teal,
          height: 60,
          child: const Center(
            child: Text(
              'Apply Filters',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  // Method to build range section with sliders and input fields
  Widget buildRangeSection(
      BuildContext context,
      String title,
      Rx<RangeValues> rangeValues,
      TextEditingController minController,
      TextEditingController maxController, {
        required String unit,
        required double minRange,
        required double maxRange,
      }) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$title :',
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: width * 0.041,
          ),
        ),
        Obx(() => Column(
          children: [
            // Slider
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: theme.primaryColor,
                inactiveTrackColor: Colors.grey.shade300,
                thumbColor: theme.primaryColor,
                overlayColor: theme.primaryColor.withOpacity(0.2),
                valueIndicatorColor: theme.primaryColor,
                valueIndicatorTextStyle: const TextStyle(color: Colors.white),
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
                valueIndicatorShape: const PaddleSliderValueIndicatorShape(),
              ),
              child: RangeSlider(
                values: rangeValues.value,
                min: minRange,
                max: maxRange,
                divisions: (maxRange - minRange).toInt(),
                labels: RangeLabels(
                  '${rangeValues.value.start.toStringAsFixed(0)} $unit',
                  '${rangeValues.value.end.toStringAsFixed(0)} $unit',
                ),
                onChanged: (RangeValues values) {
                  minController.text = values.start.toStringAsFixed(0);
                  maxController.text = values.end.toStringAsFixed(0);
                  rangeValues.value = values;
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Minimum input field
                Container(
                  width: width * 0.22,
                  height: height * 0.0451,
                  padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(width * 0.03),
                    border: Border.all(
                      color: Colors.grey,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: minController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: '20',
                            border: InputBorder.none,
                            hintStyle: theme.textTheme.bodyLarge?.copyWith(
                              color: Colors.grey,
                              fontWeight: FontWeight.w500,
                            ),
                            contentPadding: EdgeInsets.only(
                                top: width * 0.01, bottom: width * 0.026, left: width * 0.012),
                          ),
                          onChanged: (value) {
                            double? newMin = double.tryParse(value);
                            if (newMin != null && newMin >= minRange && newMin <= rangeValues.value.end) {
                              rangeValues.value = RangeValues(newMin, rangeValues.value.end);
                            }
                          },
                        ),
                      ),
                      Text(unit, style: theme.textTheme.bodyLarge),
                    ],
                  ),
                ),
                SizedBox(width: width * 0.05),
                Text('-', style: Theme.of(context).textTheme.bodyLarge),
                SizedBox(width: width * 0.05),
                // Maximum input field
                Container(
                  width: width * 0.22,
                  height: height * 0.0451,
                  padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(width * 0.03),
                    border: Border.all(
                      color: Colors.grey,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: maxController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: '20',
                            border: InputBorder.none,
                            hintStyle: theme.textTheme.bodyLarge?.copyWith(
                              color: Colors.grey,
                              fontWeight: FontWeight.w500,
                            ),
                            contentPadding: EdgeInsets.only(
                                top: width * 0.01, bottom: width * 0.026, left: width * 0.012),
                          ),
                          onChanged: (value) {
                            double? newMax = double.tryParse(value);
                            if (newMax != null && newMax >= rangeValues.value.start && newMax <= maxRange) {
                              rangeValues.value = RangeValues(rangeValues.value.start, newMax);
                            }
                          },
                        ),
                      ),
                      Text(unit, style: theme.textTheme.bodyLarge),
                    ],
                  ),
                ),
              ],
            ),
          ],
        )),
      ],
    );
  }

  // Method to display the modal bottom sheet
  void showFilterExploreScreen(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return FractionallySizedBox(
          heightFactor: 0.9, // This sets the height of the bottom sheet to 90% of the screen height
          child: FilterExploreScreen(),
        );
      },
    );
  }
}
