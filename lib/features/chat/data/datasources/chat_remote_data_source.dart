import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../models/message_model.dart';

/// Abstract contract for the remote data source.
/// Defines the methods for interacting with the chat WebSocket API.
abstract class ChatRemoteDataSource {
  Stream<MessageModel> getMessagesStream();
  Future<void> sendMessage(MessageModel message);
  void dispose();
}


/// Implementation of [ChatRemoteDataSource] using the web_socket_channel package.
class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  late final WebSocketChannel _channel;

  /// Establishes a WebSocket connection to the server.
  ///
  /// In a real app, the URI would come from a configuration file.
  ChatRemoteDataSourceImpl() {
    // Replace with your actual WebSocket server URI
    final uri = Uri.parse('wss://echo.websocket.events');
    _channel = WebSocketChannel.connect(uri);
  }

  /// Listens to the WebSocket stream, decodes JSON messages,
  /// and yields them as [MessageModel] objects.
  @override
  Stream<MessageModel> getMessagesStream() {
    return _channel.stream.map((message) {
      // Decode the JSON string into a Map
      final messageMap = jsonDecode(message) as Map<String, dynamic>;
      // Convert the Map into a MessageModel
      return MessageModel.fromJson(messageMap);
    }).handleError((error) {
      // Handle potential connection errors or invalid message formats
      print('An error occurred in the WebSocket stream: $error');
      // In a real app, you might want to try reconnecting here.
    });
  }

  /// Encodes a [MessageModel] to JSON and sends it to the WebSocket server.
  @override
  Future<void> sendMessage(MessageModel message) async {
    final messageJson = jsonEncode(message.toJson());
    _channel.sink.add(messageJson);
  }

  /// Closes the WebSocket connection.
  @override
  void dispose() {
    _channel.sink.close();
  }
}