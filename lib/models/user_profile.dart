class UserProfile {
  final String uid;
  final String? email;
  final String? name;
  final bool isAdmin;

  UserProfile({
    required this.uid,
    this.email,
    this.name,
    this.isAdmin = false,
  });

  Map<String, dynamic> toJson() => {
        'uid': uid,
        'email': email,
        'name': name,
        'isAdmin': isAdmin,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        uid: json['uid'] as String,
        email: json['email'] as String?,
        name: json['name'] as String?,
        isAdmin: json['isAdmin'] as bool? ?? false,
      );
}
