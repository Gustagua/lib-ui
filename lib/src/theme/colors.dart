// lib/src/theme/colors.dart
//
// Paleta de colores de marca Gustagua

import 'package:flutter/material.dart';

/// Colores de marca Gustagua
class GustaguaColors {
  GustaguaColors._();

  // === Colores principales ===
  static const Color primaryCyan = Color(0xFF00ACC1);
  static const Color primaryDarkCyan = Color(0xFF00838F);

  /// Un punto más oscuro que [primaryDarkCyan], mismo tono: texto de botones de
  /// texto en tema claro con contraste AA (4,5:1) sobre fondos de diálogos y
  /// bottom sheets, donde [primaryDarkCyan] llega a 3,7:1 y 4,1:1.
  static const Color primaryTextCyan = Color(0xFF006B75);
  static const Color accentBlue = Color(0xFF0277BD);
  static const Color brandTeal = Color(0xFF0EA5A6);

  // === Superficies ===
  static const Color surfaceLight = Colors.white;
  static const Color surfaceDark = Color(0xFF121212);
  static const Color surfaceDarkElevated = Color(0xFF1E1E1E);
  static const Color surfaceDarkInput = Color(0xFF2C2C2C);

  // === Estados de piscina ===
  static const Color estadoMuyMalo = Colors.redAccent;
  static const Color estadoMalo = Colors.deepOrangeAccent;
  static const Color estadoRegular = Colors.orangeAccent;
  static const Color estadoBueno = Colors.lightGreen;
  static const Color estadoExcelente = Colors.greenAccent;

  static const List<Color> estadosColores = [
    estadoMuyMalo,
    estadoMalo,
    estadoRegular,
    estadoBueno,
    estadoExcelente,
  ];

  // === Semánticos ===
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  // === High contrast ===
  static const Color highContrastLight = Colors.black;
  static const Color highContrastDark = Colors.white;

  /// Secundario del tema de alto contraste claro (cian muy oscuro sobre blanco).
  static const Color highContrastSecondary = Color(0xFF004D5C);
}
