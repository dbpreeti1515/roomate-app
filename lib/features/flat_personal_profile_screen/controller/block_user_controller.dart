import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/features/chat/views/screen/chat_screen.dart';
import 'package:roomate/features/chateDetailScreen/controllers/chate_detail_screen_controller.dart';

import '../../../core/common/controller/current_user_controller.dart';
import '../../../core/routes/route_constant.dart';
import '../../../core/snackBar/mySncakBar.dart';
import '../../chat/controllers/chat_controller.dart';

class BlockUserController extends GetxController {
  var isLoading = false.obs;
  final TextEditingController reasonController = TextEditingController();
  CurrentUserController currentUserController = Get.put(CurrentUserController());

  RxString selectedReason = "Spam".obs;
  RxBool isOtherSelected = false.obs;
  // TextEditingController reasonController = TextEditingController();
  RxString reasonText = ''.obs;
  // Function to store block user data to Firestore
  Future<void> blockUser( bool isChatRoomIdListCheckRequest, String blockedUserUid, String message, String timeStamp, BuildContext context) async {
    isLoading.value = true; // Show loading indicator

    try {
      final User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }
      // Get the reference to the user's document
      DocumentReference userDocRef = FirebaseFirestore.instance.collection('Users').doc(currentUser.uid);

      // Add block information as a new document in blocked_users subcollection
      final blockedUsers = {
        'blockedUserUid': blockedUserUid,
        'message': message,
        'timeStamp': timeStamp,
      };

      // Reference to the blocked_users subcollection inside that user's document
     userDocRef.update({
       'blocked_users' :FieldValue.arrayUnion([blockedUsers]), // Append new blocked user data to the array
     }

     );
      Get.delete<BlockUserController>();
      // Get.delete<CurrentUserController>();
      await Get.put(CurrentUserController()).fetchUserDataUid(context);
      var chatDetailScreenController = Get.put(ChateDetailScreenController());
      chatDetailScreenController.updateBlockStatus(context, true, blockedUserUid);

      Future.delayed(Duration(seconds: 1), () {
        // context.pushReplacement(AppRoutes.custom_bottom_bar);
        Navigator.pop(context);
        Navigator.pop(context);
      });

      MySnackBar.showSuccess(message: "User Blocked Successfully", context: context);// Hide loading indicator
    } catch (e) {
      // Handle error
    } finally {
      isLoading.value = false;
      // Navigator.pop(context); // Dismiss the bottom sheet
    }
  }

  Future<void> blockUserChat( bool isChatRoomIdListCheckRequest, String blockedUserUid, String message, String timeStamp, BuildContext context) async {
    isLoading.value = true; // Show loading indicator

    try {
      final User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }
      // Get the reference to the user's document
      DocumentReference userDocRef = FirebaseFirestore.instance.collection('Users').doc(currentUser.uid);

      // Add block information as a new document in blocked_users subcollection
      final blockedUsers = {
        'blockedUserUid': blockedUserUid,
        'message': message,
        'timeStamp': timeStamp,
      };

      // Reference to the blocked_users subcollection inside that user's document
      userDocRef.update({
        'blocked_users' :FieldValue.arrayUnion([blockedUsers]), // Append new blocked user data to the array
      }

      );
      // if(isChatRoomIdListCheckRequest){
      //   await deleteChatRoomId(currentUserId: currentUserController.currentUserData.value!.userData.userId, chatRoomIdToDelete: blockedUserUid);
      //   await deleteChatRoomId(chatRoomIdToDelete: currentUserController.currentUserData.value!.userData.userId, currentUserId: blockedUserUid);
      //   MySnackBar.showSuccess(message: "User Blocked Successfully", context: context);// Hide loading indicator
      //   return;
      // }
      MySnackBar.showSuccess(message: "User Blocked Successfully", context: context);// Hide loading indicator
    } catch (e) {
      // Handle error
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> deleteChatRoomId({
    required String currentUserId,
    required String chatRoomIdToDelete,
  }) async {
    try {
      final userDoc = FirebaseFirestore.instance.collection("Users").doc(currentUserId);

      // Use arrayRemove to delete the specific chatRoomId
      await userDoc.update({
        "chatRoomsIdList": FieldValue.arrayRemove([chatRoomIdToDelete]),
      });

      print("ChatRoom ID '$chatRoomIdToDelete' removed successfully.");
    } catch (e) {
      print("Error deleting chatRoomId: $e");
    }
  }

}
