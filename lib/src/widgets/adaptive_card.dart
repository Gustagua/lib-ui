// lib/src/widgets/adaptive_card.dart
//
// Card adaptativa que cambia según las condiciones de luz

import 'package:flutter/material.dart';

/// Card adaptativa que ajusta su estilo según el tema activo
class AdaptiveCard extends StatelessWidget {

  const AdaptiveCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.onTap,
    this.elevation,
    this.color,
  });
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final double? elevation;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isHighContrast = _isHighContrastTheme(theme);

    return Container(
      margin: margin ?? const EdgeInsets.all(8.0),
      child: Material(
        elevation: elevation ?? (isHighContrast ? 8.0 : 4.0),
        borderRadius: BorderRadius.circular(12),
        color: color ?? theme.cardColor,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: padding ?? const EdgeInsets.all(16.0),
            decoration: isHighContrast
                ? BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDark ? Colors.white : Colors.black,
                      width: 2,
                    ),
                  )
                : null,
            child: child,
          ),
        ),
      ),
    );
  }

  bool _isHighContrastTheme(ThemeData theme) {
    return (theme.brightness == Brightness.light &&
            theme.primaryColor == Colors.black) ||
        (theme.brightness == Brightness.dark &&
            theme.primaryColor == Colors.white);
  }
}
