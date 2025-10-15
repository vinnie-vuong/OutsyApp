enum MessageType {
  text,
  image,
  system,
}

class Message {
  final String id;
  final String senderId;
  final String? receiverId; // null for group messages
  final String? tripId; // for trip group chats
  final String content;
  final MessageType type;
  final DateTime timestamp;
  final bool isRead;
  final bool isDelivered;

  const Message({
    required this.id,
    required this.senderId,
    this.receiverId,
    this.tripId,
    required this.content,
    this.type = MessageType.text,
    required this.timestamp,
    this.isRead = false,
    this.isDelivered = false,
  });

  Message copyWith({
    String? id,
    String? senderId,
    String? receiverId,
    String? tripId,
    String? content,
    MessageType? type,
    DateTime? timestamp,
    bool? isRead,
    bool? isDelivered,
  }) {
    return Message(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      tripId: tripId ?? this.tripId,
      content: content ?? this.content,
      type: type ?? this.type,
      timestamp: timestamp ?? this.timestamp,
      isRead: isRead ?? this.isRead,
      isDelivered: isDelivered ?? this.isDelivered,
    );
  }

  bool get isGroupMessage => tripId != null;
  bool get isDirectMessage => receiverId != null && tripId == null;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Message && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Message(id: $id, senderId: $senderId, content: $content, timestamp: $timestamp)';
  }
}