// import 'dart:developer';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:go_router/go_router.dart';
// import 'package:roomate/core/common/controller/current_user_controller.dart';
// import 'package:roomate/core/constant/app_svg.dart';
// import 'package:roomate/core/routes/route_constant.dart';
// import 'package:roomate/theme/theme_helper.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:get/get.dart';
//
// class ListYourFlatProfileScreen extends StatefulWidget {
//   const ListYourFlatProfileScreen({super.key});
//
//   @override
//   State<ListYourFlatProfileScreen> createState() =>
//       _ListYourFlatProfileScreenState();
// }
//
// class _ListYourFlatProfileScreenState extends State<ListYourFlatProfileScreen> {
//   final TextEditingController textEditingController = TextEditingController();
//   CurrentUserController currentUserController = Get.put(CurrentUserController());
//   bool isCreateEnabled = false;
//   bool isClearEnabled = false;
//
//   // @override
//   // void initState() {
//   //   super.initState();
//   //   fetchFlatTypes();
//   // }
//
//   // Future<void> fetchFlatTypes() async {
//   //   try {
//   //     var curUserController = Get.put(CurrentUserController());
//   //     if (curUserController == null) return;
//   //
//   //     String? userId =
//   //         await curUserController.currentUserData.value?.userData.userId;
//   //
//   //     if (userId == null) {
//   //       log('User ID not found.');
//   //       return;
//   //     }
//   //
//   //     // Added
//   //     DocumentSnapshot userDoc = await FirebaseFirestore.instance
//   //         .collection('Users')
//   //         .doc(userId)
//   //         .get();
//   //
//   //
//   //     if (!userDoc.exists || userDoc['listOfMyFlats'] == null) {
//   //       log('No flats listed by the user.');
//   //       return;
//   //     }
//   //
//   //     List<dynamic> listOfMyFlats = userDoc['listOfMyFlats'];
//   //
//   //     // Fetch details of each flat from the Flats collection
//   //     for (var flat in listOfMyFlats) {
//   //       String flatDocId = flat['docId'];
//   //       DocumentSnapshot flatDoc = await FirebaseFirestore.instance
//   //           .collection('Flats')
//   //           .doc(flatDocId)
//   //           .get();
//   //
//   //       if (flatDoc.exists) {
//   //         listings.add({
//   //           'flatType': flatDoc['flatType'],
//   //           'docId': flatDoc.id,
//   //         });
//   //       }
//   //     }
//   //
//   //     setState(() {
//   //       listings;
//   //     });
//   //
//   //     log("Fetched Listings: $listings");
//   //   } catch (e, stack) {
//   //     log('Error fetching flat types: $e\n$stack');
//   //   }
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("List Your Flat"),
//         centerTitle: true,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0),
//         child: Column(
//           children: [
//             SizedBox(height: 20),
//             Expanded(
//               child: currentUserController.currentUserData.value?.listYourFlat != null
//                   ? Center(
//                 child: CircularProgressIndicator(), // Circular progress bar
//               )
//                   : ListView.builder(
//                 itemCount: currentUserController.currentUserData.value?.listYourFlat.length,
//                 itemBuilder: (context, index) {
//                   return Padding(
//                     padding: const EdgeInsets.only(bottom: 12.0),
//                     child: _buildProfileOption(
//                       svgIcon: AppSvg.listYourFlat,
//                       title: listings[index]['flatType'] ?? '',
//                       onTap: () {
//                         String docId = listings[index]['docId']!;
//                         context.pushNamed(
//                           RouteConstants.list_your_flat_update,
//                           extra: docId,
//                         );
//                       },
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//       // bottomNavigationBar: Container(
//       //   margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//       //   child: ElevatedButton(
//       //     style: ElevatedButton.styleFrom(
//       //       backgroundColor: theme.primaryColor,
//       //       padding: EdgeInsets.symmetric(vertical: 16),
//       //       shape: RoundedRectangleBorder(
//       //         borderRadius: BorderRadius.circular(8),
//       //       ),
//       //     ),
//       //     // onPressed: () => _showBottomSheet(context),
//       //     onPressed: () =>
//       //         context.pushNamed(RouteConstants.new_list_your_flat_screen),
//       //     child: Padding(
//       //       padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
//       //       child: const Text(
//       //         'New Listing',
//       //         style: TextStyle(
//       //           fontSize: 18,
//       //           color: Colors.white,
//       //           fontWeight: FontWeight.w400,
//       //         ),
//       //       ),
//       //     ),
//       //   ),
//       // ),
//     );
//   }
//
//   // void _showBottomSheet(BuildContext context) {
//   //   showModalBottomSheet(
//   //     context: context,
//   //     isScrollControlled: true,
//   //     shape: const RoundedRectangleBorder(
//   //       borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//   //     ),
//   //     builder: (context) => Padding(
//   //       padding: MediaQuery.of(context).viewInsets,
//   //       child: StatefulBuilder(
//   //         builder: (context, setModalState) {
//   //           return Padding(
//   //             padding: const EdgeInsets.all(16.0),
//   //             child: Column(
//   //               mainAxisSize: MainAxisSize.min,
//   //               children: [
//   //                 Row(
//   //                   children: [
//   //                     GestureDetector(
//   //                       onTap: () => Navigator.pop(context),
//   //                       child: Icon(Icons.close),
//   //                     ),
//   //                     SizedBox(width: 12),
//   //                     Text(
//   //                       "New Listing",
//   //                       style: theme.textTheme.bodyLarge?.copyWith(
//   //                         fontSize: 18,
//   //                         fontWeight: FontWeight.w500,
//   //                       ),
//   //                     ),
//   //                   ],
//   //                 ),
//   //                 SizedBox(height: 50),
//   //                 TextField(
//   //                   controller: textEditingController,
//   //                   onChanged: (value) {
//   //                     setModalState(() {
//   //                       isCreateEnabled = value.isNotEmpty;
//   //                       isClearEnabled = value.isNotEmpty;
//   //                     });
//   //                   },
//   //                   decoration: InputDecoration(
//   //                     labelText: "Name",
//   //                     counterText:
//   //                         "${textEditingController.text.length}/50 characters",
//   //                     border: OutlineInputBorder(
//   //                       borderRadius: BorderRadius.circular(12),
//   //                     ),
//   //                   ),
//   //                   maxLength: 50,
//   //                 ),
//   //                 SizedBox(height: 32),
//   //                 Row(
//   //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//   //                   children: [
//   //                     GestureDetector(
//   //                       onTap: isClearEnabled
//   //                           ? () {
//   //                               textEditingController.clear();
//   //                               setModalState(() {
//   //                                 isCreateEnabled = false;
//   //                                 isClearEnabled = false;
//   //                               });
//   //                             }
//   //                           : null,
//   //                       child: Text(
//   //                         "Clear",
//   //                         style: theme.textTheme.bodyMedium?.copyWith(
//   //                           color: isClearEnabled ? Colors.black : Colors.grey,
//   //                           decoration: TextDecoration.underline,
//   //                           fontWeight: FontWeight.w500,
//   //                         ),
//   //                       ),
//   //                     ),
//   //                     ElevatedButton(
//   //                       onPressed: isCreateEnabled
//   //                           ? () {
//   //                               setState(() {
//   //                                 listings.add({
//   //                                   'flatType': textEditingController.text,
//   //                                   'docId': DateTime.now()
//   //                                       .millisecondsSinceEpoch
//   //                                       .toString(), // Temporary docId
//   //                                 });
//   //                               });
//   //                               textEditingController.clear();
//   //                               Navigator.pop(context);
//   //                             }
//   //                           : null,
//   //                       style: ElevatedButton.styleFrom(
//   //                         backgroundColor: theme.primaryColor,
//   //                         side: BorderSide(color: theme.primaryColor),
//   //                         padding: const EdgeInsets.symmetric(
//   //                           horizontal: 20,
//   //                           vertical: 12,
//   //                         ),
//   //                         shape: RoundedRectangleBorder(
//   //                           borderRadius: BorderRadius.circular(8),
//   //                         ),
//   //                       ),
//   //                       child: Text(
//   //                         "Create",
//   //                         style: theme.textTheme.bodyMedium?.copyWith(
//   //                           color: isCreateEnabled
//   //                               ? Colors.white
//   //                               : theme.primaryColor,
//   //                         ),
//   //                       ),
//   //                     ),
//   //                   ],
//   //                 ),
//   //               ],
//   //             ),
//   //           );
//   //         },
//   //       ),
//   //     ),
//   //   );
//   // }
//
//   Widget _buildProfileOption({
//     required String svgIcon,
//     required String title,
//     required VoidCallback onTap,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: ListTile(
//         leading: SvgPicture.asset(svgIcon, height: 24, color: Colors.black),
//         title: Text(
//           title,
//           style: TextStyle(fontWeight: FontWeight.w500),
//         ),
//         trailing: Icon(Icons.arrow_forward_ios, size: 16),
//         onTap: onTap,
//       ),
//     );
//   }
// }
//
// //
// // class ListYourFlatProfileScreen extends StatefulWidget {
// //   const ListYourFlatProfileScreen({super.key});
// //
// //   @override
// //   State<ListYourFlatProfileScreen> createState() =>
// //       _ListYourFlatProfileScreenState();
// // }
// //
// // class _ListYourFlatProfileScreenState extends State<ListYourFlatProfileScreen> {
// //   final List<String> listings = ["2 BHK", "1 RK", "1 BHK"];
// //   final TextEditingController _controller = TextEditingController();
// //   bool isCreateEnabled = false;
// //   bool isClearEnabled = false;
// //
// //   void _showBottomSheet(BuildContext context) {
// //     showModalBottomSheet(
// //       context: context,
// //       isScrollControlled: true,
// //       shape: const RoundedRectangleBorder(
// //         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
// //       ),
// //       builder: (context) => Padding(
// //         padding: MediaQuery.of(context).viewInsets,
// //         child: StatefulBuilder(
// //           builder: (context, setModalState) {
// //             return Padding(
// //               padding: const EdgeInsets.all(16.0),
// //               child: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   Row(
// //                     children: [
// //                       GestureDetector(
// //                         onTap: () => Navigator.pop(context),
// //                         child: Icon(Icons.close),
// //                       ),
// //                       SizedBox(
// //                         width: 12,
// //                       ),
// //                       Text(
// //                         "New Listing",
// //                         style: theme.textTheme.bodyLarge?.copyWith(
// //                           fontSize: 18,
// //                           fontWeight: FontWeight.w500,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                   SizedBox(height: 50),
// //                   TextField(
// //                     controller: _controller,
// //                     onChanged: (value) {
// //                       setModalState(() {
// //                         isCreateEnabled = value.isNotEmpty;
// //                         isClearEnabled = value.isNotEmpty;
// //                       });
// //                     },
// //                     decoration: InputDecoration(
// //                       labelText: "Name",
// //                       counterText: "${_controller.text.length}/50 characters",
// //                       border: OutlineInputBorder(
// //                           borderRadius: BorderRadius.circular(12)),
// //                     ),
// //                     maxLength: 50,
// //                   ),
// //                   SizedBox(height: 32),
// //                   Row(
// //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                     children: [
// //                       GestureDetector(
// //                         onTap: isClearEnabled
// //                             ? () {
// //                                 _controller.clear();
// //                                 setModalState(() {
// //                                   isCreateEnabled = false;
// //                                   isClearEnabled = false;
// //                                 });
// //                               }
// //                             : null,
// //                         child: Text(
// //                           "Clear",
// //                           style: theme.textTheme.bodyMedium?.copyWith(
// //                               color:
// //                                   isClearEnabled ? Colors.black : Colors.grey,
// //                               decoration: TextDecoration.underline,
// //                               fontWeight: FontWeight.w500),
// //                         ),
// //                       ),
// //                       ElevatedButton(
// //                         onPressed: isCreateEnabled
// //                             ? () {
// //                                 setState(() {
// //                                   listings.add(_controller.text);
// //                                 });
// //                                 _controller.clear();
// //                                 Navigator.pop(context);
// //                               }
// //                             : null,
// //                         style: ButtonStyle(
// //                           backgroundColor:
// //                               WidgetStateProperty.resolveWith<Color>(
// //                                   (states) {
// //                             if (states.contains(MaterialState.disabled)) {
// //                               return Colors
// //                                   .white; // Set the background color when disabled
// //                             }
// //                             return theme
// //                                 .primaryColor; // Set the background color when enabled
// //                           }),
// //                           side: MaterialStateProperty.all(
// //                               BorderSide(color: theme.primaryColor)),
// //                           padding: WidgetStateProperty.all(
// //                               EdgeInsets.symmetric(
// //                                   horizontal: 20, vertical: 12)),
// //                           shape:
// //                               WidgetStateProperty.all(RoundedRectangleBorder(
// //                             borderRadius: BorderRadius.circular(8),
// //                           )),
// //                         ),
// //                         child: Text(
// //                           "Create",
// //                           style: theme.textTheme.bodyMedium?.copyWith(
// //                             color: isCreateEnabled
// //                                 ? Colors.white
// //                                 : theme.primaryColor,
// //                           ),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             );
// //           },
// //         ),
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final double screenHeight = MediaQuery.of(context).size.height;
// //     final double screenWidth = MediaQuery.of(context).size.width;
// //
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("List Your Flat"),
// //         centerTitle: true,
// //         leading: IconButton(
// //           icon: Icon(Icons.arrow_back_ios),
// //           onPressed: () => Navigator.pop(context),
// //         ),
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16.0),
// //         child: Column(
// //           children: [
// //             SizedBox(height: screenHeight * 0.023),
// //             Expanded(
// //               child: ListView.builder(
// //                 itemCount: listings.length,
// //                 itemBuilder: (context, index) {
// //                   return Padding(
// //                     padding: EdgeInsets.only(bottom: screenHeight * 0.0151),
// //                     child: _buildProfileOption(
// //                       svgIcon: AppSvg.listYourFlat,
// //                       title: listings[index],
// //                       onTap: () {
// //                         context.pushNamed(RouteConstants.list_your_flat_screen);
// //                       },
// //                     ),
// //                   );
// //                 },
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //       bottomNavigationBar: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16.0),
// //         child: ElevatedButton(
// //           style: ElevatedButton.styleFrom(
// //             backgroundColor: theme.primaryColor,
// //             padding: EdgeInsets.symmetric(vertical: screenWidth * 0.07),
// //             shape: RoundedRectangleBorder(
// //               borderRadius: BorderRadius.circular(8),
// //             ),
// //           ),
// //           onPressed: () => _showBottomSheet(context),
// //           child: const Text(
// //             'New Listing',
// //             style: TextStyle(
// //               fontSize: 18,
// //               color: Colors.white,
// //               fontWeight: FontWeight.w400,
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildProfileOption({
// //     required String svgIcon,
// //     required String title,
// //     required VoidCallback onTap,
// //   }) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         border: Border.all(color: Colors.grey.shade300),
// //         borderRadius: BorderRadius.circular(12),
// //       ),
// //       child: ListTile(
// //         leading: SvgPicture.asset(svgIcon, height: 24, color: Colors.black),
// //         title: Text(
// //           title,
// //           style: TextStyle(fontWeight: FontWeight.w500),
// //         ),
// //         trailing: Icon(Icons.arrow_forward_ios, size: 16),
// //         onTap: onTap,
// //       ),
// //     );
// //   }
// // }
