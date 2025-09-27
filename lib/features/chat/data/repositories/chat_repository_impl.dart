import 'package:bloc_archi/features/chat/data/models/message_model.dart';

import '../../domain/entities/message.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_remote_data_source.dart';

/// Concrete implementation of the [ChatRepository] contract.
///
/// This class orchestrates data from the remote data source. In a more complex
/// app, it might also coordinate with a local data source (caching).
class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remoteDataSource;

  // The repository depends on the abstract data source, not the concrete implementation.
  ChatRepositoryImpl({required this.remoteDataSource});

  /// The stream from the data source is already a stream of MessageModel,
  /// which is a subtype of Message, so we can return it directly.
  @override
  Stream<Message> getMessagesStream() {
    return remoteDataSource.getMessagesStream();
  }

  /// This implementation currently doesn't create a full Message object to send.
  /// In a real app, you might create a message with a client-side UUID here.
  /// For now, we'll need to adapt this to create a MessageModel.
  @override
  Future<void> sendMessage(String text) async {
    // This is a simplified implementation. A real app would need a user ID.
    final messageToSend = MessageModel(
      id: 'temp-id', // A real app might use UUID
      text: text,
      senderId: 'user-1', // This should be the actual logged-in user's ID
      timestamp: DateTime.now(),
    );
    await remoteDataSource.sendMessage(messageToSend);
  }
}