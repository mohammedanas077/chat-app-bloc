import 'package:equatable/equatable.dart';

/// Represents a single chat message entity.
///
/// This is a core business object, clean of any serialization logic
/// or database-specific annotations. It represents what a 'Message' is
/// within the application's domain.
class Message extends Equatable {
  final String id;
  final String text;
  final String senderId;
  final DateTime timestamp;

  const Message({
    required this.id,
    required this.text,
    required this.senderId,
    required this.timestamp,
  });

  /// The list of properties that will be used to determine whether two instances are equal.
  @override
  List<Object?> get props => [id, text, senderId, timestamp];
}