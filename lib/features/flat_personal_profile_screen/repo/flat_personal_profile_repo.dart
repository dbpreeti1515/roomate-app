// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:go_router/go_router.dart';
//
// import '../../../core/routes/route_constant.dart';
//
// class FlatPersonalProfileRepo {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//   /// Save lifestyle data to Firestore
//   Future<void> saveLifestyleData({
//     required String likedProfileList,
//     required BuildContext context,
//     required bool isSaved,
//     required String removeableUId
//   }) async {
//     try {
//       // Get the current Firebase user
//       User? currentUser = _auth.currentUser;
//       if (currentUser == null) {
//         throw Exception("User not authenticated");
//       }
//
//       String uid = currentUser.uid;
//
//
//       // Update Firestore under Users -> uid
//       await _firestore.collection("Users").doc(uid).update({
//         "likedProfiles": likedProfileList , // Add to the list
//         "updatedAt": FieldValue.serverTimestamp(), // Optional: track the latest update timestamp
//       });
//
//       // Handle the `isSaved` parameter to perform additional logic if needed
//       if (isSaved) {
//         print("Lifestyle data marked as saved!");
//       } else {
//         print("Lifestyle data saved without marking as saved.");
//       }
//       print("Lifestyle data saved successfully!");
//       // Navigate to the next screen after successful save
//       context.pushReplacementNamed(RouteConstants.custom_bottom_bar);
//
//
//     } catch (e) {
//       print("Failed to save lifestyle data: $e");
//       // throw Exception("Error saving lifestyle data: $e");
//     }
//
//   }
//
// }
//
//
