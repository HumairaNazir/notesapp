import 'package:flutter/material.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: Color(0xFFFFB300), // Mustard
      secondary: Color(0xFFFFB300), // Accent
      background: Colors.white,
      onPrimary: Colors.black, // Text color on mustard
      onBackground: Colors.black, // Text color on white
    ),
    scaffoldBackgroundColor: Colors.white,
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: Colors.black),
      bodyMedium: TextStyle(color: Color(0xFF333333)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFFFFB300),
        foregroundColor: Colors.black, // text/icon color on button
      ),
    ),
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: Color(0xFFFFB300), // Mustard
      secondary: Color(0xFFFFD54F), // Accent
      background: Color(0xFF121212),
      onPrimary: Colors.black,
      onBackground: Colors.white,
    ),
    scaffoldBackgroundColor: Color(0xFF121212),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Colors.grey[300]),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFFFFB300),
        foregroundColor: Colors.black,
      ),
    ),
  );
}

// import 'package:flutter/material.dart';
//
// class AppTheme {
//   static final ThemeData lightTheme = ThemeData(
//     brightness: Brightness.light,
//     primaryColor: Colors.orange,
//     scaffoldBackgroundColor: Colors.white,
//     textTheme: const TextTheme(
//       bodyMedium: TextStyle(color: Colors.black),
//     ),
//     colorScheme: ColorScheme.fromSeed(
//       seedColor: Colors.orange,
//       primary: Colors.orange,
//       secondary: Color(0xFFFFC107), // mustard
//       brightness: Brightness.light,
//     ),
//   );
//
//   static final ThemeData darkTheme = ThemeData(
//     brightness: Brightness.dark,
//     primaryColor: Colors.orange,
//     scaffoldBackgroundColor: Colors.black,
//     textTheme: const TextTheme(
//       bodyMedium: TextStyle(color: Colors.white),
//     ),
//     colorScheme: ColorScheme.fromSeed(
//       seedColor: Colors.orange,
//       primary: Colors.orange,
//       secondary: Color(0xFFFFC107), // mustard
//       brightness: Brightness.dark,
//     ),
//   );
// }
