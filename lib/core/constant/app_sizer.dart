import 'package:get/get.dart';

class AppSizer {
  // Padding and margin AppSizer
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;

  // Horizontal spacing With Get.width
  static double horizontal20 = Get.width * 0.05;
  static double horizontal25 = Get.width * 0.04;
  static double horizontal10 = Get.width * 0.025;
  static double horizontal17 = Get.width * 0.041;
  static double horizontal23 = Get.width * 0.057;
  static double horizontal30 = Get.width * 0.075;
  static double horizontal100 = Get.width * 0.1;

  // Vertical spacing With Get.height
  static double vertical30 = Get.height * 0.075;
  static double vertical20 = Get.height * 0.05;

  static double vertical25 = Get.height * 0.04;
  static double vertical68 = Get.height * 0.0147;
  static double vertical15 = Get.height * 0.0375;
  static double vertical10 = Get.height * 0.025;

  static double vertical2 = Get.height * 0.0062;
  static double vertical5 = Get.height * 0.0125;
  static double vertical90 = Get.height * 0.09;
  static double vertical100 = Get.height * 0.1;
  static double vertical122 = Get.height * 0.03;
  static double vertical150 = Get.height * 0.15;

  // Icon AppSizer
  static const double iconXs = 12.0;
  static const double iconSm = 16.0;
  static const double iconMd = 24.0;
  static const double iconLg = 32.0;
  static  double iconSize = Get.width*Get.height;

  // Font AppSizer

  // Calculate scaled font AppSizer based on screen width
  static double fontSize32 = Get.width * 0.081;
  static double fontSize30 = Get.width * 0.075;
  static double fontSize28 = Get.width * 0.071;
  static double fontSize26 = Get.width * 0.065;
  static double fontSize24 = Get.width * 0.061;
  static double fontSize22 = Get.width * 0.056;
  static double fontSize20 = Get.width * 0.051;
  static double fontSize18 = Get.width * 0.046;
  static double fontSize16 = Get.width * 0.041;
  static double fontSize15 = Get.width * 0.0385;
  static double fontSize14 = Get.width * 0.036;
  static double fontSize13 = Get.width * 0.033;
  static double fontSize12 = Get.width * 0.031;
  static double fontSize11 = Get.width * 0.028;
  static double fontSize10 = Get.width * 0.025;

  // Button AppSizer
  static const double buttonHeight = 50.0;
  static const double buttonRadius = 12.0;
  static double buttonWidth = Get.width * 9;
  static const double buttonElevation = 4.0;

  // AppBar height
  // static double appBarHeight = Get.height * 0.1;
  static double appBarHeight = 20;

  // Image AppSizer
  static const double imageThumbSize = 80.0;
  // Default spacing between sections
  static const double defaultSpace = 24.0;
  static const double spaceBtwItems = 16.0;
  static const double spaceBtwSections = 32.0;
  // Border radius
  static const double borderRadiusSm = 4.0;
  static const double borderRadiusMd = 8.0;
  static const double borderRadiusLg = 12.0;
  // Divider height
  static const double dividerHeight = 1.0;
  // Product item dimensions
  static const double productImageSize = 120.0;
  static const double productImageRadius = 16.0;
  static const double productItemHeight = 160.0;
  // Input field
  static const double inputFieldRadius = 12.0;
  static const double spaceBtwInputFields = 16.0;
  // Card AppSizer
  static const double cardRadiusLg = 16.0;
  static const double cardRadiusMd = 12.0;
  static const double cardRadiusSm = 10.0;
  static const double cardRadiusXs = 6.0;
  static const double cardElevation = 2.0;
  // Image carousel height
  static const double imageCarouselHeight = 200.0;
  // Loading indicator size
  static const double loadingIndicatorSize = 36.0;
  // Grid view spacing
  static const double gridViewSpacing = 16.0;
}
