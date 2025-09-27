import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A utility class for managing the application's theme.
///
/// This class centralizes the definition of colors, text styles, and
/// component themes to ensure a consistent look and feel across the app.
class AppTheme {
  // Private constructor to prevent instantiation.
  AppTheme._();

  // Defines the core colors for the light theme.
  static const Color _primaryColor = Color(0xFF0052D4); // A strong, modern blue
  static const Color _secondaryColor = Color(0xFF65CDE5); // A lighter, accent cyan
  static const Color _backgroundColor = Color(0xFFF8F9FA); // Off-white for less glare
  static const Color _surfaceColor = Colors.white;
  static const Color _darkTextColor = Color(0xFF343A40); // A dark grey, not pure black
  static const Color _lightTextColor = Color(0xFF6C757D); // A lighter grey for subtitles

  /// Provides the ThemeData for the light mode of the application.
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    
    // 1. Color Scheme
    // Defines the set of colors that make up the theme.
    colorScheme: const ColorScheme.light(
      primary: _primaryColor,
      onPrimary: Colors.white,
      secondary: _secondaryColor,
      onSecondary: Colors.black,
      background: _backgroundColor,
      onBackground: _darkTextColor,
      surface: _surfaceColor,
      onSurface: _darkTextColor,
      error: Colors.redAccent,
      onError: Colors.white,
    ),

    // 2. Text Theme
    // Defines the typography for the entire app, using the 'Inter' font.
    textTheme: GoogleFonts.interTextTheme(
      const TextTheme(
        // For major titles, like AppBar titles
        displayLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _darkTextColor),
        // For list item titles
        titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: _darkTextColor),
        // For body text and messages
        bodyLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: _darkTextColor),
        // For subtitles and hints
        bodyMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: _lightTextColor),
      ),
    ),
    
    // 3. Component Themes
    // Provides default styling for common widgets.

    // AppBar Theme
    appBarTheme: const AppBarTheme(
      backgroundColor: _surfaceColor,
      elevation: 1, // Subtle shadow
      centerTitle: true,
      iconTheme: IconThemeData(color: _primaryColor),
      titleTextStyle: TextStyle(
        fontFamily: 'Inter',
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: _darkTextColor,
      ),
    ),

    // ElevatedButton Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        textStyle: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),

    // TextField (Input Decoration) Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: const TextStyle(color: _lightTextColor, fontSize: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFDEE2E6)), // Light grey border
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFDEE2E6)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _primaryColor, width: 2.0),
      ),
    ),

    // Icon Theme
    iconTheme: const IconThemeData(
      color: _primaryColor,
    ),
  );
}