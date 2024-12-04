import 'package:cloud_firestore/cloud_firestore.dart';

class TellMeAboutUrModel {
  String? fullName;
  String? dayOfBirth;
  String? monthOfBirth;
  String? yearOfBirth;
  String? gender;
  String? bio;
  String? latitude;
  String? longitude;
  String? location;
  List<String> interests;
  List<String> personalImages;

  TellMeAboutUrModel({
    this.fullName,
    this.dayOfBirth,
    this.monthOfBirth,
    this.yearOfBirth,
    this.gender,
    this.latitude,
    this.longitude,
    this.bio,
    this.location,
    List<String>? interests,
    List<String>? personalImages,
  })  : interests = interests ?? [],
        personalImages = personalImages ?? [];

  // Empty constructor for initializing an empty model
  TellMeAboutUrModel.empty()
      : fullName = '',
        dayOfBirth = '',
        monthOfBirth = '',
        yearOfBirth = '',
        gender = '',
        latitude = '',
        longitude = '',
        bio = '',
        location = '',
        interests = [],
        personalImages = [];

  // Factory method to create an instance from JSON data
  factory TellMeAboutUrModel.fromJson(Map<String, dynamic> json) {
    return TellMeAboutUrModel(
      fullName: json['fullName'],
      dayOfBirth: json['dayOfBirth'],
      monthOfBirth: json['monthOfBirth'],
      yearOfBirth: json['yearOfBirth'],
      gender: json['gender'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      bio: json['bio'],
      location: json['location'],
      interests: List<String>.from(json['interests'] ?? []),
      personalImages: List<String>.from(json['personalImages'] ?? []),
    );
  }

  // Convert instance to a map (for saving to Firestore, etc.)
  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'dayOfBirth': dayOfBirth,
      'monthOfBirth': monthOfBirth,
      'yearOfBirth': yearOfBirth,
      'gender': gender,
      'latitude': latitude,
      'longitude': longitude,
      'bio': bio,
      'location': location,
      'interests': interests,
      'personalImages': personalImages,
    };
  }

  // Factory method to create an instance from Firestore snapshot
  factory TellMeAboutUrModel.fromSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>;
    return TellMeAboutUrModel(
      fullName: data['fullName'],
      dayOfBirth: data['dayOfBirth'],
      monthOfBirth: data['monthOfBirth'],
      yearOfBirth: data['yearOfBirth'],
      gender: data['gender'],
      latitude: data['latitude'],
      longitude: data['longitude'],
      bio: data['bio'],
      location: data['location'],
      interests: List<String>.from(data['interests'] ?? []),
      personalImages: List<String>.from(data['personalImages'] ?? []),
    );
  }

  // A method to check if all mandatory fields are filled
  bool isProfileComplete() {
    return fullName != null &&
        dayOfBirth != null &&
        monthOfBirth != null &&
        yearOfBirth != null &&
        gender != null &&
        bio != null &&
        // location != null &&
        interests.isNotEmpty &&
        personalImages.length >= 2;
  }
}
