import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../features/chat/view/bloc/chat_bloc.dart';
import '../../features/chat/view/pages/chat_page.dart';
import '../../injection_container.dart';

/// Manages the application's routing using the GoRouter package.
class AppRouter {
  /// The static router instance that the MaterialApp will use.
  static final router = GoRouter(
    // The initial location of the app.
    initialLocation: '/',
    // Defines the routes for the application.
    routes: [
      GoRoute(
        path: '/',
        // The builder for this route. It will be rendered when the path matches.
        builder: (context, state) => BlocProvider(
          // Uses the service locator (sl) to create a new instance of ChatBloc.
          // This BLoC instance will be available to ChatPage and its children.
          create: (_) => sl<ChatBloc>(),
          child: const ChatPage(),
        ),
      ),
    ],
  );
}