import 'package:geocoding/geocoding.dart';

class Utils{
  // Getting the lat and long form address
  static Future<List<Location>> getCordinates(String address) async {
    return await locationFromAddress(address);
}
}