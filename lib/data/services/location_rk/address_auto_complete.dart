import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../core/constant/app_urls.dart';

class AddressAutocomplete {
  static Future<List<dynamic>> getSuggestions(
      String input,
      String sessionToken,
      ) async {

    var url = AppUrls().googleAddresUrl;
    var key = AppUrls().kPLACES_API_KEY;
    String request = '$url?input=$input&key=$key&sessiontoken=$sessionToken&components';
    try {
      var response = await http.get(Uri.parse(request));
      var data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return data['predictions'];
      } else {
        throw Exception("Failed to load suggestions");
      }
    } catch (e) {
      throw Exception("Failed to load suggestions");
    }
  }
  static Future<Map<String, String>?> getDistanceAndTime(
      String fromAddress,
      String toAddress,
      ) async {
    String apiKey = AppUrls().kPLACES_API_KEY;
    final url =
        'https://maps.googleapis.com/maps/api/distancematrix/json?origins=${Uri.encodeComponent(fromAddress)}&destinations=${Uri.encodeComponent(toAddress)}&mode=driving&key=$apiKey';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['rows'] != null && data['rows'].isNotEmpty) {
          final elements = data['rows'][0]['elements'];
          if (elements != null && elements.isNotEmpty) {
            final distanceText =
            elements[0]['distance']['text']; // Example: "5.4 km"
            final durationText =
            elements[0]['duration']['text']; // Example: "12 mins"
            return {
              'distance': distanceText,
              'duration': durationText,
            };
          }
        }
        return null;
      } else {
        throw Exception('Failed to fetch data: ${response.body}');
      }
    } catch (e) {
      print('Error fetching distance and time: $e');
      return null;
    }
  }
}