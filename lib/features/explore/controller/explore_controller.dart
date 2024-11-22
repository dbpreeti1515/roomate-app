import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../../data/models/overrall_model.dart';

class ExploreController extends GetxController {
  // Dummy data for roomie profiles

  RxString firstName = 'Kiara'.obs;
  var profiles = [
    {
      'name': 'Angel Priya',
      'age': 23,
      'location': 'Lives in Andheri, Mumbai',
      'details': '2 BHK, ₹5000 / month',
      'looking_for': 'Looking for female roommate',
    },
    // Add more profiles here if needed
  ].obs;
  // Rx<OverrallModel?> userModel = Rx<OverrallModel?>(null);
  Rx<OverrallModel?> userModel = Rxn<OverrallModel>();

  // Fetch data dynamically from Firestore
  // Future<void> fetchUserData() async {
  //
  //   try {
  //     // Fetch the user document from Firestore
  //     DocumentSnapshot userSnapshot =
  //     await FirebaseFirestore.instance.collection('Users').doc("IUQWAOJw5NeeroRPmFGXs63r3Bl2").get();
  //
  //
  //     if (userSnapshot.exists) {
  //       // Convert the document snapshot into OverrallModel
  //
  //
  //       userModel.value =
  //           OverrallModel.fromJson(userSnapshot.data() as Map<String, dynamic>);
  //       print("------------------------------------------------");
  //       print("--------------3333----${userModel.value}-------------------");
  //
  //
  //
  //     }
  //   } catch (e) {
  //     print('Error fetching user data: $e');
  //   }
  // }

  Future<void> fetchUserData() async {
    try {
      print("Fetching document from Users/IUQWAOJw5NeeroRPmFGXs63r3Bl2");

      // Fetch the user document from Firestore
      DocumentSnapshot userSnapshot = await FirebaseFirestore.instance
          .collection('Users')
          .doc("IUQWAOJw5NeeroRPmFGXs63r3Bl2")
          .get();

      if (userSnapshot.exists) {
        print("Document exists: ${userSnapshot.exists}");
        print("Document data: ${userSnapshot.data()}");

        // Check if the document data is null
        if (userSnapshot.data() != null) {
          userModel.value = OverrallModel.fromJson(userSnapshot.data() as Map<String, dynamic>);
          print("Parsed user model: ${userModel.value}");
        } else {
          print("Document data is null");
        }
      } else {
        print("Document does not exist.");
      }
    } catch (e) {
      print('Error fetching user data: $e');
    }
  }


}
