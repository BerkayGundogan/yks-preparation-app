import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
    elevation: 0.5,
  ),
  iconTheme: const IconThemeData(color: Colors.black87),
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: Colors.black87),
    titleLarge: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
  ),
  cardColor: Colors.white,
  dividerColor: Colors.grey,
  useMaterial3: true,
  colorScheme: const ColorScheme.light(
    primary: Colors.black,
    secondary: Colors.black87,
  ),
);

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF121212),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF121212),
    foregroundColor: Colors.white,
    elevation: 0.5,
  ),
  iconTheme: const IconThemeData(color: Colors.white),
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: Colors.white),
    titleLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
  ),
  cardColor: const Color(0xFF1E1E1E),
  dividerColor: Colors.grey,
  useMaterial3: true,
  colorScheme: const ColorScheme.dark(
    primary: Colors.white,
    secondary: Colors.white70,
  ),
);
