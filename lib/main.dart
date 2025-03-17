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
import 'data/services/notifications/notification_service.dart';
import 'firebase_options.dart';
import 'theme/theme_helper.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
var uuid = const Uuid();


FirebaseAnalytics analytics = FirebaseAnalytics.instance;

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  final notificationService = NotificationService();
  notificationService.initialize();
  notificationService.showNotification(message.data);
  print("Background Message: ${message.data}");
  final context = navigatorKey.currentContext;
  if (context != null) {
    // context.pushNamed(AppRoute.notification.name);
    //context.push(AppRoutes.NOTIFICATION_SCREEN);
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    ///options: DefaultFirebaseOptions.currentPlatform
  ).then((FirebaseApp value) {
    Get.put(AuthRepository());
  });
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  final notificationService = NotificationService();
  notificationService.initialize();
  notificationService.getToken();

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

  await GetStorage.init();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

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
