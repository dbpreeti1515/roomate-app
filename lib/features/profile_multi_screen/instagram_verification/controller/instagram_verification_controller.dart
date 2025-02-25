// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:roomate/theme/theme_helper.dart';
// import '../../../../core/constant/app_svg.dart';
//
// class InstagramController extends GetxController {
//   var isVerified = false.obs;
//
//   void connectInstagram(BuildContext context) {
//     isVerified.value = true;
//     showBottomSheet(context);
//   }
//
//   void disconnectInstagram() {
//     isVerified.value = false;
//   }
//
//   void showBottomSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(20),
//           topRight: Radius.circular(20),
//         ),
//       ),
//       builder: (BuildContext context) {
//         return Container(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     "Congratulations!",
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       foreground: Paint()
//                         ..shader = LinearGradient(
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                           colors: [
//                             Colors.purple,
//                             Colors.pink,
//                             Colors.orange,
//                           ],
//                         ).createShader(Rect.fromLTWH(0, 0, 200, 70)),
//                     ),
//                   ),
//                   SizedBox(width: 8),
//                   Icon(Icons.celebration, color: Colors.red, size: 24),
//                 ],
//               ),
//               SizedBox(height: 8),
//                Text(
//                 "Your profile is now verified with Instagram.",
//                 style: theme.textTheme.bodyMedium?.copyWith(fontSize: 16, color: Colors.black54),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 20),
//               SvgPicture.asset(
//                 AppSvg.instagram,
//                 width: 80,
//                 height: 80,
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }



import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../../core/common/controller/current_user_controller.dart';
import '../../../../core/constant/app_text.dart';
import '../../../../core/snackBar/mySncakBar.dart';
import '../model/instagram_model.dart';

class InstagramVerificationController extends GetxController {
  // final TextEditingController userNameController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  var isValid = false.obs;
  var isLoading = false.obs;
  var userName = ''.obs;
  var userNameError = ''.obs;
  var isInitilized = false.obs;

  var statusText = ''.obs;
  // Validation logic
  bool validateuserName() {
    if (userName.value.trim().isEmpty) {
      userNameError.value = 'Full name is required';
      isValid.value =false;
      return false;
    } else if (userName.value.trim().length < 5) {
      userNameError.value = 'Full name must be at least 5 characters long';
      isValid.value =false;
      return false;
    }
    userNameError.value = '';
    isValid.value =true;
    return true;
  }

  // Methods to update fields
  void updateuserName(String name) {
    userName.value = name;

    print("-----userName--- $userName");
    validateuserName();
  }



  Future<void> submitUsername(BuildContext context) async {
    isLoading.value  = true;
    if (!isValid.value) return;

    CurrentUserController currentUserController = Get.put(CurrentUserController());
    String username = userNameController.text.trim();


    try{

      InstagramUser user = InstagramUser(username: username, status: AppText.pending);

      await FirebaseFirestore.instance.collection('Users').doc(currentUserController.currentUserData.value!.userData!.userId).update({
        'instagram': user.toJson(),
      });
    }
    catch(e){
      MySnackBar.showError(message: "Error: $e", context: context, durationInSeconds: 2);

    } finally{
      Future.delayed(Duration(seconds: 2),(){
        isLoading.value  = false;
        MySnackBar.showSuccess(message: "Your Account verification is in progress...", context: context, durationInSeconds: 2);

        Future.delayed(Duration(milliseconds: 1000),(){
          Navigator.pop(context);
        });

      });
    }
  }
}
