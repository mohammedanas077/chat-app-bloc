part of 'chat_bloc.dart';

/// Base abstract class for all events related to the Chat feature.
@immutable
abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object> get props => [];
}

/// Event triggered when the user wants to send a new message.
class SendMessageEvent extends ChatEvent {
  final String messageText;

  const SendMessageEvent(this.messageText);

  @override
  List<Object> get props => [messageText];
}

/// Internal event triggered when a new message is received from the repository stream.
class _MessageReceivedEvent extends ChatEvent {
  final Message message;

  const _MessageReceivedEvent(this.message);

  @override
  List<Object> get props => [message];
}