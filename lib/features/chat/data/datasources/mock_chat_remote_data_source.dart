import 'dart:async';
import 'package:uuid/uuid.dart';
import '../models/message_model.dart';
import 'chat_remote_data_source.dart';

/// A mock implementation of [ChatRemoteDataSource] for testing purposes.
///
/// This class simulates a WebSocket connection using a StreamController,
/// allowing for testing of the app's data flow without a real backend.
class MockChatRemoteDataSource implements ChatRemoteDataSource {
  // A controller to manually add data to the stream, mimicking a WebSocket.
  final _streamController = StreamController<MessageModel>.broadcast();
  final _uuid = Uuid();

  /// When getMessagesStream is called, we return the stream from our controller.
  @override
  Stream<MessageModel> getMessagesStream() {
    return _streamController.stream;
  }

  /// Simulates sending a message.
  ///
  /// It creates a message with a new ID and timestamp, then adds it
  /// to the stream after a short delay to mimic network latency.
  @override
  Future<void> sendMessage(MessageModel message) async {
    // Wait for a moment to simulate the message being sent and echoed back.
    await Future.delayed(const Duration(milliseconds: 300));

    final echoMessage = MessageModel(
      id: _uuid.v4(), // Assign a new "server" ID
      text: message.text,
      senderId: message.senderId,
      timestamp: DateTime.now(),
    );

    // Add the "echoed" message to the stream for the app to receive.
    _streamController.add(echoMessage);
  }

  /// Closes the stream controller when the app is done with it.
  @override
  void dispose() {
    _streamController.close();
  }
}