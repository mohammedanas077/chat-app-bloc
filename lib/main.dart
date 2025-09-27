import 'package:flutter/material.dart';
import 'app/app.dart';
import 'injection_container.dart' as di; // Import with a prefix

Future<void> main() async {
  // Ensure that Flutter's binding is initialized before calling native code.
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize the dependency injection container
  di.init();
  
  runApp(const App());
}