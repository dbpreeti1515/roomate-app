import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:uuid/uuid.dart';
import 'core/routes/app_routes.dart';
import 'core/routes/route_constant.dart';
import 'data/repositories/auth_repository.dart';
import 'firebase_options.dart';
import 'theme/theme_helper.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
var uuid = const Uuid();

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {

  // Get.toNamed(RouteConstants.AUDIO_CALL_SCREEN);
  // Get.to(
  //     CallAcceptDeclinePage(
  //       user: user.value!,
  //       callType: callType == 'video' ? CallType.video : CallType.audio,
  //       callStatus: DuringCallStatus.ringing,
  //       roomId: roomId!,
  //     ),

  await Firebase.initializeApp();
}

FirebaseAnalytics analytics = FirebaseAnalytics.instance;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    ///options: DefaultFirebaseOptions.currentPlatform
  ).then((FirebaseApp value) {
    Get.put(AuthRepository());
  });

  if(!kDebugMode) {
    await FirebaseAppCheck.instance.activate(
      androidProvider: AndroidProvider.playIntegrity,
      appleProvider: AppleProvider.appAttest,
      webProvider: ReCaptchaV3Provider('recaptcha-v3-site-key'),
    );
  } else {
    await FirebaseAppCheck.instance.activate(
      androidProvider: AndroidProvider.debug,
      appleProvider: AppleProvider.debug,
    );
  }

  // await FirebaseAppCheck.instance.activate(
  //   androidProvider: AndroidProvider.playIntegrity,
  //   // appleProvider: AppleProvider.appAttest,
  //   webProvider: ReCaptchaV3Provider('recaptcha-v3-site-key'),
  // );

  // Check if the user is authenticated before proceeding
  User? user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    // If not authenticated, handle the sign-in process
    print('-------------User is not authenticated------------');
    // Navigate to login screen (optional)
  } else {
    // Proceed with token handling if the user is authenticated
    print('-------------User is authenticated-------------');

    // Refresh the App Check token
    // await FirebaseAppCheck.instance.getToken(true).then((token) {
    //   print('-------------App Check Token:------------- $token'); // Log or use the token as needed
    // }).catchError((e) {
    //   print('-------------Error getting App Check token:------------- $e');
    // });
  }


  // final NotificationServices notificationServices = NotificationServices();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  // Hide the status bar
  // SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [SystemUiOverlay.bottom]);

  await GetStorage.init();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Configure status bar visibility and color
  // SystemChrome.setEnabledSystemUIMode(
  //     SystemUiMode.manual, overlays: SystemUiOverlay.values);
  // SystemChrome.setSystemUIOverlayStyle(
  //     SystemUiOverlayStyle(statusBarColor: Colors.transparent));

  // await FirebaseAppCheck.instance.activate(
  //   androidProvider: AndroidProvider.debug,
  //   appleProvider: AppleProvider.appAttest,
  //   webProvider: ReCaptchaV3Provider('recaptcha-v3-site-key'),  );
  // Request permission to receive notifications
  // NotificationSettings settings = await messaging.requestPermission(
  //   alert: true,
  //   announcement: false,
  //   badge: true,
  //   carPlay: false,
  //   criticalAlert: false,
  //   provisional: false,
  //   sound: true,
  // );
  //
  // if (settings.authorizationStatus == AuthorizationStatus.authorized) {
  //   print('User granted permission');
  //
  //   // Get the token
  //   String? token = await messaging.getToken();
  //   print('FCM Token: $token');
  // } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
  //   print('User granted provisional permission');
  // } else {
  //   print('User declined or has not accepted permission');
  // }

  /// -- Initialize Crashlytics
  // Pass all uncaught "fatal" errors from the framework to Crashlytics
  // FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  // FlutterError.onError = (errorDetails) {
  //   FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  // };
  // // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  // PlatformDispatcher.instance.onError = (error, stack) {
  //   FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
  //   return true;
  // };

//  await Future.delayed(const Duration(milliseconds: 300));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routeInformationParser: AppRouter.router.routeInformationParser,
      routerDelegate: AppRouter.router.routerDelegate,
      routeInformationProvider: AppRouter.router.routeInformationProvider,
      title: 'RoomMate App',
    ///  initialBinding: InitialBindings(),
      theme: theme,
     //  getPages: AppRoutes.pages,
     //  initialRoute: AppRoutes.onBoarding,
     // home: SplashScreen(),
    );
  }
}
