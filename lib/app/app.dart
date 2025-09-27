import 'package:flutter/material.dart';
import 'routes/app_router.dart';
import 'theme/app_theme.dart';

/// The root widget of the application.
///
/// This widget is responsible for setting up the [MaterialApp] and
/// providing the app's routing and theme configuration.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Real-time Chat',
      // Disables the "debug" banner in the top-right corner.
      debugShowCheckedModeBanner: false,
      // Provide the application's theme data.
      theme: AppTheme.lightTheme,
      // Provide the router configuration from our GoRouter setup.
      routerConfig: AppRouter.router,
    );
  }
}