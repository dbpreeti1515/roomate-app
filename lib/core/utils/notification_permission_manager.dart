import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationPermissionManager {

  // Private constructor
  NotificationPermissionManager._privateConstructor();

  // Singleton instance
  static final NotificationPermissionManager instance = NotificationPermissionManager._privateConstructor();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Method to check if Match Notifications are enabled
  Future<bool> isMatchNotificationEnabled(String uid) async {
    try {
      print("🔍 Fetching Match Notification settings for UID: $uid"); // Debugging line
      DocumentSnapshot userDoc = await _db.collection("UserNotification").doc(uid).get();

      if (userDoc.exists) {
        print("✅ Document found for UID: $uid"); // Debugging line
        var data = userDoc.data() as Map<String, dynamic>;
        // var notifications = data["notifications"] ?? {};

        print("🔔 Match notification setting: ${data['match_notification']}"); // Debugging line
        return data['match_notification'] ?? true;
      } else {
        print("❌ Document not found for UID: $uid"); // Debugging line
      }
    } catch (e) {
      print("⚠️ Error checking match notification: $e"); // Debugging line
    }
    return true;
  }

  // Method to check if Message Notifications are enabled
  Future<bool> isMessageNotificationEnabled(String uid) async {
    try {
      print("🔍 Fetching Message Notification settings for UID: $uid"); // Debugging line
      DocumentSnapshot userDoc = await _db.collection("UserNotification").doc(uid).get();

      if (userDoc.exists) {
        print("✅ Document found for UID: $uid"); // Debugging line
        var data = userDoc.data() as Map<String, dynamic>;
        // var notifications = data["notifications"] ?? {};

        print("🔔 Message notification setting: ${data['message_notification']}"); // Debugging line
        return data['message_notification'] ?? true;
      } else {
        print("❌ Document not found for UID: $uid"); // Debugging line
      }
    } catch (e) {
      print("⚠️ Error checking message notification: $e"); // Debugging line
    }
    return true;
  }

  // Method to check if App Update Notifications are enabled
  Future<bool> isAppUpdateNotificationEnabled(String uid) async {
    try {
      print("🔍 Fetching App Update Notification settings for UID: $uid"); // Debugging line
      DocumentSnapshot userDoc = await _db.collection("UserNotification").doc(uid).get();

      if (userDoc.exists) {
        print("✅ Document found for UID: $uid"); // Debugging line
        var data = userDoc.data() as Map<String, dynamic>;
        // var notifications = data["notifications"] ?? {};

        print("🔔 App Update notification setting: ${data['app_update_notification']}"); // Debugging line
        return data['app_update_notification'] ?? true;
      } else {
        print("❌ Document not found for UID: $uid"); // Debugging line
      }
    } catch (e) {
      print("⚠️ Error checking app update notification: $e"); // Debugging line
    }
    return true;  // Default to true if any error occurs
  }
}
