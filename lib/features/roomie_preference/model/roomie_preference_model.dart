class RoomiePreferenceModel {
  List<String> lookingFor;
  String drinking;
  String minAgeValue;
  String maxAgeValue;
  String smoking;
  String diet;
  String cleanliness;
  String outgoingness;
  String relationshipStatus;
  String musicLover;
  String sleepingSchedule;
  String spendingHabits;

  RoomiePreferenceModel({
    required this.lookingFor,
    required this.drinking,
    required this.minAgeValue,
    required this.maxAgeValue,
    required this.smoking,
    required this.diet,
    required this.cleanliness,
    required this.outgoingness,
    required this.relationshipStatus,
    required this.musicLover,
    required this.sleepingSchedule,
    required this.spendingHabits,
  });

  factory RoomiePreferenceModel.fromJson(Map<String, dynamic> json) {
    return RoomiePreferenceModel(
      lookingFor: List<String>.from(json['lookingFor'] ?? []),
      drinking: json['drinking'] ?? '',
      minAgeValue: json['minPreferredValue'] ?? '',
      maxAgeValue: json['maxPreferredValue'] ?? '',
      smoking: json['smoking'] ?? '',
      diet: json['diet'] ?? '',
      cleanliness: json['cleanliness'] ?? '',
      outgoingness: json['outgoingness'] ?? '',
      relationshipStatus: json['relationshipStatus'] ?? '',
      musicLover: json['musicLover'] ?? '',
      sleepingSchedule: json['sleepingSchedule'] ?? '',
      spendingHabits: json['spendingHabits'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lookingFor': lookingFor,
      'drinking': drinking,
      'minPreferredValue': minAgeValue,
      'maxPreferredValue': maxAgeValue,
      'smoking': smoking,
      'diet': diet,
      'cleanliness': cleanliness,
      'outgoingness': outgoingness,
      'relationshipStatus': relationshipStatus,
      'musicLover': musicLover,
      'sleepingSchedule': sleepingSchedule,
      'spendingHabits': spendingHabits,
    };
  }
}
