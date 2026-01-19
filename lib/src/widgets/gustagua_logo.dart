// lib/src/widgets/gustagua_logo.dart
//
// Widget para mostrar el logo de Gustagua

import 'package:flutter/material.dart';
import '../theme/colors.dart';

/// Variantes del logo
enum LogoVariant { full, mark }

/// Widget del logo Gustagua
class GustaguaLogo extends StatelessWidget {
  final LogoVariant variant;
  final double? size;
  final bool useDarkVersion;

  const GustaguaLogo({
    super.key,
    this.variant = LogoVariant.full,
    this.size,
    this.useDarkVersion = false,
  });

  /// Logo completo con texto
  const GustaguaLogo.full({
    super.key,
    this.size,
    this.useDarkVersion = false,
  }) : variant = LogoVariant.full;

  /// Solo el ícono/marca
  const GustaguaLogo.mark({
    super.key,
    this.size,
    this.useDarkVersion = false,
  }) : variant = LogoVariant.mark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = useDarkVersion || theme.brightness == Brightness.dark;
    final effectiveSize = size ?? 40.0;

    if (variant == LogoVariant.mark) {
      return _buildMark(effectiveSize);
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildMark(effectiveSize * 0.75),
        SizedBox(width: effectiveSize * 0.25),
        Text(
          'Gustagua',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: effectiveSize * 0.5,
            color: isDark ? Colors.white : theme.colorScheme.onSurface,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildMark(double size) {
    return Container(
      padding: EdgeInsets.all(size * 0.15),
      decoration: BoxDecoration(
        color: GustaguaColors.brandTeal,
        borderRadius: BorderRadius.circular(size * 0.2),
      ),
      child: Icon(
        Icons.pool,
        color: Colors.white,
        size: size * 0.5,
      ),
    );
  }
}
