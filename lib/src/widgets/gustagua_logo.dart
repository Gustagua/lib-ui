// lib/src/widgets/gustagua_logo.dart
//
// Widget para mostrar el logo de Gustagua

import 'package:flutter/material.dart';

import '../theme/colors.dart';

/// Variantes del logo
enum LogoVariant { full, mark }

/// Widget del logo Gustagua.
///
/// Carga las imágenes de assets según el tema y la variante:
/// - `full`: Logo completo con texto (logo_light.png / logo_dark.png)
/// - `mark`: Solo el isotipo "g+" (mark_light.png / mark_dark.png)
class GustaguaLogo extends StatelessWidget {
  const GustaguaLogo({
    super.key,
    this.variant = LogoVariant.full,
    this.size,
    this.forceDark,
  });

  /// Logo completo con texto
  const GustaguaLogo.full({
    super.key,
    this.size,
    this.forceDark,
  }) : variant = LogoVariant.full;

  /// Solo el ícono/marca (isotipo)
  const GustaguaLogo.mark({
    super.key,
    this.size,
    this.forceDark,
  }) : variant = LogoVariant.mark;
  final LogoVariant variant;
  final double? size;
  final bool? forceDark;

  @override
  Widget build(BuildContext context) {
    final isDark = forceDark ?? Theme.of(context).brightness == Brightness.dark;
    final effectiveSize = size ?? 120.0;

    final String assetName;
    if (variant == LogoVariant.mark) {
      assetName = isDark
          ? 'packages/gustagua_ui/assets/brand/mark_dark.png'
          : 'packages/gustagua_ui/assets/brand/mark_light.png';
    } else {
      assetName = isDark
          ? 'packages/gustagua_ui/assets/brand/logo_dark.png'
          : 'packages/gustagua_ui/assets/brand/logo_light.png';
    }

    return Image.asset(
      assetName,
      height: effectiveSize,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      errorBuilder: (context, error, stackTrace) {
        // Fallback si no se encuentra el asset
        return _buildFallback(context, effectiveSize);
      },
    );
  }

  /// Fallback con ícono genérico si falla la carga de imagen
  Widget _buildFallback(BuildContext context, double size) {
    final theme = Theme.of(context);
    final isDark = forceDark ?? theme.brightness == Brightness.dark;

    if (variant == LogoVariant.mark) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: GustaguaColors.primaryCyan,
          borderRadius: BorderRadius.circular(size * 0.2),
        ),
        child: Icon(
          Icons.pool,
          color: Colors.white,
          size: size * 0.5,
        ),
      );
    }

    // Full logo fallback
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(size * 0.1),
          decoration: BoxDecoration(
            color: GustaguaColors.primaryCyan,
            borderRadius: BorderRadius.circular(size * 0.15),
          ),
          child: Icon(
            Icons.pool,
            color: Colors.white,
            size: size * 0.3,
          ),
        ),
        SizedBox(width: size * 0.1),
        Text(
          'Gustagua',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: size * 0.25,
            color: isDark ? Colors.white : theme.colorScheme.onSurface,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }
}
