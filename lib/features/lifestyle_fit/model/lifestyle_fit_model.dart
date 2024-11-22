class LifestyleFitModel {
  String drinking;
  String smoking;
  String diet;
  String cleanliness;
  String outgoingness;
  String relationshipStatus;
  String musicLover;
  String sleepingSchedule;
  String spendingHabits;

  LifestyleFitModel({
    required this.drinking,
    required this.smoking,
    required this.diet,
    required this.cleanliness,
    required this.outgoingness,
    required this.relationshipStatus,
    required this.musicLover,
    required this.sleepingSchedule,
    required this.spendingHabits,
  });

  factory LifestyleFitModel.fromJson(Map<String, dynamic> json) {
    return LifestyleFitModel(
      drinking: json['drinking'] ?? '',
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
      'drinking': drinking,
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
