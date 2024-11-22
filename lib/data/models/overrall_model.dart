import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:roomate/commonModals/user_model/userModel.dart';
import 'package:roomate/features/lifestyle_fit/model/lifestyle_fit_model.dart';
import 'package:roomate/features/roomie_preference/model/roomie_preference_model.dart';

class OverrallModel {
  String whatAreYouLookingFor;//
  List<DeviceToken> deviceTokens; //
  List<LifestyleFitModel> lifestyleFit; //
  List<RoomiePreferenceModel> roomiePreferences; //
  bool status;
  List<UserData> user_data;

  OverrallModel({
    required this.whatAreYouLookingFor,
    required this.deviceTokens,
    required this.lifestyleFit,
    required this.roomiePreferences,
    required this.status,
    required this.user_data,
  });

  factory OverrallModel.fromJson(Map<String, dynamic> json) {
    return OverrallModel(
      whatAreYouLookingFor: json['whatAreYouLookingFor'] ?? '',
      deviceTokens: (json['device_token'] as List<dynamic>?)
          ?.map((token) => DeviceToken(token: token))
          .toList() ??
          [],
      lifestyleFit: (json['lifestyle_fit'] as List<dynamic>?)
          ?.map((fit) => LifestyleFitModel.fromJson(fit as Map<String, dynamic>))
          .toList() ??
          [],
      roomiePreferences: (json['roomie_preference'] as List<dynamic>?)
          ?.map((pref) =>
          RoomiePreferenceModel.fromJson(pref as Map<String, dynamic>))
          .toList() ??
          [],
      status: json['"status'] ?? false,
      user_data: (json['user_data'] as List<dynamic>?)
          ?.map((token) => UserData.fromJson(token as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'whatAreYouLookingFor': whatAreYouLookingFor,
      'device_token': deviceTokens.map((token) => token.token).toList(),
      'lifestyle_fit': lifestyleFit.map((fit) => fit.toJson()).toList(),
      'roomie_preference': roomiePreferences.map((pref) => pref.toJson()).toList(),
      'status' : status,
      'user_data' : user_data.map((data) => data.toJson()).toList(),

    };
  }
}

class DeviceToken {
  String token;

  DeviceToken({required this.token});

  factory DeviceToken.fromJson(String token) {
    return DeviceToken(token: token);
  }
}


