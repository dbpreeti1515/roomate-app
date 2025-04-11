// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../../core/components/buttons/app_button.dart';
// import '../../../../theme/theme_helper.dart';
// import '../controller/apple_name_email_controller.dart';
//
// class AppleNameEmailScreen extends StatelessWidget {
//   final AppleNameEmailController controller =
//   Get.put(AppleNameEmailController());
//
//   // Create a GlobalKey for the Form
//   final _formKey = GlobalKey<FormState>();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Enter Name and Email"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey, // Assign the key to the form
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               // Name Field
//               TextFormField(
//                 decoration: InputDecoration(labelText: 'Name'),
//                 onChanged: (value) => controller.name.value = value,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Name is required';
//                   }
//                   return null;
//                 },
//               ),
//               SizedBox(height: 16),
//
//               // Email Field
//               TextFormField(
//                 decoration: InputDecoration(labelText: 'Email'),
//                 keyboardType: TextInputType.emailAddress,
//                 onChanged: (value) => controller.email.value = value,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Email is required';
//                   }
//                   // Basic email validation regex
//                   if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
//                     return 'Enter a valid email';
//                   }
//                   return null;
//                 },
//               ),
//               SizedBox(height: 32),
//
//               // Submit Button
//               AppButton(
//                 title: "Sign in",
//                 color: theme.primaryColor,
//                 onTap: () {
//                   // Validate the form
//                   if (_formKey.currentState?.validate() ?? false) {
//                     controller.submitData(context); // Call submit data if valid
//                   }
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
