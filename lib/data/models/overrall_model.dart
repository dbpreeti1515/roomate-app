import 'package:roomate/features/list_your_flat_screen/model/list_your_flat_model.dart';
import 'package:roomate/features/tell_us_about_yourself/view/model/tell_me_about_ur_model.dart';

class OverallModel {

  RoomiePreference roomiePreference;
  List<String> deviceToken ;
  String whatAreYouLookingFor;
  LifestyleFit lifestyleFit;
  ListYourFlatModel listYourFlat;
  TellMeAboutUrModel tellMeAboutUr;
  String status;
  String profilePic;
  UserData userData;

  // New fields added
  List<Map<String, dynamic>> likedProfiles;
  List<Map<String, dynamic>> dislikedProfiles;
  List<Map<String, dynamic>> recentlyViewedProfiles;

  OverallModel({
    required this.roomiePreference,
    required this.deviceToken,
    required this.whatAreYouLookingFor,
    required this.lifestyleFit,
    required this.userData,
    required this.likedProfiles,
    required this.dislikedProfiles,
    required this.status,
    required this.profilePic,
    required this.tellMeAboutUr,
    required this.listYourFlat,
    required this.recentlyViewedProfiles,
    req
  });

  factory OverallModel.fromJson(Map<String, dynamic> json) {
    return OverallModel(
      roomiePreference: RoomiePreference.fromJson(json['roomie_preference']),
      deviceToken: List<String>.from(json['device_token']),
      whatAreYouLookingFor: json['whatAreYouLookingFor'],
      lifestyleFit: LifestyleFit.fromJson(json['lifestyle_fit']),
      listYourFlat: ListYourFlatModel.fromJson(json['list_your_flat']),
      tellMeAboutUr: TellMeAboutUrModel.fromJson(json['tell_us_about_yourself']),
      userData: UserData.fromJson(json['user_data']),

      status: json['status'],
      profilePic: json['profile_pic'],
      // updatedAt: json['profile_pic'],

      likedProfiles: List<Map<String, dynamic>>.from(json['likedProfiles'] ?? []),
      dislikedProfiles: List<Map<String, dynamic>>.from(json['dislikedProfiles'] ?? []),
      recentlyViewedProfiles:  List<Map<String, dynamic>>.from(json['recentlyViewedProfiles'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'roomie_preference': roomiePreference.toJson(),
      'device_token': deviceToken,
      'whatAreYouLookingFor': whatAreYouLookingFor,
      'lifestyle_fit': lifestyleFit.toJson(),
      'list_your_flat': listYourFlat.toJson(),
      'tell_us_about_yourself': tellMeAboutUr.toJson(),
      'user_data': userData.toJson(),
      'status' : status,
      'profile_pic' : profilePic,

      'likedProfiles': likedProfiles,
      'dislikedProfiles': dislikedProfiles,
      'recentlyViewedProfiles': recentlyViewedProfiles,
    };
  }

  @override
  String toString() {
    return toJson().toString();
  }

}


class RoomiePreference {
  String outgoingness;
  String drinking;
  String spendingHabits;
  String sleepingSchedule;
  String smoking;
  String maxPreferredValue;
  List<String> lookingFor;
  String relationshipStatus;
  String minPreferredValue;
  String diet;
  String cleanliness;
  String musicLover;

  RoomiePreference({
    required this.outgoingness,
    required this.drinking,
    required this.spendingHabits,
    required this.sleepingSchedule,
    required this.smoking,
    required this.maxPreferredValue,
    required this.lookingFor,
    required this.relationshipStatus,
    required this.minPreferredValue,
    required this.diet,
    required this.cleanliness,
    required this.musicLover,
  });

  factory RoomiePreference.fromJson(Map<String, dynamic> json) {
    return RoomiePreference(
      outgoingness: json['outgoingness'],
      drinking: json['drinking'],
      spendingHabits: json['spendingHabits'],
      sleepingSchedule: json['sleepingSchedule'],
      smoking: json['smoking'],
      maxPreferredValue: json['maxPreferredValue'],
      lookingFor: List<String>.from(json['lookingFor']),
      relationshipStatus: json['relationshipStatus'],
      minPreferredValue: json['minPreferredValue'],
      diet: json['diet'],
      cleanliness: json['cleanliness'],
      musicLover: json['musicLover'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'outgoingness': outgoingness,
      'drinking': drinking,
      'spendingHabits': spendingHabits,
      'sleepingSchedule': sleepingSchedule,
      'smoking': smoking,
      'maxPreferredValue': maxPreferredValue,
      'lookingFor': lookingFor,
      'relationshipStatus': relationshipStatus,
      'minPreferredValue': minPreferredValue,
      'diet': diet,
      'cleanliness': cleanliness,
      'musicLover': musicLover,
    };
  }

  @override
  String toString() {
    return toJson().toString();
  }
}

class LifestyleFit {
  String outgoingness;
  String drinking;
  String spendingHabits;
  String sleepingSchedule;
  String smoking;
  String relationshipStatus;
  String diet;
  String cleanliness;
  String musicLover;

  LifestyleFit({
    required this.outgoingness,
    required this.drinking,
    required this.spendingHabits,
    required this.sleepingSchedule,
    required this.smoking,
    required this.relationshipStatus,
    required this.diet,
    required this.cleanliness,
    required this.musicLover,
  });

  factory LifestyleFit.fromJson(Map<String, dynamic> json) {
    return LifestyleFit(
      outgoingness: json['outgoingness'],
      drinking: json['drinking'],
      spendingHabits: json['spendingHabits'],
      sleepingSchedule: json['sleepingSchedule'],
      smoking: json['smoking'],
      relationshipStatus: json['relationshipStatus'],
      diet: json['diet'],
      cleanliness: json['cleanliness'],
      musicLover: json['musicLover'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'outgoingness': outgoingness,
      'drinking': drinking,
      'spendingHabits': spendingHabits,
      'sleepingSchedule': sleepingSchedule,
      'smoking': smoking,
      'relationshipStatus': relationshipStatus,
      'diet': diet,
      'cleanliness': cleanliness,
      'musicLover': musicLover,
    };
  }

  @override
  String toString() {
    return toJson().toString();
  }
}

class UserData {
  String address;
  String userImage;
  String userId;
  int phone;
  String name;
  String createdAt;
  String email;

  UserData({
    required this.address,
    required this.userImage,
    required this.userId,
    required this.phone,
    required this.name,
    required this.createdAt,
    required this.email,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      address: json['address'],
      userImage: json['user_image'],
      userId: json['user_id'],
      phone: json['phone'],
      name: json['name'],
      createdAt: json['created_at'],
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'user_image': userImage,
      'user_id': userId,
      'phone': phone,
      'name': name,
      'created_at': createdAt,
      'email': email,
    };
  }

  @override
  String toString() {
    return toJson().toString();
  }
}
