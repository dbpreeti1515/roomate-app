import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {
  // Function to request permission and get current location
  static Future<Map<String, String>> getCurrentLocation(BuildContext context) async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showLocationDialog(context, "Location services are disabled. Please enable them in settings.");
      return {'error': 'denied'};
    }

    // Check and request permission to access location
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showLocationDialog(context, "Location permission is denied. Please allow access to location.");
        return {'error': 'denied'};
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showLocationDialog(context, "Location permission is permanently denied. Please enable it in settings.");
      return {'error': 'denied'};
    }

    // Get the current position (latitude and longitude)
    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);

    // Convert latitude and longitude to address using geocoding
    List<Placemark> placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);
    if (placemarks.isEmpty) {
      _showLocationDialog(context, "Unable to get location details. Please try again.");
      return {'error': 'denied'};
    }

    Placemark place = placemarks[0];

    // Extract locality and city/district
    String currentLocation = place.subLocality ?? 'Unknown locality';
    String currentCity = place.subAdministrativeArea ?? 'Unknown city';

    print(currentCity + " " + currentLocation);
    return {
      'locality': currentLocation,
      'city': currentCity,
    };
  }

  // Custom function to show an error dialog for location permission issues
  static void _showLocationDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Location Permission Required"),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: Text("OK"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}