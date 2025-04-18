import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

Future<bool> areUsersInSameCity(double latA, double longA, double latB, double lonB) async {
  
  try {
    // Fetch the city for User A
    List<Placemark> placemarksA = await placemarkFromCoordinates(latA, longA);
    String cityA = placemarksA.isNotEmpty ? placemarksA[0].locality ?? '' : '';

    // Fetch the city for User B
    List<Placemark> placemarksB = await placemarkFromCoordinates(latB, lonB);
    String cityB = placemarksB.isNotEmpty ? placemarksB[0].locality ?? '' : '';
    print("city a $cityA  city b $cityB");
    // Compare city names (case insensitive)
    return cityA.toLowerCase() == cityB.toLowerCase();

  } catch (e) {
    print("Error fetching city names: $e");
    return false;
  }

}
