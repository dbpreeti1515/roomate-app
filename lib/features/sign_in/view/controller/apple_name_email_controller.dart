// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:loader_overlay/loader_overlay.dart';
// import 'package:sign_in_with_apple/sign_in_with_apple.dart';
//
// import '../../../../core/routes/route_constant.dart';
// import '../../../../core/snackBar/mySncakBar.dart';
//
// class AppleNameEmailController extends GetxController {
//   static AppleNameEmailController get instance => Get.find();
//   var name = ''.obs;
//   var email = ''.obs;
//
//   // Function to add data to Firestore
//   Future<void> submitData(BuildContext context) async {
//     context.loaderOverlay.show();
//     var uid = FirebaseAuth.instance.currentUser?.uid ?? '';
//     print("------------$uid");
//     var db = FirebaseFirestore.instance;
//     try {
//       if (name.isNotEmpty && email.isNotEmpty) {
//         // Reference to Firestore collection 'users'
//         await db.collection('Users').doc(uid).update({
//           'user_data.name': name.value,
//           'user_data.email': email.value,
//         });
//
//         final userDoc = await db.collection("Users").doc(uid).get();
//
//         if (userDoc.exists) {
//           bool isRegistered = userDoc['isRegistered'] ?? false;
//           isRegistered
//               ? context.goNamed(RouteConstants.custom_bottom_bar)
//               : context.goNamed(RouteConstants.tell_us_about_ur_screen);
//         }
//       }
//     } catch (e) {
//       print("------: $e");
//       MySnackBar.showSuccess(title: 'Error', message: '$e', context: context);
//     } finally {
//       context.loaderOverlay.hide();
//     }
//   }
// }
