import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../../../main.dart';
import 'package:http/http.dart' as http;

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  // Flag to prevent duplicate notifications
  bool isNotificationAlreadyShown = false;
  Future<void> initialize() async {
    print("[DEBUG] Initializing Firebase...");
    // await Firebase.initializeApp();
    print("[DEBUG] Firebase initialized.");
    print("[DEBUG] Requesting notification permissions...");
    await _requestPermission();
    print("[DEBUG] Initializing local notifications...");
    await _initializeLocalNotifications();
    print("[DEBUG] Setting up foreground notification handler...");
    setupForegroundNotificationHandler();
    print("[DEBUG] Setting up background notification handler...");
    _setupBackgroundNotificationHandler();
    print("[DEBUG] Setting up token refresh handler...");
    _setupTokenRefreshHandler();
    print("[DEBUG] Handling notifications in terminated state...");
    _handleTerminatedNotification();
    print("[DEBUG] Notification service initialization complete.");
  }

  Future<void> getAPNSToken() async {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      String? apnsToken = await _firebaseMessaging.getAPNSToken();
      debugPrint("APNs Token: $apnsToken");
    }
  }

  Future<void> _requestPermission() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    print(
        "[DEBUG] Notification permission status: ${settings.authorizationStatus}");
    if (settings.authorizationStatus != AuthorizationStatus.authorized) {
      print("[DEBUG] User declined or has not accepted permissions.");
    }
  }

  Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings('@drawable/ic_launcher');
    const DarwinInitializationSettings iosInitializationSettings =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      defaultPresentAlert: true,
      defaultPresentBadge: true,
      defaultPresentSound: true,
    );
    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: androidInitializationSettings,
      iOS: iosInitializationSettings,
    );
    print("[DEBUG] Initializing FlutterLocalNotificationsPlugin...");
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        print("[DEBUG] Notification tapped: ${response.payload}");
        _handleNotificationTap(response);
      },
    );
  }

  void setupForegroundNotificationHandler() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print("[DEBUG] Foreground notification received: ${message.data}");
      // Only show manual notification if the message does NOT already have a "notification" payload

      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;

      if (notification != null && android != null) {
        await showNotification(
            {"title": notification.title, "body": notification.body});
      } else {
        print(
            "[DEBUG] iOS will handle notification display, skipping manual notification.");
      }
    });
  }

  void _setupBackgroundNotificationHandler() {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
    print("[DEBUG] Background notification received: ${message.messageId}");
  }

  Future<void> showNotification(Map<String, dynamic> message) async {
    print("[DEBUG] New Notification Received: $message");

    if(
      message['title'] == null || message['body'] == null) {
      print("[DEBUG] -------- Notification title or body is null, skipping notification.");
      return;
    }
    String messageTitle = message['title'] ?? 'No Title';
    String messageContent = message['body'] ?? 'No Content';

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'default_channel',
      'Default',
      channelDescription: 'Default notification channel',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );
    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      sound: "default",
    );
    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );
    await _flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      messageTitle,
      messageContent,
      notificationDetails,
    );
  }

  void _handleNotificationTap(NotificationResponse response) {
    print("[DEBUG] Handling notification tap...");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigateToNotificationScreen();
    });
  }

  void _navigateToNotificationScreen() {
    final context = navigatorKey.currentContext;
    if (context != null) {
      print("[DEBUG] Navigating to the notification screen.");
      // Get.to(NotificationDetails());
    } else {
      print("[DEBUG] Navigator context is null, cannot navigate.");
    }
  }

  Future<String> getToken() async {
    // await getAPNSToken();
    String token = await _firebaseMessaging.getToken() ?? '';
    print("[DEBUG] FCM Token retrieved: $token");
    return token;
  }

  void _setupTokenRefreshHandler() {
    _firebaseMessaging.onTokenRefresh.listen((newToken) {
      print("[DEBUG] Token refreshed: $newToken");
    });
  }

  void _handleTerminatedNotification() {
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        print(
            "[DEBUG] Notification opened from terminated state: ${message.data}");
        _navigateToNotificationScreen();
      }
    });
  }

  /// Comment to commit
  // Future<void> sendPushNotification(
  //     String token, String title, String body) async {
  //   String toke = await getToken();
  //   // print("$token = $toke-----------------------------------");
  //   Uri url = Uri.parse(
  //       "https://us-central1-roomease-c67ab.cloudfunctions.net/sendNotification"); // :white_check_mark: Updated URL
  //   Map<String, dynamic> notificationData = {
  //     "token": token,
  //     "title": title,
  //     "body": body,
  //   };
  //   try {
  //     var response = await http.post(
  //       url,
  //       headers: {"Content-Type": "application/json"},
  //       body: jsonEncode(notificationData),
  //     );
  //     if (response.statusCode == 200) {
  //       print(":white_check_mark: Push notification sent successfully!");
  //     } else {
  //       //
  //       print(
  //           ":x: Failed to send push notification 88888: ${response.body} ${response.statusCode} ${response.reasonPhrase}");
  //     }
  //   } catch (e) {
  //     print(":x: Error sending push notification: $e");
  //   }
  // }

  Future<void> sendPushNotification(String token, String title, String body) async {
    String toke = await getToken();
    // print("Sending notification:");
    // print("Token passed: $token");
    // print("Device token: $toke");
    // print("Title: $title");
    // print("Body: $body");

    if(title.isEmpty || body.isEmpty) {
      print("❌ Title or body is empty. Notification not sent.");
      return;
    }
    Uri url = Uri.parse(
        "https://us-central1-roomease-c67ab.cloudfunctions.net/sendNotification"); // Updated URL

    Map<String, dynamic> notificationData = {
      "token": token,
      "title": title,
      "body": body,
    };

    try {
      var response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(notificationData),
      );

      print("Response status code: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        print("✅ Push notification sent successfully!");
      } else {
        print("❌ Failed to send push notification:---");
        print("Status: ${response.statusCode} ${response.reasonPhrase}");
        print("Response body: ${response.body}");
      }
    } catch (e,s) {
      print("❌ Error sending push notification: $e");
    }
  }

}
