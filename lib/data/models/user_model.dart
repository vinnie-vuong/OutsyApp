import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    super.bio,
    super.city,
    super.profilePhotoUrl,
    required super.activities,
    required super.pace,
    required super.vibeTags,
    super.isHost,
    super.isVettedHost,
    required super.createdAt,
    super.lastActive,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      bio: json['bio'] as String?,
      city: json['city'] as String?,
      profilePhotoUrl: json['profilePhotoUrl'] as String?,
      activities: List<String>.from(json['activities'] as List),
      pace: json['pace'] as String,
      vibeTags: List<String>.from(json['vibeTags'] as List),
      isHost: json['isHost'] as bool? ?? false,
      isVettedHost: json['isVettedHost'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastActive: json['lastActive'] != null 
          ? DateTime.parse(json['lastActive'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'bio': bio,
      'city': city,
      'profilePhotoUrl': profilePhotoUrl,
      'activities': activities,
      'pace': pace,
      'vibeTags': vibeTags,
      'isHost': isHost,
      'isVettedHost': isVettedHost,
      'createdAt': createdAt.toIso8601String(),
      'lastActive': lastActive?.toIso8601String(),
    };
  }

  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      name: user.name,
      email: user.email,
      bio: user.bio,
      city: user.city,
      profilePhotoUrl: user.profilePhotoUrl,
      activities: user.activities,
      pace: user.pace,
      vibeTags: user.vibeTags,
      isHost: user.isHost,
      isVettedHost: user.isVettedHost,
      createdAt: user.createdAt,
      lastActive: user.lastActive,
    );
  }

  User toEntity() {
    return User(
      id: id,
      name: name,
      email: email,
      bio: bio,
      city: city,
      profilePhotoUrl: profilePhotoUrl,
      activities: activities,
      pace: pace,
      vibeTags: vibeTags,
      isHost: isHost,
      isVettedHost: isVettedHost,
      createdAt: createdAt,
      lastActive: lastActive,
    );
  }
}