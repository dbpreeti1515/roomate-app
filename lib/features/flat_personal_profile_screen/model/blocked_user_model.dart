class BlockUserModel {
  final String blockedUserUid;
  final String message;
  final String timeStamp;

  BlockUserModel({
    required this.blockedUserUid,
    required this.message,
    required this.timeStamp,
  });

  //empty constructor
  BlockUserModel.empty() : this(blockedUserUid: '', message: '', timeStamp: '');

  // Factory constructor to create a BlockUserModel from a map (e.g., from Firestore data)
  factory BlockUserModel.fromJson(Map<String, dynamic> json) {
    return BlockUserModel(
      blockedUserUid: json['blockedUserUid'] as String,
      message: json['message'] as String,
      timeStamp: json['timeStamp'] as String,
    );
  }

  // Method to convert the BlockUserModel to a map (e.g., for Firestore saving)
  Map<String, dynamic> toJson() {
    return {
      'blockedUserUid': blockedUserUid,
      'message': message,
      'timeStamp': timeStamp,
    };
  }



}
