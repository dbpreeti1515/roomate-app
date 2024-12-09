class BlockUserModel {
  final String uid;
  final String message;
  final String timeStamp;

  BlockUserModel({
    required this.uid,
    required this.message,
    required this.timeStamp,
  });

  // Factory constructor to create a BlockUserModel from a map (e.g., from Firestore data)
  factory BlockUserModel.fromJson(Map<String, dynamic> json) {
    return BlockUserModel(
      uid: json['uid'] as String,
      message: json['message'] as String,
      timeStamp: json['timeStamp'] as String,
    );
  }

  // Method to convert the BlockUserModel to a map (e.g., for Firestore saving)
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'message': message,
      'timeStamp': timeStamp,
    };
  }
}
