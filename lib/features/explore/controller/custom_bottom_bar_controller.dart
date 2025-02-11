import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class CustomBottomBarController extends GetxController {
  static CustomBottomBarController get instance => Get.find();
  RxInt selectedIndex = 0.obs;
}