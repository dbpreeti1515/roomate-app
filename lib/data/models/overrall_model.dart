
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:roomate/features/flat_personal_profile_screen/model/blocked_user_model.dart';
import 'package:roomate/features/profile_multi_screen/instagram_verification/model/instagram_model.dart';

class OverallModel {
  OverallModel({
    this.listYourFlat,
    required this.tellUsAboutYourself,
    // required this.deviceToken,
    required this.roomiePreference,
    required this.whatAreYouLookingFor,
    this.lifestyleFit,
    required this.userData,
    required this.status,
    // required this.updatedAt,
    this.hasFlat,
    this.fcm_token,
    this.deactivate,
    this.viewedProfiles,
    this.profilePic,
    this.likedProfiles,
    this.ignoredList,
    this.dislikedProfiles,
    this.likedByOther,
    this.blockedUsers,
    this.listOFMyFlats,
    this.instagramUser,
    // this.notificationModel, // Added NotificationModel
    // this.likedFlat,
    // this.disLikedFlat,
    // this.likedByFlat,
    // this.ignoredFlat,


  });

  ListYourFlat? listYourFlat;
  late final TellUsAboutYourself tellUsAboutYourself;
  // late final List<dynamic> deviceToken;
  late final RoomiePreference roomiePreference;
  late final String whatAreYouLookingFor;
  LifestyleFit? lifestyleFit;
  late final UserData userData;
  late final bool status;
  // late final String updatedAt;
  List<Profile>? viewedProfiles;
  List<Profile>? likedProfiles;
  List<Profile>? likedByOther;
  List<Profile>? ignoredList;
  List<Profile>? dislikedProfiles;
  List<BlockUserModel>? blockedUsers;
  InstagramUser? instagramUser;
  List<FlatModel>? listOFMyFlats;
  String? profilePic;
  List<dynamic>? fcm_token;
  bool? hasFlat;
  bool? deactivate;
  // NotificationModel? notificationModel; // Added NotificationModel

  OverallModel.fromJson(Map<String, dynamic> json) {
    listYourFlat = json['list_your_flat'] != null
        ? ListYourFlat.fromJson(json['list_your_flat'] as Map<String, dynamic>)
        : null;
    tellUsAboutYourself = TellUsAboutYourself.fromJson(json['tell_us_about_yourself']);
    // deviceToken = List.castFrom<dynamic, dynamic>(json['device_token']);
    roomiePreference = RoomiePreference.fromJson(json['roomie_preference']);
    whatAreYouLookingFor = json['whatAreYouLookingFor'];
    lifestyleFit = LifestyleFit.fromJson(json['lifestyle_fit']);

    instagramUser = json['instagram'] != null
        ? InstagramUser.fromJson(json['instagram'] as Map<String, dynamic>)
        : null;

    userData = UserData.fromJson(json['user_data']);
    status = json['status'];
    hasFlat = json['hasFlat'];
    deactivate = json['deactivate'];
    profilePic = json['profilePic'];
    // Ensuring fcm_token is properly parsed as a List<String>
    fcm_token = json['fcm_token'] != null
        ? List<dynamic>.from(json['fcm_token'] as List<dynamic>)
        : [];
    // updatedAt = json['updatedAt'];
    viewedProfiles = (json['viewedProfiles'] as List?)
        ?.map((e) => Profile.fromJson(e as Map<String, dynamic>))
        .toList();
    likedProfiles = (json['likedProfiles'] as List?)
        ?.map((e) => Profile.fromJson(e as Map<String, dynamic>))
        .toList();
    ignoredList = (json['ignoredList'] as List?)
        ?.map((e) => Profile.fromJson(e as Map<String, dynamic>))
        .toList();
    likedByOther = (json['likedByOther'] as List?)
        ?.map((e) => Profile.fromJson(e as Map<String, dynamic>))
        .toList();
    dislikedProfiles = (json['dislikedProfiles'] as List?)
        ?.map((e) => Profile.fromJson(e as Map<String, dynamic>))
        .toList();
    blockedUsers = (json['blocked_users'] as List?)
        ?.map((e) => BlockUserModel.fromJson(e as Map<String, dynamic>))
        .toList();
    listOFMyFlats = (json['listOFMyFlats'] as List?)
        ?.map((e) => FlatModel.fromJson(e as Map<String, dynamic>))
        .toList();
    // notificationModel = json['notifications'] != null
    //     ? NotificationModel.fromJson(json['notifications'] as Map<String, dynamic>)
    //     : null;
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['list_your_flat'] = listYourFlat?.toJson();
    _data['tell_us_about_yourself'] = tellUsAboutYourself.toJson();
    // _data['device_token'] = deviceToken;
    _data['roomie_preference'] = roomiePreference.toJson();
    _data['whatAreYouLookingFor'] = whatAreYouLookingFor;
    _data['lifestyle_fit'] = lifestyleFit?.toJson();
    _data['instagram'] = instagramUser?.toJson();
    _data['user_data'] = userData.toJson();
    _data['status'] = status;
    _data['hasFlat'] = hasFlat;
    _data['deactivate'] = deactivate;
    _data['profilePic'] = profilePic;
    _data['fcm_token'] = fcm_token ?? []; // Ensuring it remains a List<String>
    // _data['updatedAt'] = updatedAt;
    _data['viewedProfiles'] = viewedProfiles?.map((e) => e.toJson()).toList();
    _data['likedProfiles'] = likedProfiles?.map((e) => e.toJson()).toList();
    _data['ignoredList'] = ignoredList?.map((e) => e.toJson()).toList();
    _data['likedByOther'] = likedByOther?.map((e) => e.toJson()).toList();
    _data['dislikedProfiles'] = dislikedProfiles?.map((e) => e.toJson()).toList();
    _data['blockedUsers'] = blockedUsers?.map((e) => e.toJson()).toList();
    _data['listOFMyFlats'] = listOFMyFlats?.map((e) => e.toJson()).toList();
    // _data['notifications'] = notificationModel?.toJson();
    return _data;
  }

  // CopyWith method for OverallModel
  OverallModel copyWith({
    ListYourFlat? listYourFlat,
    TellUsAboutYourself? tellUsAboutYourself,
    List<dynamic>? deviceToken,
    RoomiePreference? roomiePreference,
    String? whatAreYouLookingFor,
    LifestyleFit? lifestyleFit,
    InstagramUser? instagramUser,
    UserData? userData,
    bool? status,
    bool? hasFlat,
    bool? deactivate,
    String? profilePic,
    List<String>? fcm_token,////
    // String? updatedAt,
    List<Profile>? viewedProfiles,
    List<Profile>? likedProfiles,
    List<Profile>? ignoredList,
    List<Profile>? likedByOther,
    List<Profile>? dislikedProfiles,
    List<BlockUserModel>? blockedUsers,
    List<FlatModel>? likedFlat,
    List<FlatModel>? dislikedFlat,
    List<FlatModel>? ignoredFlat,
    List<FlatModel>? likedByFlat,
    List<FlatModel>? listOFMyFlats,
  }) {
    return OverallModel(
      listYourFlat: listYourFlat ?? this.listYourFlat,
      tellUsAboutYourself: tellUsAboutYourself ?? this.tellUsAboutYourself,
      // deviceToken: deviceToken ?? this.deviceToken,
      roomiePreference: roomiePreference ?? this.roomiePreference,
      whatAreYouLookingFor: whatAreYouLookingFor ?? this.whatAreYouLookingFor,
      lifestyleFit: lifestyleFit ?? this.lifestyleFit,
      instagramUser: instagramUser ?? this.instagramUser,
      userData: userData ?? this.userData,
      status: status ?? this.status,
      hasFlat: hasFlat ?? this.hasFlat,
      deactivate: deactivate ?? this.deactivate,
      profilePic: profilePic ?? this.profilePic,
      fcm_token: fcm_token ?? this.fcm_token,
      // updatedAt: updatedAt ?? this.updatedAt,
      viewedProfiles: viewedProfiles ?? this.viewedProfiles,
      likedProfiles: likedProfiles ?? this.likedProfiles,
      ignoredList: ignoredList ?? this.ignoredList,
      dislikedProfiles: dislikedProfiles ?? this.dislikedProfiles,
      likedByOther: likedByOther ?? this.likedByOther,
      blockedUsers: blockedUsers ?? this.blockedUsers,
      // likedFlat: likedFlat ?? this.likedFlat,
      // disLikedFlat: disLikedFlat ?? this.disLikedFlat,
      // ignoredFlat: ignoredFlat ?? this.ignoredFlat,
      // likedByFlat: likedByFlat ?? this.likedByFlat,
      listOFMyFlats: listOFMyFlats ?? this.listOFMyFlats,
    );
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
//     this.viewedProfiles,
//     this.likedProfiles,
//     this.dislikedProfiles,
//   });
//   late final ListYourFlat listYourFlat;
//   late final TellUsAboutYourself tellUsAboutYourself;
//   late final List<dynamic> deviceToken;
//   late final RoomiePreference roomiePreference;
//   late final String whatAreYouLookingFor;
//   late final LifestyleFit lifestyleFit;
//   late final UserData userData;
//   late final bool status;
//    late final String updatedAt;
//    List<Profile>? viewedProfiles;
//   List<Profile>? likedProfiles;
//   List<Profile>? dislikedProfiles;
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
//
//     viewedProfiles: (json['viewedProfiles'] as List?)
//         ?.map((e) => Profile.fromJson(e as Map<String, dynamic>))
//         .toList();
//     likedProfiles: (json['likedProfiles'] as List?)
//         ?.map((e) => Profile.fromJson(e as Map<String, dynamic>))
//         .toList();
//     dislikedProfiles: (json['dislikedProfiles'] as List?)
//         ?.map((e) => Profile.fromJson(e as Map<String, dynamic>))
//     .toList();
//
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
//     _data['likedProfiles'] = likedProfiles;
//     _data['dislikedProfiles'] = dislikedProfiles;
//     _data['viewedProfiles'] = viewedProfiles;
//     return _data;
//   }
// }

class ListYourFlat {
  String? flatDescription;
  List<String>? selectedAmenities;
  String? flatType;
  String? rentPerPerson;
  List<String>? personalImages;
  String? personalVideo;
  String? docId;
  String? uid;

  ListYourFlat( {
    this.flatDescription,
    this.selectedAmenities,
    this.flatType,
    this.rentPerPerson,
    this.personalImages,
    this.personalVideo,
    this.docId,
    this.uid,
  });


  // Corrected fromJson method
  factory ListYourFlat.fromJson(Map<String, dynamic> json) {
    return ListYourFlat(
      flatDescription: json['flatDescription'] as String?,
      selectedAmenities: json['selectedAmenities'] != null
          ? List<String>.from(json['selectedAmenities'])
          : [],
      flatType: json['flatType'] as String?,
      rentPerPerson: json['rentPerPerson'] as String?,
      personalImages: json['personalImages'] != null
          ? List<String>.from(json['personalImages'])
          : [],
      personalVideo: json['personalVideo'] as String?,
      docId: json['docId'] as String?,
      uid: json['uid'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'flatDescription': flatDescription,
      'selectedAmenities': selectedAmenities,
      'flatType': flatType,
      'rentPerPerson': rentPerPerson,
      'personalImages': personalImages,
      'personalVideo': personalVideo,
      'docId': docId,
      'uid': uid,
    };
  }
}

class TellUsAboutYourself {
  TellUsAboutYourself({
    // required this.createdAt,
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
  // late final String createdAt;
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

    // createdAt = json['createdAt'];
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
    // _data['createdAt'] = createdAt;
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

// Profile Model
class Profile {
  String? uid;
  String? timestamp;

  Profile({this.uid, this.timestamp});

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      uid: json['uid'] as String?,
      timestamp: json['timestamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'timestamp': timestamp,
    };
  }

  // // Method to print Profile details
  void printDetails() {
    log('Profile Details:');
    log('UID: ${uid ?? "Not available"}');
    log('Timestamp: ${timestamp ?? "Not available"}');
    // log('---------------------------------------');
  }

}

class FlatModel {
  String? uid;
  String? docId;
  String? timestamp;

  FlatModel({this.uid, this.timestamp, this .docId});

  factory FlatModel.fromJson(Map<String, dynamic> json) {
    return FlatModel(
      uid: json['uid'] as String?,
      docId: json['docId'] as String?,
      timestamp: json['timestamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'timestamp': timestamp,
      'docId': docId,
    };
  }
}
class NotificationModel {
  NotificationModel({
    required this.matchNotification,
    required this.messageNotification,
    required this.appUpdateNotification,
  });

  bool matchNotification;
  bool messageNotification;
  bool appUpdateNotification;

  NotificationModel.fromJson(Map<String, dynamic> json)
      : matchNotification = json['match_notification'],
        messageNotification = json['message_notification'],
        appUpdateNotification = json['app_update_notification'];

  Map<String, dynamic> toJson() => {
    'match_notification': matchNotification,
    'message_notification': messageNotification,
    'app_update_notification': appUpdateNotification,
  };
}




///*********************************************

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





