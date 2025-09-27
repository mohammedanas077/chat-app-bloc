import '../entities/message.dart';

/// Abstract contract for the chat feature.
///
/// This repository defines the interface for chat-related data operations.
/// The presentation layer (BLoC) will depend on this contract, while the
/// data layer will provide its concrete implementation. This decouples the
/// business logic from the data source implementation.
abstract class ChatRepository {
  /// Sends a message.
  ///
  /// Returns a Future that completes when the operation is done.
  /// Can throw an exception if sending fails.
  Future<void> sendMessage(String text);

  /// Returns a stream of incoming messages.
  ///
  /// The stream will emit a new list of [Message] entities whenever a new
  /// message is received. The UI can listen to this stream to display
  /// real-time updates.
  Stream<Message> getMessagesStream();
}