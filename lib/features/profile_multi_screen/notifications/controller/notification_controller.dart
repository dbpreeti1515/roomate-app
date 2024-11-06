import 'package:get/get.dart';

class NotificationController extends GetxController {
  // Observable variables for each notification switch
  RxBool pushNotifications = false.obs;
  RxBool availableBids = false.obs;
  RxBool bidConfirmations = true.obs; // Set to true by default, as in the image

  // Toggle functions to switch the state of each notification
  void togglePushNotifications() {
    pushNotifications.value = !pushNotifications.value;
  }

  void toggleAvailableBids() {
    availableBids.value = !availableBids.value;
  }

  void toggleBidConfirmations() {
    bidConfirmations.value = !bidConfirmations.value;
  }
}
