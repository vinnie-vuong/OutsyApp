class Trip {
  final String id;
  final String hostId;
  final String title;
  final String description;
  final String activity;
  final DateTime dateTime;
  final String location;
  final int maxGroupSize;
  final int currentParticipants;
  final List<String> participantIds;
  final List<String> pendingRequestIds;
  final String pace;
  final List<String> vibeTags;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const Trip({
    required this.id,
    required this.hostId,
    required this.title,
    required this.description,
    required this.activity,
    required this.dateTime,
    required this.location,
    required this.maxGroupSize,
    this.currentParticipants = 0,
    this.participantIds = const [],
    this.pendingRequestIds = const [],
    required this.pace,
    this.vibeTags = const [],
    this.isActive = true,
    required this.createdAt,
    this.updatedAt,
  });

  Trip copyWith({
    String? id,
    String? hostId,
    String? title,
    String? description,
    String? activity,
    DateTime? dateTime,
    String? location,
    int? maxGroupSize,
    int? currentParticipants,
    List<String>? participantIds,
    List<String>? pendingRequestIds,
    String? pace,
    List<String>? vibeTags,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Trip(
      id: id ?? this.id,
      hostId: hostId ?? this.hostId,
      title: title ?? this.title,
      description: description ?? this.description,
      activity: activity ?? this.activity,
      dateTime: dateTime ?? this.dateTime,
      location: location ?? this.location,
      maxGroupSize: maxGroupSize ?? this.maxGroupSize,
      currentParticipants: currentParticipants ?? this.currentParticipants,
      participantIds: participantIds ?? this.participantIds,
      pendingRequestIds: pendingRequestIds ?? this.pendingRequestIds,
      pace: pace ?? this.pace,
      vibeTags: vibeTags ?? this.vibeTags,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  bool get isFull => currentParticipants >= maxGroupSize;
  bool get hasAvailableSpots => currentParticipants < maxGroupSize;
  int get availableSpots => maxGroupSize - currentParticipants;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Trip && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Trip(id: $id, title: $title, activity: $activity, dateTime: $dateTime)';
  }
}