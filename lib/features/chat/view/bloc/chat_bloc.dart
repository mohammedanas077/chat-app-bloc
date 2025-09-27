import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/message.dart';
import '../../domain/repositories/chat_repository.dart';

part 'chat_event.dart';
part 'chat_state.dart';

/// The core business logic component for the Chat feature.
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository _chatRepository;
  StreamSubscription? _messagesSubscription;

  ChatBloc({required ChatRepository chatRepository})
      : _chatRepository = chatRepository,
        super(ChatInitial()) {
    // Register the event handlers
    on<SendMessageEvent>(_onSendMessage);
    on<_MessageReceivedEvent>(_onMessageReceived);

    // Start listening to the message stream as soon as the BLoC is created.
    _listenToMessages();
  }

  void _listenToMessages() {
    // Get the stream from the repository.
    _messagesSubscription = _chatRepository.getMessagesStream().listen(
      (message) {
        // When a new message arrives, add an internal event to process it.
        add(_MessageReceivedEvent(message));
      },
      onError: (error) {
        // Handle any errors from the stream by emitting a ChatError state.
        emit(ChatError("Failed to connect to the chat: $error"));
      },
    );
  }

  void _onSendMessage(SendMessageEvent event, Emitter<ChatState> emit) async {
    // When the user sends a message, call the repository's method.
    // We don't need to emit a new state here because the confirmation
    // will come back through the WebSocket stream, which triggers a
    // _MessageReceivedEvent.
    try {
      await _chatRepository.sendMessage(event.messageText);
    } catch (e) {
      // If sending fails, emit an error state.
      emit(ChatError("Failed to send message: ${e.toString()}"));
    }
  }

  void _onMessageReceived(_MessageReceivedEvent event, Emitter<ChatState> emit) {
    // When a new message is received, update the state.
    final currentState = state;
    if (currentState is ChatLoaded) {
      // If we already have a list of messages, add the new one.
      final updatedMessages = List<Message>.from(currentState.messages)..add(event.message);
      emit(ChatLoaded(updatedMessages));
    } else {
      // If this is the first message, create the list.
      emit(ChatLoaded([event.message]));
    }
  }

  /// It's crucial to cancel the stream subscription when the BLoC is closed
  /// to prevent memory leaks.
  @override
  Future<void> close() {
    _messagesSubscription?.cancel();
    return super.close();
  }
}