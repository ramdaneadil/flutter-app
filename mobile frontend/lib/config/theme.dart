import 'package:flutter/material.dart';
import 'colors.dart';

class OliveTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: OliveColors.primary,
        secondary: OliveColors.secondary,
        surface: OliveColors.surface,
        error: OliveColors.danger,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: OliveColors.textPrimary,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: OliveColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: OliveColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: OliveColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: OliveColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: OliveColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: OliveColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: OliveColors.primary),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: OliveColors.danger),
        ),
      ),
    );
  }
}
