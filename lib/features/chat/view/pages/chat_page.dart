import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/chat_bloc.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController textController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Real-time Chat'),
      ),
      body: Column(
        children: [
          Expanded(
            // BlocBuilder handles rebuilding the UI in response to new states.
            child: BlocBuilder<ChatBloc, ChatState>(
              builder: (context, state) {
                // Check the state and return the appropriate widget.
                if (state is ChatInitial) {
                  return const Center(child: Text('Connecting to chat...'));
                }
                if (state is ChatLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is ChatLoaded) {
                  // If messages are loaded, display them in a ListView.
                  return ListView.builder(
                    reverse: true, // To show latest messages at the bottom
                    itemCount: state.messages.length,
                    itemBuilder: (context, index) {
                      final message = state.messages[state.messages.length - 1 - index];
                      return ListTile(
                        title: Text(message.text),
                        subtitle: Text('From: ${message.senderId}'),
                      );
                    },
                  );
                }
                if (state is ChatError) {
                  return Center(child: Text('Error: ${state.errorMessage}'));
                }
                // Default case
                return const Center(child: Text('Welcome to the Chat!'));
              },
            ),
          ),
          // Input field for sending messages
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: textController,
                    decoration: const InputDecoration(
                      hintText: 'Enter a message...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    if (textController.text.isNotEmpty) {
                      // Use context.read to access the BLoC and add an event.
                      context.read<ChatBloc>().add(SendMessageEvent(textController.text));
                      textController.clear();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}