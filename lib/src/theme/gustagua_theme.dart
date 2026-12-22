// lib/src/theme/gustagua_theme.dart
//
// Sistema de temas adaptativos para uso en diferentes condiciones de luz
// Light, Dark, High-Contrast Light, High-Contrast Dark

import 'package:flutter/material.dart';
import 'colors.dart';
import 'spacing.dart';

/// Modos de tema disponibles
enum GustaguaThemeMode {
  light,
  dark,
  highContrastLight,
  highContrastDark,
  auto
}

/// Clase principal del sistema de temas Gustagua
class GustaguaTheme {
  GustaguaTheme._();

  // ============================================================
  // TEMA CLARO (Normal)
  // ============================================================
  static ThemeData get light => ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: GustaguaColors.primaryCyan,
          brightness: Brightness.light,
          surface: GustaguaColors.surfaceLight,
          onSurface: Colors.black87,
          primary: GustaguaColors.primaryDarkCyan,
          onPrimary: Colors.white,
          secondary: GustaguaColors.accentBlue,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: GustaguaColors.primaryDarkCyan,
          foregroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GustaguaRadius.md),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: GustaguaColors.primaryDarkCyan,
            foregroundColor: Colors.white,
            elevation: 2,
            padding: const EdgeInsets.symmetric(
              horizontal: GustaguaSpacing.buttonPaddingH,
              vertical: GustaguaSpacing.buttonPaddingV,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(GustaguaRadius.sm),
            ),
          ),
        ),
        // Botones de texto (diálogos, bottom sheets): contraste AA sobre sus fondos.
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: GustaguaColors.primaryTextCyan,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(GustaguaRadius.sm),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(GustaguaRadius.sm),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(GustaguaRadius.sm),
            borderSide:
                const BorderSide(color: GustaguaColors.primaryCyan, width: 2),
          ),
        ),
      );

  // ============================================================
  // TEMA OSCURO (Normal)
  // ============================================================
  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: GustaguaColors.primaryCyan,
          brightness: Brightness.dark,
          surface: GustaguaColors.surfaceDark,
          onSurface: Colors.white,
          primary: GustaguaColors.primaryCyan,
          onPrimary: Colors.black,
          secondary: GustaguaColors.accentBlue,
          outline: Colors.white54,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: GustaguaColors.surfaceDarkElevated,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        cardTheme: CardThemeData(
          color: GustaguaColors.surfaceDarkElevated,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GustaguaRadius.md),
            side: const BorderSide(color: Colors.white24, width: 1),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: GustaguaColors.primaryCyan,
            foregroundColor: Colors.black,
            elevation: 4,
            padding: const EdgeInsets.symmetric(
              horizontal: GustaguaSpacing.buttonPaddingH,
              vertical: GustaguaSpacing.buttonPaddingV,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(GustaguaRadius.sm),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: GustaguaColors.surfaceDarkInput,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(GustaguaRadius.sm),
            borderSide: const BorderSide(color: Colors.white54),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(GustaguaRadius.sm),
            borderSide: const BorderSide(color: Colors.white54),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(GustaguaRadius.sm),
            borderSide:
                const BorderSide(color: GustaguaColors.primaryCyan, width: 2),
          ),
        ),
      );

  // ============================================================
  // TEMA ALTO CONTRASTE CLARO (para luz solar intensa)
  // ============================================================
  static ThemeData get highContrastLight => ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: GustaguaColors.primaryCyan,
          brightness: Brightness.light,
          surface: Colors.white,
          onSurface: Colors.black,
          primary: Colors.black,
          onPrimary: Colors.white,
          secondary: GustaguaColors.highContrastSecondary,
          outline: Colors.black54,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          elevation: 4,
          centerTitle: true,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GustaguaRadius.md),
            side: const BorderSide(color: Colors.black, width: 2),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            elevation: 8,
            padding: const EdgeInsets.symmetric(
              horizontal: GustaguaSpacing.buttonPaddingH,
              vertical: GustaguaSpacing.buttonPaddingV,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(GustaguaRadius.sm),
              side: const BorderSide(color: Colors.black, width: 2),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(GustaguaRadius.sm),
            borderSide: const BorderSide(color: Colors.black, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(GustaguaRadius.sm),
            borderSide: const BorderSide(color: Colors.black, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(GustaguaRadius.sm),
            borderSide: const BorderSide(color: Colors.black, width: 3),
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge:
              TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
          bodyMedium:
              TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
          titleLarge:
              TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      );

  // ============================================================
  // TEMA ALTO CONTRASTE OSCURO
  // ============================================================
  static ThemeData get highContrastDark => ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: GustaguaColors.primaryCyan,
          brightness: Brightness.dark,
          surface: Colors.black,
          onSurface: Colors.white,
          primary: Colors.white,
          onPrimary: Colors.black,
          secondary: GustaguaColors.primaryCyan,
          outline: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          elevation: 4,
          centerTitle: true,
        ),
        cardTheme: CardThemeData(
          color: Colors.black,
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GustaguaRadius.md),
            side: const BorderSide(color: Colors.white, width: 2),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 8,
            padding: const EdgeInsets.symmetric(
              horizontal: GustaguaSpacing.buttonPaddingH,
              vertical: GustaguaSpacing.buttonPaddingV,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(GustaguaRadius.sm),
              side: const BorderSide(color: Colors.white, width: 2),
            ),
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge:
              TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
          bodyMedium:
              TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
          titleLarge:
              TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      );

  /// Obtener tema por modo
  static ThemeData getTheme(GustaguaThemeMode mode) {
    switch (mode) {
      case GustaguaThemeMode.light:
        return light;
      case GustaguaThemeMode.dark:
        return dark;
      case GustaguaThemeMode.highContrastLight:
        return highContrastLight;
      case GustaguaThemeMode.highContrastDark:
        return highContrastDark;
      case GustaguaThemeMode.auto:
        return light; // Default, el consumer decide con ambient light
    }
  }
}
