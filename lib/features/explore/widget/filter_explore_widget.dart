import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roomate/features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';
import '../../../../core/common/common_widget.dart';
import '../../../../theme/theme_helper.dart';
import '../../../core/constant/app_images.dart';
import '../../tell_us_about_yourself/view/widget/my_choice_clip.dart';
import 'my_choice_clip_filter.dart';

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

  // Form fields
  var fullName = ''.obs;
  var dateOfBirth = DateTime.now().obs;
  var gender = ''.obs;
  var bio = ''.obs;
  var location = ''.obs;
  var personalImages = <String>[].obs; // Store image paths
  // var services = [
  //   {'title': 'Skin Care', 'icon': AppImage.skin_care},
  //   {'title': 'Drawing', 'icon': AppImage.drawing},
  //   {'title': 'Gardening', 'icon': AppImage.gardening},
  //   {'title': 'Movie/Web Series', 'icon': AppImage.movie_and_web},
  //   {'title': 'Photography', 'icon': AppImage.photography},
  //   {'title': 'Traveling', 'icon': AppImage.traveling},
  //   {'title': 'Camping', 'icon': AppImage.camping},
  //   {'title': 'Gym', 'icon': AppImage.gym},
  //   {'title': 'Writing', 'icon': AppImage.reading_video_game},
  //   {'title': 'Reading', 'icon': AppImage.reading_video_game},
  //   {'title': 'cooking', 'icon': AppImage.cooking},
  //   {'title': ' Video Game', 'icon': AppImage.reading_video_game},
  //   {'title': 'Trading', 'icon': AppImage.trading},
  //   {'title': 'Card Game', 'icon': AppImage.card_game},
  //   {'title': 'Music', 'icon': AppImage.music},
  //   {'title': 'Socializing', 'icon': AppImage.socializing},
  //   {'title': 'Shoping', 'icon': AppImage.shoping},
  //   {'title': 'Dancing', 'icon': AppImage.dancing},
  //   {'title': 'Board Game', 'icon': AppImage.board_game},
  //   {'title': 'Long Drive', 'icon': AppImage.long_drive},
  //   {'title': 'Riding', 'icon': AppImage.riding},
  //   {'title': 'Fashion', 'icon': AppImage.fashion},
  //   // {'title': 'Carpenter', 'icon': AppSvg.carpenter},
  //   // {'title': 'CCTV/Satellite/Alarms', 'icon': AppSvg.cctv},
  //   // {'title': 'Cleaner', 'icon': AppSvg.clean},
  //   // {'title': 'Curtains', 'icon': AppSvg.curtains},
  //   // {'title': 'Mobility Service', 'icon': AppSvg.mobilityService},
  //   // {'title': 'Drainage Specialist', 'icon': AppSvg.drainageSpecialist},
  //   // {'title': 'Driveway', 'icon': AppSvg.driveway},
  //   // {'title': 'Electrician', 'icon': AppSvg.electrician},
  //   // {'title': 'Electrical Installation', 'icon': AppSvg.electricalInstallation},
  //   // {'title': 'Energy Efficiency', 'icon': AppSvg.energyEfficiency},
  //   // {'title': 'Fire Systems', 'icon': AppSvg.fireSystem},
  //   // {'title': 'Flooring', 'icon': AppSvg.flooring},
  //   // {'title': 'Future Assembly', 'icon': AppSvg.futureAssembly},
  //   // {'title': 'Gardener', 'icon': AppSvg.gardening},
  //   // {
  //   //   'title': 'Installation & Maintenance',
  //   //   'icon': AppSvg.installationMaintainence
  //   // },
  //   // {'title': 'Handyman', 'icon': AppSvg.handyman},
  //   // {'title': 'Heat Pump', 'icon': AppSvg.heatPump},
  //   // {'title': 'Heating', 'icon': AppSvg.heating},
  //   // {'title': 'Home Accessibility', 'icon': AppSvg.homeAccessibility},
  //   // {'title': 'Home Safety', 'icon': AppSvg.houseSafety},
  //   // {'title': 'Interior Designer', 'icon': AppSvg.interiorDesigner},
  //   // {'title': 'Kitchen Specialist', 'icon': AppSvg.kitchenSpecialist},
  //   // {'title': 'Locksmith', 'icon': AppSvg.locksmith},
  //   // {'title': 'Loft Conversion Specialist', 'icon': AppSvg.loftConversion},
  //   // {'title': 'Metal Fabricator', 'icon': AppSvg.metalFabricator},
  //   // {'title': 'Packers & Movers', 'icon': AppSvg.packersMovers},
  //   // {'title': 'Painting', 'icon': AppSvg.painter},
  //   // {'title': 'Personal Security', 'icon': AppSvg.personalSecurity},
  //   // {'title': 'Pest Control', 'icon': AppSvg.pestControl},
  //
  // ].obs;

  var services = [
    {'title': 'Skin Care', 'icon': AppImage.skin_care, 'selected': false},
    {'title': 'Drawing', 'icon': AppImage.drawing, 'selected': false},
    {'title': 'Gardening', 'icon': AppImage.gardening, 'selected': false},
    {'title': 'Movie/Web Series', 'icon': AppImage.movie_and_web, 'selected': false},
    {'title': 'Photography', 'icon': AppImage.photography, 'selected': false},
    {'title': 'Traveling', 'icon': AppImage.traveling, 'selected': false},
    {'title': 'Camping', 'icon': AppImage.camping, 'selected': false},
    {'title': 'Gym', 'icon': AppImage.gym, 'selected': false},
    {'title': 'Writing', 'icon': AppImage.reading_video_game, 'selected': false},
    {'title': 'Reading', 'icon': AppImage.reading_video_game, 'selected': false},
    {'title': 'Cooking', 'icon': AppImage.cooking, 'selected': false},
    {'title': 'Video Game', 'icon': AppImage.reading_video_game, 'selected': false},
    {'title': 'Trading', 'icon': AppImage.trading, 'selected': false},
    {'title': 'Card Game', 'icon': AppImage.card_game, 'selected': false},
    {'title': 'Music', 'icon': AppImage.music, 'selected': false},
    {'title': 'Socializing', 'icon': AppImage.socializing, 'selected': false},
    {'title': 'Shopping', 'icon': AppImage.shoping, 'selected': false},
    {'title': 'Dancing', 'icon': AppImage.dancing, 'selected': false},
    {'title': 'Board Game', 'icon': AppImage.board_game, 'selected': false},
    {'title': 'Long Drive', 'icon': AppImage.long_drive, 'selected': false},
    {'title': 'Riding', 'icon': AppImage.riding, 'selected': false},
    {'title': 'Fashion', 'icon': AppImage.fashion, 'selected': false},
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

  // Method to reset all filters
  void clearAllFilters() {
    // Reset location slider range and controllers

    locationRange.value = RangeValues(1, 20);
    locationMinController.text = locationRange.value.start.toStringAsFixed(0);
    locationMaxController.text = locationRange.value.end.toStringAsFixed(0);

    // Reset rent slider range and controllers
    rentRange.value = RangeValues(2000, 10000);
    rentMinController.text = rentRange.value.start.toStringAsFixed(0);
    rentMaxController.text = rentRange.value.end.toStringAsFixed(0);

    // Reset gender checkboxes
    isMaleSelected.value = false;
    isFemaleSelected.value = false;
    isNonBinarySelected.value = false;

    // Reset selected services (if any)
    services.forEach((service) => service['selected'] = false);
    selectedServiceTypes.clear();

  }

  var selectedServiceTypes = <String>[].obs;

  // Methods to update fields
  void updateFullName(String name) {
    fullName.value = name;
  }

  void updateGender(String selectedGender) {
    gender.value = selectedGender;
  }

  void updateBio(String bioText) {
    bio.value = bioText;
  }

  void updateLocation(String loc) {
    location.value = loc;
  }

  void addImage(String imagePath) {
    if (personalImages.length < 2) {
      personalImages.add(imagePath);
    }
  }

  void toggleServiceType(String type) {
    if (selectedServiceTypes.contains(type)) {
      selectedServiceTypes.remove(type);
    } else {
      selectedServiceTypes.add(type);
    }
  }

}

class FilterExploreScreen extends StatelessWidget {

  final FilterExploreController controller = Get.put(FilterExploreController());
  final TellMeAboutUrController tellMeAboutUrController = Get.put(TellMeAboutUrController());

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
        title: InkWell(
          onTap: (){
            controller.clearAllFilters();
          },
          child: Text(
            'Filters',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w500),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  // Call the clearAllFilters method when CLEAR ALL is clicked
                  controller.clearAllFilters();
                },
                child: Text(
                  'CLEAR ALL',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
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
              Obx(() => Row(
                children: [
                  Checkbox(
                    checkColor: Colors.white,
                    value: controller.isMaleSelected.value,
                    onChanged: (bool? value) {
                      controller.isMaleSelected.value = value ?? false;
                    },
                    activeColor: Colors.teal,
                  ),
                  Text('Male', style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: width * 0.041,
                  )),
                  Checkbox(
                    checkColor: Colors.white,
                    value: controller.isFemaleSelected.value,
                    onChanged: (bool? value) {
                      controller.isFemaleSelected.value = value ?? false;
                    },
                    activeColor: Colors.teal,
                  ),
                  Text('Female', style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: width * 0.041,
                  )),
                  Checkbox(
                    checkColor: Colors.white,
                    value: controller.isNonBinarySelected.value,
                    onChanged: (bool? value) {
                      controller.isNonBinarySelected.value = value ?? false;
                    },
                    activeColor: Colors.teal,
                  ),
                  Text('Non-Binary', style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: width * 0.041,
                  )),
                ],
              )),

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

              SizedBox(
                height: height*0.02,
              ),

              Obx(() => Wrap(
                spacing: 6, // Adjusted for more filters per row
                runSpacing: 6, // Vertical space between rows
                children: [
                  ...MyChoiceClipFilter.buildServiceList(controller.services, context),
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
          color: theme.primaryColor,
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
  //
  // // Method to build range section with sliders and input fields
  // Widget buildRangeSection(
  //     BuildContext context,
  //     String title,
  //     Rx<RangeValues> rangeValues,
  //     TextEditingController minController,
  //     TextEditingController maxController, {
  //       required String unit,
  //       required double minRange,
  //       required double maxRange,
  //     }) {
  //   final width = MediaQuery.of(context).size.width;
  //   final height = MediaQuery.of(context).size.height;
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         '$title :',
  //         style: theme.textTheme.bodyLarge?.copyWith(
  //           fontWeight: FontWeight.w600,
  //           fontSize: width * 0.041,
  //         ),
  //       ),
  //       Obx(() => Column(
  //         children: [
  //           // Slider
  //           SliderTheme(
  //             data: SliderTheme.of(context).copyWith(
  //               activeTrackColor: theme.primaryColor,
  //               inactiveTrackColor: Colors.grey.shade300,
  //               thumbColor: theme.primaryColor,
  //               overlayColor: theme.primaryColor.withOpacity(0.2),
  //               valueIndicatorColor: theme.primaryColor,
  //               valueIndicatorTextStyle: const TextStyle(color: Colors.white),
  //               thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
  //               overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
  //               valueIndicatorShape: const PaddleSliderValueIndicatorShape(),
  //             ),
  //             child: RangeSlider(
  //               values: rangeValues.value,
  //               min: minRange,
  //               max: maxRange,
  //               divisions: (maxRange - minRange).toInt(),
  //               labels: RangeLabels(
  //                 '${rangeValues.value.start.toStringAsFixed(0)} $unit',
  //                 '${rangeValues.value.end.toStringAsFixed(0)} $unit',
  //               ),
  //               onChanged: (RangeValues values) {
  //                 minController.text = values.start.toStringAsFixed(0);
  //                 maxController.text = values.end.toStringAsFixed(0);
  //                 rangeValues.value = values;
  //               },
  //             ),
  //           ),
  //           Row(
  //             mainAxisAlignment: MainAxisAlignment.center,
  //             crossAxisAlignment: CrossAxisAlignment.center,
  //             children: [
  //               // Minimum input field
  //               Container(
  //                 width: width * 0.22,
  //                 height: height * 0.0451,
  //                 padding: EdgeInsets.symmetric(horizontal: width * 0.01),
  //                 decoration: BoxDecoration(
  //                   borderRadius: BorderRadius.circular(width * 0.03),
  //                   border: Border.all(
  //                     color: Colors.grey,
  //                   ),
  //                 ),
  //                 child: Row(
  //                   children: [
  //                     Expanded(
  //                       child: TextFormField(
  //                         controller: minController,
  //                         keyboardType: TextInputType.number,
  //                         decoration: InputDecoration(
  //                           hintText: '20 $unit',
  //                           border: InputBorder.none,
  //                           hintStyle: theme.textTheme.bodyLarge?.copyWith(
  //                             color: Colors.grey,
  //                             fontWeight: FontWeight.w500,
  //                           ),
  //                           contentPadding: EdgeInsets.only(
  //                               top: width * 0.01, bottom: width * 0.026, left: width * 0.012),
  //                         ),
  //                         onChanged: (value) {
  //                           double? newMin = double.tryParse(value);
  //                           if (newMin != null && newMin >= minRange && newMin <= rangeValues.value.end) {
  //                             rangeValues.value = RangeValues(newMin, rangeValues.value.end);
  //                           }
  //                             minController.text = value + unit;
  //                         },
  //                       ),
  //                     ),
  //                     // Text(unit, style: theme.textTheme.bodyLarge),
  //                   ],
  //                 ),
  //               ),
  //               SizedBox(width: width * 0.05),
  //               Text('-', style: Theme.of(context).textTheme.bodyLarge),
  //               SizedBox(width: width * 0.05),
  //               // Maximum input field
  //               Container(
  //                 width: width * 0.22,
  //                 height: height * 0.0451,
  //                 padding: EdgeInsets.symmetric(horizontal: width * 0.01),
  //                 decoration: BoxDecoration(
  //                   borderRadius: BorderRadius.circular(width * 0.03),
  //                   border: Border.all(
  //                     color: Colors.grey,
  //                   ),
  //                 ),
  //                 child: Row(
  //                   children: [
  //                     Expanded(
  //                       child: TextFormField(
  //                         controller: maxController,
  //                         keyboardType: TextInputType.number,
  //                         decoration: InputDecoration(
  //                           hintText: '20 $unit',
  //                           border: InputBorder.none,
  //                           hintStyle: theme.textTheme.bodyLarge?.copyWith(
  //                             color: Colors.grey,
  //                             fontWeight: FontWeight.w500,
  //                           ),
  //                           contentPadding: EdgeInsets.only(
  //                               top: width * 0.01, bottom: width * 0.026, left: width * 0.012),
  //                         ),
  //                         onChanged: (value) {
  //                           double? newMax = double.tryParse(value);
  //                           if (newMax != null && newMax >= rangeValues.value.start && newMax <= maxRange) {
  //                             rangeValues.value = RangeValues(rangeValues.value.start, newMax);
  //                           }
  //                         },
  //                       ),
  //                     ),
  //                     // Text(unit, style: theme.textTheme.bodyLarge),
  //                   ],
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ],
  //       )),
  //     ],
  //   );
  // }

  // Method to display the modal bottom sheet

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
                  rangeValues.value = values;
                  minController.text = '${values.start.toStringAsFixed(0)} $unit';
                  maxController.text = '${values.end.toStringAsFixed(0)} $unit';
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Minimum input field
                _buildInputField(
                  context: context,
                  controller: minController,
                  rangeValues: rangeValues,
                  isMinField: true,
                  unit: unit,
                  minRange: minRange,
                  maxRange: rangeValues.value.end,
                ),
                SizedBox(width: width * 0.05),
                Text('-', style: Theme.of(context).textTheme.bodyLarge),
                SizedBox(width: width * 0.05),
                // Maximum input field
                _buildInputField(
                  context: context,
                  controller: maxController,
                  rangeValues: rangeValues,
                  isMinField: false,
                  unit: unit,
                  minRange: rangeValues.value.start,
                  maxRange: maxRange,
                ),
              ],
            ),
          ],
        )),
      ],
    );
  }

  Widget _buildInputField({
    required BuildContext context,
    required TextEditingController controller,
    required Rx<RangeValues> rangeValues,
    required bool isMinField,
    required String unit,
    required double minRange,
    required double maxRange,
  }) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Container(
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
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: isMinField
                    ? '${minRange.toStringAsFixed(0)} $unit'
                    : '${maxRange.toStringAsFixed(0)} $unit',
                border: InputBorder.none,
                hintStyle: theme.textTheme.bodyLarge?.copyWith(
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
                contentPadding: EdgeInsets.only(
                    top: width * 0.01, bottom: width * 0.026, left: width * 0.012),
              ),
              onChanged: (value) {
                double? newValue = double.tryParse(value.replaceAll(unit, '').trim());
                if (newValue != null && newValue >= minRange && newValue <= maxRange) {
                  rangeValues.value = isMinField
                      ? RangeValues(newValue, rangeValues.value.end)
                      : RangeValues(rangeValues.value.start, newValue);
                }
                controller.text = '${newValue?.toStringAsFixed(0) ?? ''} $unit';
                controller.selection = TextSelection.fromPosition(
                  TextPosition(offset: controller.text.length),
                );
              },
            ),
          ),
        ],
      ),
    );
  }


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
