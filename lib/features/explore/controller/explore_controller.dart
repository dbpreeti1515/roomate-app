import 'package:get/get.dart';

class ExploreController extends GetxController {
  // Dummy data for roomie profiles

  RxString firstName = 'Kiara'.obs;
  var profiles = [
    {
      'name': 'Ananya Verma',
      'age': 23,
      'location': 'Lives in Andheri, Mumbai',
      'details': '2 BHK, ₹5000 / month',
      'looking_for': 'Looking for female roommate',
    },
    // Add more profiles here if needed
  ].obs;
}
