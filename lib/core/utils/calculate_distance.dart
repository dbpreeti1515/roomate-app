

import 'dart:developer' as logger;
import 'dart:math';

import '../../commonModals/user_model/matchPreferencesModel.dart';
import '../../commonModals/user_model/userModel.dart';
double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
  const earthRadius = 6371; // Radius of Earth in kilometers
  double dLat = _degreesToRadians(lat2 - lat1);
  double dLon = _degreesToRadians(lon2 - lon1);

  double a = sin(dLat / 2) * sin(dLat / 2) +
      cos(_degreesToRadians(lat1)) *
          cos(_degreesToRadians(lat2)) *
          sin(dLon / 2) *
          sin(dLon / 2);

  double c = 2 * atan2(sqrt(a), sqrt(1 - a));
  return earthRadius * c; // Distance in kilometers

}

double _degreesToRadians(double degrees) {
  return degrees * (pi / 180);
}

bool isInRange(
    {
      required double latA,
      required double lonA,
      required double latB,
      required double lonB,
      required double minDistance,//50
      required double maxDistance //70
    }){

  // Parse the search radius from preferences and apply as the maximum allowed distance
  double distance = 0.0; //65

  distance = calculateDistance(
      latA, lonA, latB, lonB
  );

   // Round distance to 2 decimal places
   distance = double.parse(distance.toStringAsFixed(0));

  // logger.log(
  //     'User is trying to be inside the the search radius: ${distance.toStringAsFixed(2)}  km > ${minDistance} km && $distance  <=$maxDistance ${distance <= maxDistance}' );
  // Filter out users who are outside the search radius
  if (distance >= minDistance  && distance <= maxDistance) {
    // logger.log(
    //     'User is inside the the search radius: ${distance.toStringAsFixed(2)} km > ${minDistance} km' );
    return true;
  }
return false;
}



