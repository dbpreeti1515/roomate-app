import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'dart:io';

class DefaultFirebaseOptions {
  static FirebaseOptions get android => const FirebaseOptions(
    apiKey: 'AIzaSyBmmGxxcD3DL0oCN9XiPfHvJtDqU1l9Vuo',
    appId: '1:141501828910:android:8ae8677d1856180c0f74bf',
    messagingSenderId: '141501828910',
    projectId: 'roomease-c67ab',
    storageBucket: 'roomease-c67ab.appspot.com',
  );

  // Add iOS or web configurations here if you have them
  // static FirebaseOptions get ios => FirebaseOptions(...);
  // static FirebaseOptions get web => FirebaseOptions(...);

  /// The currentPlatform getter to choose configuration based on platform
  static FirebaseOptions get currentPlatform {
    if (Platform.isAndroid) {
      return android;
    }
    // Uncomment and complete the following based on your configuration
    // else if (Platform.isIOS) {
    //   return ios;
    // } else if (kIsWeb) {
    //   return web;
    // }

    throw UnsupportedError('DefaultFirebaseOptions are not configured for this platform.');
  }
}
