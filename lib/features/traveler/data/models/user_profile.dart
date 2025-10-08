class UserProfile {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  final String fullLocation;
  final String avatar;
  final String bio;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.fullLocation,
    this.avatar = '',
    this.bio = '',
  });

  UserProfile copyWith({
    String? id,
    String? name,
    String? email,
    String? phoneNumber,
    String? fullLocation,
    String? avatar,
    String? bio,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      fullLocation: fullLocation ?? this.fullLocation,
      avatar: avatar ?? this.avatar,
      bio: bio ?? this.bio,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'phoneNumber': phoneNumber,
        'fullLocation': fullLocation,
        'avatar': avatar,
    'bio': bio,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        id: json['id'] as String? ?? '',
        name: json['name'] as String? ?? '',
        email: json['email'] as String? ?? '',
        phoneNumber: json['phoneNumber'] as String? ?? '',
        fullLocation: json['fullLocation'] as String? ?? '',
    avatar: json['avatar'] as String? ?? '',
    bio: json['bio'] as String? ?? '',
      );
}
