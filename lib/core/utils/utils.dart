import 'package:geocoding/geocoding.dart';

import '../../features/flat_personal_profile_screen/model/blocked_user_model.dart';

class Utils{
  // Getting the lat and long form address
  static Future<List<Location>> getCordinates(String address) async {
    return await locationFromAddress(address);
}

  static bool isUserBlocked(List<BlockUserModel> blockedUsers, String uid) {
    for (var user in blockedUsers) {
      if (user.blockedUserUid == uid) {
        return true; // Return true if the uid is found
      }
    }
    return false; // Return false if the uid is not found
  }

}

