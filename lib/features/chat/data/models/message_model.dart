import '../../domain/entities/message.dart';

/// Represents the data transfer object (DTO) for a chat message.
///
/// This model extends the [Message] entity to inherit its properties but also
/// includes the logic for JSON serialization and deserialization. This keeps
//  the core domain entity clean of any data-layer specific code.
class MessageModel extends Message {
  const MessageModel({
    required super.id,
    required super.text,
    required super.senderId,
    required super.timestamp,
  });

  /// Factory constructor to create a [MessageModel] from a JSON map.
  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'],
      text: json['text'],
      senderId: json['senderId'],
      // Timestamps from servers often come as ISO 8601 strings.
      timestamp: DateTime.parse(json['timestamp']),
    );
  }

  /// Converts a [MessageModel] instance to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'senderId': senderId,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}