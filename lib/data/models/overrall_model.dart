
import 'package:cloud_firestore/cloud_firestore.dart';


class OverallModel {
  OverallModel({
    required this.listYourFlat,
    required this.tellUsAboutYourself,
    required this.deviceToken,
    required this.roomiePreference,
    required this.whatAreYouLookingFor,
    required this.lifestyleFit,
    required this.userData,
    required this.status,
    required this.updatedAt,
    this.likedUser,
  });
  late final ListYourFlat listYourFlat;
  late final TellUsAboutYourself tellUsAboutYourself;
  late final List<dynamic> deviceToken;
  late final RoomiePreference roomiePreference;
  late final String whatAreYouLookingFor;
  late final LifestyleFit lifestyleFit;
  late final UserData userData;
  late final bool status;
  late final String updatedAt;
  List? likedUser;

  OverallModel.fromJson(Map<String, dynamic> json){
    listYourFlat = ListYourFlat.fromJson(json['list_your_flat']);
    tellUsAboutYourself = TellUsAboutYourself.fromJson(json['tell_us_about_yourself']);
    deviceToken = List.castFrom<dynamic, dynamic>(json['device_token']);
    roomiePreference = RoomiePreference.fromJson(json['roomie_preference']);
    whatAreYouLookingFor = json['whatAreYouLookingFor'];
    lifestyleFit = LifestyleFit.fromJson(json['lifestyle_fit']);
    userData = UserData.fromJson(json['user_data']);
    status = json['status'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['list_your_flat'] = listYourFlat.toJson();
    _data['tell_us_about_yourself'] = tellUsAboutYourself.toJson();
    _data['device_token'] = deviceToken;
    _data['roomie_preference'] = roomiePreference.toJson();
    _data['whatAreYouLookingFor'] = whatAreYouLookingFor;
    _data['lifestyle_fit'] = lifestyleFit.toJson();
    _data['user_data'] = userData.toJson();
    _data['status'] = status;
    _data['updatedAt'] = updatedAt;
    return _data;
  }
}

class ListYourFlat {
  ListYourFlat({
    required this.flatDescription,
    required this.selectedAmenities,
    required this.flatType,
    required this.rentPerPerson,
    required this.personalImages,
    required this.personalVideo,
  });
  late final String flatDescription;
  late final List<String> selectedAmenities;
  late final String flatType;
  late final String rentPerPerson;
  late final List<String> personalImages;
  late final String personalVideo;

  ListYourFlat.fromJson(Map<String, dynamic> json){
    flatDescription = json['flatDescription'];
    selectedAmenities = List.castFrom<dynamic, String>(json['selectedAmenities']);
    flatType = json['flatType'];
    rentPerPerson = json['rentPerPerson'];
    personalImages = List.castFrom<dynamic, String>(json['personalImages']);
    personalVideo = json['personalVideo'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['flatDescription'] = flatDescription;
    _data['selectedAmenities'] = selectedAmenities;
    _data['flatType'] = flatType;
    _data['rentPerPerson'] = rentPerPerson;
    _data['personalImages'] = personalImages;
    _data['personalVideo'] = personalVideo;
    return _data;
  }
}

class TellUsAboutYourself {
  TellUsAboutYourself({
    required this.createdAt,
    required this.gender,
    required this.dayOfBirth,
    required this.selectedServiceTypes,
    required this.fullName,
    required this.bio,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.personalImages,
    required this.monthOfBirth,
    required this.yearOfBirth,
  });
  late final String createdAt;
  late final String gender;
  late final String dayOfBirth;
  late final List<String> selectedServiceTypes;
  late final String fullName;
  late final String bio;
  late final String location;
  late final String latitude;
  late final String longitude;
  late final List<String> personalImages;
  late final String monthOfBirth;
  late final String yearOfBirth;

  TellUsAboutYourself.fromJson(Map<String, dynamic> json){
    createdAt = json['createdAt'];
    gender = json['gender'];
    dayOfBirth = json['dayOfBirth'];
    selectedServiceTypes = List.castFrom<dynamic, String>(json['selectedServiceTypes']);
    fullName = json['fullName'];
    bio = json['bio'];
    location = json['location'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    personalImages = List.castFrom<dynamic, String>(json['personalImages']);
    monthOfBirth = json['monthOfBirth'];
    yearOfBirth = json['yearOfBirth'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['createdAt'] = createdAt;
    _data['gender'] = gender;
    _data['dayOfBirth'] = dayOfBirth;
    _data['selectedServiceTypes'] = selectedServiceTypes;
    _data['fullName'] = fullName;
    _data['bio'] = bio;
    _data['location'] = location;
    _data['latitude'] = latitude;
    _data['longitude'] = longitude;
    _data['personalImages'] = personalImages;
    _data['monthOfBirth'] = monthOfBirth;
    _data['yearOfBirth'] = yearOfBirth;
    return _data;
  }
}

class RoomiePreference {

  RoomiePreference({
    required this.outgoingness,
    required this.drinking,
    required this.sleepingSchedule,
    required this.spendingHabits,
    required this.smoking,
    required this.maxPreferredValue,
    required this.relationshipStatus,
    required this.lookingFor,
    required this.diet,
    required this.minPreferredValue,
    required this.musicLover,
    required this.cleanliness,
  });

  late final String outgoingness;
  late final String drinking;
  late final String sleepingSchedule;
  late final String spendingHabits;
  late final String smoking;
  late final String maxPreferredValue;
  late final String relationshipStatus;
  late final List<String> lookingFor;
  late final String diet;
  late final String minPreferredValue;
  late final String musicLover;
  late final String cleanliness;

  RoomiePreference.fromJson(Map<String, dynamic> json){
    outgoingness = json['outgoingness'];
    drinking = json['drinking'];
    sleepingSchedule = json['sleepingSchedule'];
    spendingHabits = json['spendingHabits'];
    smoking = json['smoking'];
    maxPreferredValue = json['maxPreferredValue'];
    relationshipStatus = json['relationshipStatus'];
    lookingFor = List.castFrom<dynamic, String>(json['lookingFor']);
    diet = json['diet'];
    minPreferredValue = json['minPreferredValue'];
    musicLover = json['musicLover'];
    cleanliness = json['cleanliness'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['outgoingness'] = outgoingness;
    _data['drinking'] = drinking;
    _data['sleepingSchedule'] = sleepingSchedule;
    _data['spendingHabits'] = spendingHabits;
    _data['smoking'] = smoking;
    _data['maxPreferredValue'] = maxPreferredValue;
    _data['relationshipStatus'] = relationshipStatus;
    _data['lookingFor'] = lookingFor;
    _data['diet'] = diet;
    _data['minPreferredValue'] = minPreferredValue;
    _data['musicLover'] = musicLover;
    _data['cleanliness'] = cleanliness;
    return _data;
  }
}

class LifestyleFit {
  LifestyleFit({
    required this.outgoingness,
    required this.drinking,
    required this.spendingHabits,
    required this.sleepingSchedule,
    required this.smoking,
    required this.relationshipStatus,
    required this.diet,
    required this.musicLover,
    required this.cleanliness,
  });
  late final String outgoingness;
  late final String drinking;
  late final String spendingHabits;
  late final String sleepingSchedule;
  late final String smoking;
  late final String relationshipStatus;
  late final String diet;
  late final String musicLover;
  late final String cleanliness;

  LifestyleFit.fromJson(Map<String, dynamic> json){
    outgoingness = json['outgoingness'];
    drinking = json['drinking'];
    spendingHabits = json['spendingHabits'];
    sleepingSchedule = json['sleepingSchedule'];
    smoking = json['smoking'];
    relationshipStatus = json['relationshipStatus'];
    diet = json['diet'];
    musicLover = json['musicLover'];
    cleanliness = json['cleanliness'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['outgoingness'] = outgoingness;
    _data['drinking'] = drinking;
    _data['spendingHabits'] = spendingHabits;
    _data['sleepingSchedule'] = sleepingSchedule;
    _data['smoking'] = smoking;
    _data['relationshipStatus'] = relationshipStatus;
    _data['diet'] = diet;
    _data['musicLover'] = musicLover;
    _data['cleanliness'] = cleanliness;
    return _data;
  }
}

class UserData {
  UserData({
    required this.address,
    required this.userImage,
    required this.userId,
    required this.phone,
    required this.name,
    required this.createdAt,
    required this.email,
  });
  late final String address;
  late final String userImage;
  late final String userId;
  late final int phone;
  late final String name;
  late final String createdAt;
  late final String email;

  UserData.fromJson(Map<String, dynamic> json){
    address = json['address'];
    userImage = json['user_image'];
    userId = json['user_id'];
    phone = json['phone'];
    name = json['name'];
    createdAt = json['created_at'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['address'] = address;
    _data['user_image'] = userImage;
    _data['user_id'] = userId;
    _data['phone'] = phone;
    _data['name'] = name;
    _data['created_at'] = createdAt;
    _data['email'] = email;
    return _data;
  }
}

// class OverallModel {
//   OverallModel({
//     required this.listYourFlat,
//     required this.tellUsAboutYourself,
//     required this.deviceToken,
//     required this.roomiePreference,
//     required this.whatAreYouLookingFor,
//     required this.lifestyleFit,
//     required this.userData,
//     required this.status,
//     required this.updatedAt,
//   });
//   late final ListYourFlat listYourFlat;
//   late final TellUsAboutYourself tellUsAboutYourself;
//   late final List<dynamic> deviceToken;
//   late final RoomiePreference roomiePreference;
//   late final String whatAreYouLookingFor;
//   late final LifestyleFit lifestyleFit;
//   late final UserData userData;
//   late final bool status;
//   late final String updatedAt;
//
//   OverallModel.fromJson(Map<String, dynamic> json){
//     listYourFlat = ListYourFlat.fromJson(json['list_your_flat']);
//     tellUsAboutYourself = TellUsAboutYourself.fromJson(json['tell_us_about_yourself']);
//     deviceToken = List.castFrom<dynamic, dynamic>(json['device_token']);
//     roomiePreference = RoomiePreference.fromJson(json['roomie_preference']);
//     whatAreYouLookingFor = json['whatAreYouLookingFor'];
//     lifestyleFit = LifestyleFit.fromJson(json['lifestyle_fit']);
//     userData = UserData.fromJson(json['user_data']);
//     status = json['status'];
//     updatedAt = json['updatedAt'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['list_your_flat'] = listYourFlat.toJson();
//     _data['tell_us_about_yourself'] = tellUsAboutYourself.toJson();
//     _data['device_token'] = deviceToken;
//     _data['roomie_preference'] = roomiePreference.toJson();
//     _data['whatAreYouLookingFor'] = whatAreYouLookingFor;
//     _data['lifestyle_fit'] = lifestyleFit.toJson();
//     _data['user_data'] = userData.toJson();
//     _data['status'] = status;
//     _data['updatedAt'] = updatedAt;
//     return _data;
//   }
// }
//
// class ListYourFlat {
//   ListYourFlat({
//     required this.flatDescription,
//     required this.selectedAmenities,
//     required this.flatType,
//     required this.rentPerPerson,
//     required this.personalImages,
//     required this.personalVideo,
//   });
//   late final String flatDescription;
//   late final List<String> selectedAmenities;
//   late final String flatType;
//   late final String rentPerPerson;
//   late final List<String> personalImages;
//   late final String personalVideo;
//
//   ListYourFlat.fromJson(Map<String, dynamic> json){
//     flatDescription = json['flatDescription'];
//     selectedAmenities = List.castFrom<dynamic, String>(json['selectedAmenities']);
//     flatType = json['flatType'];
//     rentPerPerson = json['rentPerPerson'];
//     personalImages = List.castFrom<dynamic, String>(json['personalImages']);
//     personalVideo = json['personalVideo'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['flatDescription'] = flatDescription;
//     _data['selectedAmenities'] = selectedAmenities;
//     _data['flatType'] = flatType;
//     _data['rentPerPerson'] = rentPerPerson;
//     _data['personalImages'] = personalImages;
//     _data['personalVideo'] = personalVideo;
//     return _data;
//   }
// }
//
// class TellUsAboutYourself {
//   TellUsAboutYourself({
//     required this.createdAt,
//     required this.gender,
//     required this.dayOfBirth,
//     required this.selectedServiceTypes,
//     required this.fullName,
//     required this.bio,
//     required this.location,
//     required this.personalImages,
//     required this.monthOfBirth,
//     required this.yearOfBirth,
//   });
//   late final String createdAt;
//   late final String gender;
//   late final String dayOfBirth;
//   late final List<String> selectedServiceTypes;
//   late final String fullName;
//   late final String bio;
//   late final String location;
//   late final List<String> personalImages;
//   late final String monthOfBirth;
//   late final String yearOfBirth;
//
//   TellUsAboutYourself.fromJson(Map<String, dynamic> json){
//     // Handle Timestamp conversion here for 'createdAt'
//     createdAt = json['createdAt'] is Timestamp
//         ? (json['createdAt'] as Timestamp).toDate().toIso8601String()
//         : json['createdAt'];
//     gender = json['gender'];
//     dayOfBirth = json['dayOfBirth'];
//     selectedServiceTypes = List.castFrom<dynamic, String>(json['selectedServiceTypes']);
//     fullName = json['fullName'];
//     bio = json['bio'];
//     location = json['location'];
//     personalImages = List.castFrom<dynamic, String>(json['personalImages']);
//     monthOfBirth = json['monthOfBirth'];
//     yearOfBirth = json['yearOfBirth'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['createdAt'] = createdAt;
//     _data['gender'] = gender;
//     _data['dayOfBirth'] = dayOfBirth;
//     _data['selectedServiceTypes'] = selectedServiceTypes;
//     _data['fullName'] = fullName;
//     _data['bio'] = bio;
//     _data['location'] = location;
//     _data['personalImages'] = personalImages;
//     _data['monthOfBirth'] = monthOfBirth;
//     _data['yearOfBirth'] = yearOfBirth;
//     return _data;
//   }
// }
//
// class RoomiePreference {
//   RoomiePreference({
//     required this.outgoingness,
//     required this.drinking,
//     required this.sleepingSchedule,
//     required this.spendingHabits,
//     required this.smoking,
//     required this.maxPreferredValue,
//     required this.relationshipStatus,
//     required this.lookingFor,
//     required this.diet,
//     required this.minPreferredValue,
//     required this.musicLover,
//     required this.cleanliness,
//   });
//   late final String outgoingness;
//   late final String drinking;
//   late final String sleepingSchedule;
//   late final String spendingHabits;
//   late final String smoking;
//   late final String maxPreferredValue;
//   late final String relationshipStatus;
//   late final List<String> lookingFor;
//   late final String diet;
//   late final String minPreferredValue;
//   late final String musicLover;
//   late final String cleanliness;
//
//   RoomiePreference.fromJson(Map<String, dynamic> json){
//     outgoingness = json['outgoingness'];
//     drinking = json['drinking'];
//     sleepingSchedule = json['sleepingSchedule'];
//     spendingHabits = json['spendingHabits'];
//     smoking = json['smoking'];
//     maxPreferredValue = json['maxPreferredValue'];
//     relationshipStatus = json['relationshipStatus'];
//     lookingFor = List.castFrom<dynamic, String>(json['lookingFor']);
//     diet = json['diet'];
//     minPreferredValue = json['minPreferredValue'];
//     musicLover = json['musicLover'];
//     cleanliness = json['cleanliness'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['outgoingness'] = outgoingness;
//     _data['drinking'] = drinking;
//     _data['sleepingSchedule'] = sleepingSchedule;
//     _data['spendingHabits'] = spendingHabits;
//     _data['smoking'] = smoking;
//     _data['maxPreferredValue'] = maxPreferredValue;
//     _data['relationshipStatus'] = relationshipStatus;
//     _data['lookingFor'] = lookingFor;
//     _data['diet'] = diet;
//     _data['minPreferredValue'] = minPreferredValue;
//     _data['musicLover'] = musicLover;
//     _data['cleanliness'] = cleanliness;
//     return _data;
//   }
// }
//
// class LifestyleFit {
//   LifestyleFit({
//     required this.outgoingness,
//     required this.drinking,
//     required this.spendingHabits,
//     required this.sleepingSchedule,
//     required this.smoking,
//     required this.relationshipStatus,
//     required this.diet,
//     required this.musicLover,
//     required this.cleanliness,
//   });
//   late final String outgoingness;
//   late final String drinking;
//   late final String spendingHabits;
//   late final String sleepingSchedule;
//   late final String smoking;
//   late final String relationshipStatus;
//   late final String diet;
//   late final String musicLover;
//   late final String cleanliness;
//
//   LifestyleFit.fromJson(Map<String, dynamic> json){
//     outgoingness = json['outgoingness'];
//     drinking = json['drinking'];
//     spendingHabits = json['spendingHabits'];
//     sleepingSchedule = json['sleepingSchedule'];
//     smoking = json['smoking'];
//     relationshipStatus = json['relationshipStatus'];
//     diet = json['diet'];
//     musicLover = json['musicLover'];
//     cleanliness = json['cleanliness'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['outgoingness'] = outgoingness;
//     _data['drinking'] = drinking;
//     _data['spendingHabits'] = spendingHabits;
//     _data['sleepingSchedule'] = sleepingSchedule;
//     _data['smoking'] = smoking;
//     _data['relationshipStatus'] = relationshipStatus;
//     _data['diet'] = diet;
//     _data['musicLover'] = musicLover;
//     _data['cleanliness'] = cleanliness;
//     return _data;
//   }
// }
//
// class UserData {
//   UserData({
//     required this.address,
//     required this.userImage,
//     required this.userId,
//     required this.phone,
//     required this.name,
//     required this.createdAt,
//     required this.email,
//   });
//   late final String address;
//   late final String userImage;
//   late final String userId;
//   late final int phone;
//   late final String name;
//   late final String createdAt;
//   late final String email;
//
//   UserData.fromJson(Map<String, dynamic> json){
//     address = json['address'];
//     userImage = json['user_image'];
//     userId = json['user_id'];
//     phone = json['phone'];
//     name = json['name'];
//     // Handle Timestamp field 'createdAt'
//     createdAt = json['created_at'] is Timestamp
//         ? (json['created_at'] as Timestamp).toDate().toIso8601String()
//         : json['created_at']; // Or .toString() if you prefer
//
//     email = json['email'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['address'] = address;
//     _data['user_image'] = userImage;
//     _data['user_id'] = userId;
//     _data['phone'] = phone;
//     _data['name'] = name;
//     _data['created_at'] = createdAt;
//     _data['email'] = email;
//     return _data;
//   }
// }

///*********************************************

// class OverallModel {
//
//   RoomiePreference roomiePreference;
//   List<String> deviceToken ;
//   String whatAreYouLookingFor;
//   LifestyleFit lifestyleFit;
//   ListYourFlatModel listYourFlat;
//   TellMeAboutUrModel tellMeAboutUr;
//   String status;
//   String profilePic;
//   UserData userData;
//
//   // New fields added
//   List<Map<String, dynamic>> likedProfiles;
//   List<Map<String, dynamic>> dislikedProfiles;
//   List<Map<String, dynamic>> recentlyViewedProfiles;
//
//   OverallModel({
//     required this.roomiePreference,
//     required this.deviceToken,
//     required this.whatAreYouLookingFor,
//     required this.lifestyleFit,
//     required this.userData,
//     required this.likedProfiles,
//     required this.dislikedProfiles,
//     required this.status,
//     required this.profilePic,
//     required this.tellMeAboutUr,
//     required this.listYourFlat,
//     required this.recentlyViewedProfiles,
//     req
//   });
//
//   factory OverallModel.fromJson(Map<String, dynamic> json) {
//     return OverallModel(
//       roomiePreference: RoomiePreference.fromJson(json['roomie_preference']),
//       deviceToken: List<String>.from(json['device_token']),
//       whatAreYouLookingFor: json['whatAreYouLookingFor'],
//       lifestyleFit: LifestyleFit.fromJson(json['lifestyle_fit']),
//       listYourFlat: ListYourFlatModel.fromJson(json['list_your_flat']),
//       tellMeAboutUr: TellMeAboutUrModel.fromJson(json['tell_us_about_yourself']),
//       userData: UserData.fromJson(json['user_data']),
//
//       status: json['status'],
//       profilePic: json['profile_pic'],
//       // updatedAt: json['profile_pic'],
//
//       likedProfiles: List<Map<String, dynamic>>.from(json['likedProfiles'] ?? []),
//       dislikedProfiles: List<Map<String, dynamic>>.from(json['dislikedProfiles'] ?? []),
//       recentlyViewedProfiles:  List<Map<String, dynamic>>.from(json['recentlyViewedProfiles'] ?? []),
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'roomie_preference': roomiePreference.toJson(),
//       'device_token': deviceToken,
//       'whatAreYouLookingFor': whatAreYouLookingFor,
//       'lifestyle_fit': lifestyleFit.toJson(),
//       'list_your_flat': listYourFlat.toJson(),
//       'tell_us_about_yourself': tellMeAboutUr.toJson(),
//       'user_data': userData.toJson(),
//       'status' : status,
//       'profile_pic' : profilePic,
//
//       'likedProfiles': likedProfiles,
//       'dislikedProfiles': dislikedProfiles,
//       'recentlyViewedProfiles': recentlyViewedProfiles,
//     };
//   }
//
//   @override
//   String toString() {
//     return toJson().toString();
//   }
//
// }
//
//
// class RoomiePreference {
//   String outgoingness;
//   String drinking;
//   String spendingHabits;
//   String sleepingSchedule;
//   String smoking;
//   String maxPreferredValue;
//   List<String> lookingFor;
//   String relationshipStatus;
//   String minPreferredValue;
//   String diet;
//   String cleanliness;
//   String musicLover;
//
//   RoomiePreference({
//     required this.outgoingness,
//     required this.drinking,
//     required this.spendingHabits,
//     required this.sleepingSchedule,
//     required this.smoking,
//     required this.maxPreferredValue,
//     required this.lookingFor,
//     required this.relationshipStatus,
//     required this.minPreferredValue,
//     required this.diet,
//     required this.cleanliness,
//     required this.musicLover,
//   });
//
//   factory RoomiePreference.fromJson(Map<String, dynamic> json) {
//     return RoomiePreference(
//       outgoingness: json['outgoingness'],
//       drinking: json['drinking'],
//       spendingHabits: json['spendingHabits'],
//       sleepingSchedule: json['sleepingSchedule'],
//       smoking: json['smoking'],
//       maxPreferredValue: json['maxPreferredValue'],
//       lookingFor: List<String>.from(json['lookingFor']),
//       relationshipStatus: json['relationshipStatus'],
//       minPreferredValue: json['minPreferredValue'],
//       diet: json['diet'],
//       cleanliness: json['cleanliness'],
//       musicLover: json['musicLover'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'outgoingness': outgoingness,
//       'drinking': drinking,
//       'spendingHabits': spendingHabits,
//       'sleepingSchedule': sleepingSchedule,
//       'smoking': smoking,
//       'maxPreferredValue': maxPreferredValue,
//       'lookingFor': lookingFor,
//       'relationshipStatus': relationshipStatus,
//       'minPreferredValue': minPreferredValue,
//       'diet': diet,
//       'cleanliness': cleanliness,
//       'musicLover': musicLover,
//     };
//   }
//
//   @override
//   String toString() {
//     return toJson().toString();
//   }
// }
//
// class LifestyleFit {
//   String outgoingness;
//   String drinking;
//   String spendingHabits;
//   String sleepingSchedule;
//   String smoking;
//   String relationshipStatus;
//   String diet;
//   String cleanliness;
//   String musicLover;
//
//   LifestyleFit({
//     required this.outgoingness,
//     required this.drinking,
//     required this.spendingHabits,
//     required this.sleepingSchedule,
//     required this.smoking,
//     required this.relationshipStatus,
//     required this.diet,
//     required this.cleanliness,
//     required this.musicLover,
//   });
//
//   factory LifestyleFit.fromJson(Map<String, dynamic> json) {
//     return LifestyleFit(
//       outgoingness: json['outgoingness'],
//       drinking: json['drinking'],
//       spendingHabits: json['spendingHabits'],
//       sleepingSchedule: json['sleepingSchedule'],
//       smoking: json['smoking'],
//       relationshipStatus: json['relationshipStatus'],
//       diet: json['diet'],
//       cleanliness: json['cleanliness'],
//       musicLover: json['musicLover'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'outgoingness': outgoingness,
//       'drinking': drinking,
//       'spendingHabits': spendingHabits,
//       'sleepingSchedule': sleepingSchedule,
//       'smoking': smoking,
//       'relationshipStatus': relationshipStatus,
//       'diet': diet,
//       'cleanliness': cleanliness,
//       'musicLover': musicLover,
//     };
//   }
//
//   @override
//   String toString() {
//     return toJson().toString();
//   }
// }
//
// class UserData {
//   String address;
//   String userImage;
//   String userId;
//   int phone;
//   String name;
//   String createdAt;
//   String email;
//
//   UserData({
//     required this.address,
//     required this.userImage,
//     required this.userId,
//     required this.phone,
//     required this.name,
//     required this.createdAt,
//     required this.email,
//   });
//
//   factory UserData.fromJson(Map<String, dynamic> json) {
//     return UserData(
//       address: json['address'],
//       userImage: json['user_image'],
//       userId: json['user_id'],
//       phone: json['phone'],
//       name: json['name'],
//       createdAt: json['created_at'],
//       email: json['email'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'address': address,
//       'user_image': userImage,
//       'user_id': userId,
//       'phone': phone,
//       'name': name,
//       'created_at': createdAt,
//       'email': email,
//     };
//   }
//
//   @override
//   String toString() {
//     return toJson().toString();
//   }
// }
