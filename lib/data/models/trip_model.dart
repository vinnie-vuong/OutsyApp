import '../../domain/entities/trip.dart';

class TripModel extends Trip {
  const TripModel({
    required super.id,
    required super.hostId,
    required super.title,
    required super.description,
    required super.activity,
    required super.dateTime,
    required super.location,
    required super.maxGroupSize,
    super.currentParticipants,
    super.participantIds,
    super.pendingRequestIds,
    required super.pace,
    super.vibeTags,
    super.isActive,
    required super.createdAt,
    super.updatedAt,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) {
    return TripModel(
      id: json['id'] as String,
      hostId: json['hostId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      activity: json['activity'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
      location: json['location'] as String,
      maxGroupSize: json['maxGroupSize'] as int,
      currentParticipants: json['currentParticipants'] as int? ?? 0,
      participantIds: List<String>.from(json['participantIds'] as List? ?? []),
      pendingRequestIds: List<String>.from(json['pendingRequestIds'] as List? ?? []),
      pace: json['pace'] as String,
      vibeTags: List<String>.from(json['vibeTags'] as List? ?? []),
      isActive: json['isActive'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null 
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'hostId': hostId,
      'title': title,
      'description': description,
      'activity': activity,
      'dateTime': dateTime.toIso8601String(),
      'location': location,
      'maxGroupSize': maxGroupSize,
      'currentParticipants': currentParticipants,
      'participantIds': participantIds,
      'pendingRequestIds': pendingRequestIds,
      'pace': pace,
      'vibeTags': vibeTags,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory TripModel.fromEntity(Trip trip) {
    return TripModel(
      id: trip.id,
      hostId: trip.hostId,
      title: trip.title,
      description: trip.description,
      activity: trip.activity,
      dateTime: trip.dateTime,
      location: trip.location,
      maxGroupSize: trip.maxGroupSize,
      currentParticipants: trip.currentParticipants,
      participantIds: trip.participantIds,
      pendingRequestIds: trip.pendingRequestIds,
      pace: trip.pace,
      vibeTags: trip.vibeTags,
      isActive: trip.isActive,
      createdAt: trip.createdAt,
      updatedAt: trip.updatedAt,
    );
  }

  Trip toEntity() {
    return Trip(
      id: id,
      hostId: hostId,
      title: title,
      description: description,
      activity: activity,
      dateTime: dateTime,
      location: location,
      maxGroupSize: maxGroupSize,
      currentParticipants: currentParticipants,
      participantIds: participantIds,
      pendingRequestIds: pendingRequestIds,
      pace: pace,
      vibeTags: vibeTags,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}