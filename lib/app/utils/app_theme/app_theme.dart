import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../local_database/app_preference.dart';

class AppTheme {
  AppTheme._(); // prevents instantiation

  static final ValueNotifier<ThemeMode> themeMode = ValueNotifier(ThemeMode.light);

  static void toggle() {
    themeMode.value = themeMode.value == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    AppPreference.instance.setBool(AppStrings.isDarkTheme, themeMode.value == ThemeMode.dark);
  }

  static void setLight() {
    themeMode.value = ThemeMode.light;
  }

  static void setDark() {
    themeMode.value = ThemeMode.dark;
  }

  // LIGHT THEME
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: const Color(0xFF1565C0),
    scaffoldBackgroundColor: Colors.white,
    colorScheme: const ColorScheme.light(primary: Color(0xFF1565C0), secondary: Color(0xFF26C6DA), error: Colors.red),

    appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF1565C0), foregroundColor: Colors.white, elevation: 0, centerTitle: true),

    textTheme: const TextTheme(
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      bodyMedium: TextStyle(fontSize: 14),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        textStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );

  // 🌙 DARK THEME
  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF90CAF9),
    scaffoldBackgroundColor: const Color(0xFF121212),

    colorScheme: const ColorScheme.dark(primary: Color(0xFF90CAF9), secondary: Color(0xFF4DD0E1), error: Colors.redAccent),

    appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF1F1F1F), foregroundColor: Colors.white, elevation: 0, centerTitle: true),

    textTheme: const TextTheme(
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      bodyMedium: TextStyle(fontSize: 14),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF90CAF9),
        textStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16),
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
