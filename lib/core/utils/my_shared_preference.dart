import 'package:shared_preferences/shared_preferences.dart';

class MySharedPreference {

  // Private constructor
  MySharedPreference._privateConstructor();

  // Single instance
  static final MySharedPreference instance = MySharedPreference._privateConstructor();
  //
  // Future<bool> getMatchNotification() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   return prefs.getBool('match_notification') ?? true;
  // }
  //
  // Future<bool> getMessageNotification() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   return prefs.getBool('message_notification') ?? true;
  // }
  //
  // Future<bool> getAppUpdateNotification() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   return prefs.getBool('app_update_notification') ?? true;
  // }

}