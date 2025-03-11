import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import '../../../main.dart';

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static const platform = MethodChannel('com.example.app/notification');
  final _localNotifications = FlutterLocalNotificationsPlugin();


  Future<void> initialize() async {
    await Firebase.initializeApp();
    await _requestPermission();
    await _initializeLocalNotifications();
    setupForegroundNotificationHandler();
    _setupBackgroundNotificationHandler();
    _setupTokenRefreshHandler();

    // Handle notification when the app is terminated
    _handleTerminatedNotification();

    platform.setMethodCallHandler(_handleNotificationMethodCall);
  }

  Future<void> _handleNotificationMethodCall(MethodCall call) async {
    BuildContext context = navigatorKey.currentContext!;
    // context.pushNamed(AppRoute.notification.name);
    // context.push(AppRoutes.NOTIFICATION_SCREEN);
  }

  Future<void> _requestPermission() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    } else {
      print('User declined or has not accepted permission');
    }
  }

  final _androidChannel = const AndroidNotificationChannel(
      "high_importance_channel", "High Importance Notifications",
      description: 'This channel is used for important notifications',
      importance: Importance.defaultImportance);

  Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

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

    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        print("User tappedffdffff on notification: ${response.payload}");
        print("#########################################");
        _handleNotificationTap(response);
      },
    );
  }

  void setupForegroundNotificationHandler() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _showNotification(message);
    });
  }

  void _setupBackgroundNotificationHandler() {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  static Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
    print("Handling a background message: ${message.messageId}");
  }

  Future<void> _showNotification(RemoteMessage message) async {
    print("R###########################");
    print("Foreground Notification Payload: ${message.data}");
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'default_channel',
      'Default',
      importance: Importance.max,
      priority: Priority.high,
    );


    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      sound: "default", // Explicitly set sound
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _flutterLocalNotificationsPlugin.show(
      message.hashCode,
      message.notification?.title ?? 'Notification',
      message.notification?.body ?? '',
      details,
    );
  }

  // Future<void> _showNotification(RemoteMessage message) async {
  //
  //   final notification = message.notification;
  //   if(notification == null)return;
  //   _localNotifications.show(
  //     notification.hashCode,
  //     notification.title,
  //     notification.body,
  //     NotificationDetails(
  //       android: AndroidNotificationDetails(_androidChannel.id,
  //           _androidChannel.name,
  //         channelDescription: _androidChannel.description,
  //         icon: '@drawable/ic_launcher',
  //
  //
  //       )
  //     ),
  //     payload: jsonEncode(message.toMap()),
  //
  //   );
  //
  // }

  void _handleNotificationTap(NotificationResponse response) {
    // Delay navigation until context is ready

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigateToNotificationScreen();
    });
  }

  void _navigateToNotificationScreen() {
    final context = navigatorKey.currentContext; // Access the context
    if (context != null) {
      print("Navigating to the notification screen");
      // context.pushNamed(AppRoute.notification.name);
      // context.push(AppRoutes.NOTIFICATION_SCREEN);
    } else {
      print("Navigator context is null, can't navigate");
    }
  }

  Future<String?> getToken() async {
    String? token = await _firebaseMessaging.getToken();
    print("FCM Token: $token");
    return token;
  }

  void _setupTokenRefreshHandler() {
    _firebaseMessaging.onTokenRefresh.listen((newToken) {
      print("Refreshed FCM Token: $newToken");
    });
  }

  void _handleTerminatedNotification() {
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        print(
            "App launched from terminated state by notification: ${message.data}");
        _navigateToNotificationScreen(); // Modify based on your app's requirements
      }
    });
  }

  Future<void> sendPushNotification(
      String token, String title, String body) async {
    Uri url = Uri.parse(
        "https://us-central1-roomease-c67ab.cloudfunctions.net/sendNotification"); // ✅ Updated URL

    Map<String, dynamic> notification = {
      "token":
          "eKanSSHXS2eJeeGv5z_i2Y:APA91bGP17eWHlygI7qcJA4izMy2pWNbGP3T3jy2JZtViGj_K92UypYSu2413A5VRtWMtj6j8RFhvpKRJS4sykVAYa7_GrySbg9GWFtfP6PHKzgMBkfgrYg",
      "title": title,
      "body": body,
    };

    try {
      var response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(notification),
      );
      if (response.statusCode == 200) {
        print("✅ Push notification sent successfully!");
        print(response.body); //
      } else {
        print("samane wale ka token : $token");
        print("❌ Failed to send push notification.");
        print("⚠️ Response Status: ${response.statusCode}");
        print("⚠️ Response Body: ${response.body}");
        print("⚠️ Response Headers: ${response.headers}");
      }
    } catch (e) {
      print("🚨 Exception occurred while sending push notification!");
      print("🛑 Error: $e");
    }
  }





}
