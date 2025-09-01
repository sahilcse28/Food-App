import 'package:flutter/material.dart';

class AppTheme {
  static const TextTheme textTheme = TextTheme(
    headlineLarge: TextStyle( // Main title (e.g., App name, Page title)
      fontSize: 28,
      fontWeight: FontWeight.bold,
      color: Colors.green,
      letterSpacing: 0.5,
    ),
    headlineMedium: TextStyle( // Section titles (e.g., Popular Restaurants)
      fontSize: 22,
      fontWeight: FontWeight.w600,
      color: Colors.black87,
      letterSpacing: 0.3,
    ),
    titleLarge: TextStyle( // Card titles / product names
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.grey,
    ),
    bodyLarge: TextStyle( // Regular description text
      fontSize: 16,
      fontWeight: FontWeight.normal,
      color: Colors.black87,
      height: 1.4,
    ),
    bodyMedium: TextStyle( // Small description / secondary text
      fontSize: 14,
      fontWeight: FontWeight.normal,
      color: Colors.grey,
    ),
    labelLarge: TextStyle( // Button text
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: Colors.white,
      letterSpacing: 0.5,
    ),
    labelMedium: TextStyle( // Small buttons / badges
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: Colors.white,
      letterSpacing: 0.3,
    ),
  );
}
