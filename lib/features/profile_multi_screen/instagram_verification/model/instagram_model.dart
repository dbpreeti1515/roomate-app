class InstagramUser {
  String username;
  String status;

  InstagramUser({required this.username, required this.status});

  Map<String, dynamic> toJson() {
    return {
      'user_name': username,
      'status': status,
    };
  }

  factory InstagramUser.fromJson(Map<String, dynamic> map) {
    return InstagramUser(
      username: map['user_name'] ?? '',
      status: map['status'] ?? 'Pending',
    );
  }
}
