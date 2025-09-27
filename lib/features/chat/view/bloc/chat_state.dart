part of 'chat_bloc.dart';

/// Base abstract class for all states related to the Chat feature.
@immutable
abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object> get props => [];
}

/// The initial state of the chat screen, before anything has loaded.
class ChatInitial extends ChatState {}

/// The state indicating that messages are being loaded or the connection is being established.
class ChatLoading extends ChatState {}

/// The success state, containing the list of all messages to be displayed.
class ChatLoaded extends ChatState {
  final List<Message> messages;

  const ChatLoaded(this.messages);

  @override
  List<Object> get props => [messages];
}

/// The error state, containing a message to be displayed to the user.
class ChatError extends ChatState {
  final String errorMessage;

  const ChatError(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];
}