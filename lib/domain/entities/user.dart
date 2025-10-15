class User {
  final String id;
  final String name;
  final String email;
  final String? bio;
  final String? city;
  final String? profilePhotoUrl;
  final List<String> activities;
  final String pace;
  final List<String> vibeTags;
  final bool isHost;
  final bool isVettedHost;
  final DateTime createdAt;
  final DateTime? lastActive;

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.bio,
    this.city,
    this.profilePhotoUrl,
    required this.activities,
    required this.pace,
    required this.vibeTags,
    this.isHost = false,
    this.isVettedHost = false,
    required this.createdAt,
    this.lastActive,
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? bio,
    String? city,
    String? profilePhotoUrl,
    List<String>? activities,
    String? pace,
    List<String>? vibeTags,
    bool? isHost,
    bool? isVettedHost,
    DateTime? createdAt,
    DateTime? lastActive,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      bio: bio ?? this.bio,
      city: city ?? this.city,
      profilePhotoUrl: profilePhotoUrl ?? this.profilePhotoUrl,
      activities: activities ?? this.activities,
      pace: pace ?? this.pace,
      vibeTags: vibeTags ?? this.vibeTags,
      isHost: isHost ?? this.isHost,
      isVettedHost: isVettedHost ?? this.isVettedHost,
      createdAt: createdAt ?? this.createdAt,
      lastActive: lastActive ?? this.lastActive,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email)';
  }
}