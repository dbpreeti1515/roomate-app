
import 'package:get/get.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationController extends GetxController {
  RxBool pushNotifications = true.obs;
  RxBool availableBids = true.obs;
  RxBool bidConfirmations = true.obs; // Default true

  CurrentUserController currentUserController = Get.put(CurrentUserController());

  @override
  void onInit() {
    super.onInit();
    loadPreferences();
  }

  /// Load preferences from SharedPreferences & Firestore
  Future<void> loadPreferences() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    pushNotifications.value = prefs.getBool('match_notification') ?? true;
    availableBids.value = prefs.getBool('message_notification') ?? true;
    bidConfirmations.value = prefs.getBool('app_update_notification') ?? true;

    // String docId = currentUserController.currentUserData.value?.userData.userId ?? "";
    // Fetch from Firestore
    // DocumentSnapshot userDoc = await FirebaseFirestore.instance
    //     .collection("Users")
    //     .doc(docId)
    //     .get();
    //
    // if (userDoc.exists) {
    //   var data = userDoc.data() as Map<String, dynamic>;
    //   var notifications = data["notifications"] ?? {};
    //
    //   pushNotifications.value = notifications['match_notification'] ?? false;
    //   availableBids.value = notifications['message_notification'] ?? false;
    //   bidConfirmations.value = notifications['app_update_notification'] ?? true;
    // }

  }

  /// Save to both SharedPreferences and Firestore
  Future<void> saveToStorage(String key, bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
    // String docId = currentUserController.currentUserData.value?.userData.userId ?? "";
    //
    // await FirebaseFirestore.instance.collection("Users").doc(docId).update({
    //   "notifications.$key": value, // Save under "notifications" map in Firestore
    // });
  }

  /// Toggle Push Notifications
  void togglePushNotifications() async {
    pushNotifications.value = !pushNotifications.value;
    await saveToStorage("match_notification", pushNotifications.value);
  }

  /// Toggle Message Notifications
  void toggleAvailableBids() async {
    availableBids.value = !availableBids.value;
    await saveToStorage("message_notification", availableBids.value);

    if (!availableBids.value) {
      await disableAppNotifications();
    }
  }

  /// Toggle App Update Notifications
  void toggleBidConfirmations() async {
    bidConfirmations.value = !bidConfirmations.value;
    await saveToStorage("app_update_notification", bidConfirmations.value);
  }

  /// Disable all notifications (programmatically)
  Future<void> disableAppNotifications() async {
    print("Notifications disabled!");
  }
}
