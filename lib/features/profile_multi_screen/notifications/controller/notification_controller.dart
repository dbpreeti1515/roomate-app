import 'package:cloud_firestore/cloud_firestore.dart';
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
    print("🔍 Initializing Notification Controller...");  // Debugging line
    syncPreferencesWithFirestore();
  }

  /// Load preferences from SharedPreferences & Firestore
  // Future<void> loadPreferences() async {
  //   print("🔍 Loading preferences from SharedPreferences & Firestore...");  // Debugging line
  //   // SharedPreferences prefs = await SharedPreferences.getInstance();
  //   // pushNotifications.value = prefs.getBool('match_notification') ?? true;
  //   // availableBids.value = prefs.getBool('message_notification') ?? true;
  //   // bidConfirmations.value = prefs.getBool('app_update_notification') ?? true;
  //
  //   // Load from Firestore as fallback or sync
  //   await syncPreferencesWithFirestore();
  // }

  /// Sync local preferences with Firestore (on startup)
  Future<void> syncPreferencesWithFirestore() async {
    String docId = currentUserController.currentUserData.value?.userData.userId ?? "";
    print("🔍 Syncing preferences for UID: $docId");  // Debugging line

    if (docId.isEmpty) {
      print("❌ No UID found, skipping Firestore sync...");  // Debugging line
      return;
    }

    try {
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection("UserNotification")
          .doc(docId)
          .get();

      if (userDoc.exists) {
        print("✅ Document found for UID: $docId");  // Debugging line
        var data = userDoc.data() as Map<String, dynamic>;
        // var notifications = data["notifications"] ?? {};

        pushNotifications.value = data['match_notification'] ?? true;
        availableBids.value = data['message_notification'] ?? true;
        bidConfirmations.value = data['app_update_notification'] ?? true;

        print("🔔 Match Notifications: ${pushNotifications.value}");  // Debugging line
        print("🔔 Message Notifications: ${availableBids.value}");  // Debugging line
        print("🔔 App Update Notifications: ${bidConfirmations.value}");  // Debugging line
      } else {
        // If document does not exist, create it with default values
        print("❌ No document found for UID: $docId. Creating new document with default values...");  // Debugging line

        await FirebaseFirestore.instance.collection("UserNotification").doc(docId).set({
          "match_notification": true,
          "message_notification": true,
          "app_update_notification": true,
        });

        // Set the local variables to true
        pushNotifications.value = true;
        availableBids.value = true;
        bidConfirmations.value = true;

        print("✅ Created new document with default notifications for UID: $docId");  // Debugging line
      }
    } catch (e) {
      print("⚠️ Error syncing preferences with Firestore: $e");  // Debugging line
    }
  }

  /// Save to both SharedPreferences and Firestore
  Future<void> saveToStorage(String key, bool value) async {

    String docId = currentUserController.currentUserData.value?.userData.userId ?? "";
    if (docId.isNotEmpty) {
      try {
        await FirebaseFirestore.instance.collection("UserNotification").doc(docId).update({
          key: value, // Save under "notifications" map in Firestore
        });
        print("✅ Saved '$key' to Firestore for UID: $docId");  // Debugging line
      } catch (e) {
        print("⚠️ Error saving '$key' to Firestore: $e");  // Debugging line
      }
    }
  }

  /// Toggle Push Notifications
  void togglePushNotifications() async {
    print("🔄 Toggling Push Notifications...");  // Debugging line
    pushNotifications.value = !pushNotifications.value;
    print("🔔 Push Notifications: ${pushNotifications.value}");  // Debugging line
    await saveToStorage("match_notification", pushNotifications.value);
  }

  /// Toggle Message Notifications
  void toggleAvailableBids() async {
    print("🔄 Toggling Message Notifications...");  // Debugging line
    availableBids.value = !availableBids.value;
    print("🔔 Message Notifications: ${availableBids.value}");  // Debugging line
    await saveToStorage("message_notification", availableBids.value);

    if (!availableBids.value) {
      await disableAppNotifications();
    }
  }

  /// Toggle App Update Notifications
  void toggleBidConfirmations() async {
    print("🔄 Toggling App Update Notifications...");  // Debugging line
    bidConfirmations.value = !bidConfirmations.value;
    print("🔔 App Update Notifications: ${bidConfirmations.value}");  // Debugging line
    await saveToStorage("app_update_notification", bidConfirmations.value);
  }

  /// Disable all notifications (programmatically)
  Future<void> disableAppNotifications() async {
    print("❌ Notifications disabled!");  // Debugging line
  }
}
