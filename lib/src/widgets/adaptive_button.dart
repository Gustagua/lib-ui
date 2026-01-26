// lib/src/widgets/adaptive_button.dart
//
// Botones adaptativos con alta visibilidad para diferentes condiciones de luz

import 'package:flutter/material.dart';

/// Tipos de botón disponibles
enum AdaptiveButtonType { primary, secondary, outline, text }

/// Botón adaptativo que ajusta su estilo según el tema activo
class AdaptiveButton extends StatelessWidget {

  const AdaptiveButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = AdaptiveButtonType.primary,
    this.icon,
    this.isLoading = false,
    this.width,
  });
  final String text;
  final VoidCallback? onPressed;
  final AdaptiveButtonType type;
  final IconData? icon;
  final bool isLoading;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isHighContrast = _isHighContrastTheme(theme);

    if (isLoading) {
      return SizedBox(
        width: width,
        height: 48,
        child: ElevatedButton(
          onPressed: null,
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                theme.colorScheme.onPrimary,
              ),
            ),
          ),
        ),
      );
    }

    Widget buttonChild = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 20),
          const SizedBox(width: 8),
        ],
        Text(
          text,
          style: TextStyle(
            fontWeight: isHighContrast ? FontWeight.bold : FontWeight.w500,
            fontSize: isHighContrast ? 16 : 14,
          ),
        ),
      ],
    );

    Widget button;
    switch (type) {
      case AdaptiveButtonType.primary:
        button = ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            minimumSize: Size(width ?? 120, 48),
            elevation: isHighContrast ? 8 : 2,
            side: isHighContrast
                ? BorderSide(
                    color: theme.brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black,
                    width: 2,
                  )
                : null,
          ),
          child: buttonChild,
        );
        break;

      case AdaptiveButtonType.secondary:
        button = FilledButton.tonal(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            minimumSize: Size(width ?? 120, 48),
            elevation: isHighContrast ? 4 : 1,
          ),
          child: buttonChild,
        );
        break;

      case AdaptiveButtonType.outline:
        button = OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            minimumSize: Size(width ?? 120, 48),
            side: BorderSide(
              color: theme.colorScheme.primary,
              width: isHighContrast ? 2 : 1,
            ),
          ),
          child: buttonChild,
        );
        break;

      case AdaptiveButtonType.text:
        button = TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            minimumSize: Size(width ?? 120, 48),
          ),
          child: buttonChild,
        );
        break;
    }

    return button;
  }

  bool _isHighContrastTheme(ThemeData theme) {
    return (theme.brightness == Brightness.light &&
            theme.primaryColor == Colors.black) ||
        (theme.brightness == Brightness.dark &&
            theme.primaryColor == Colors.white);
  }
}
