class UserProfile {
  int? id;
  String name;
  String email;
  String aboutMe;

  UserProfile({
    this.id,
    required this.name,
    required this.email,
    required this.aboutMe,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'about_me': aboutMe,
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      aboutMe: map['about_me'] ?? '',
    );
  }
}
