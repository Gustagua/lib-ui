// lib/src/widgets/loading_indicator.dart
//
// Indicadores de carga consistentes

import 'package:flutter/material.dart';
import '../theme/colors.dart';

/// Indicador de carga circular
class LoadingIndicator extends StatelessWidget {

  const LoadingIndicator({
    super.key,
    this.size = 40,
    this.strokeWidth = 3,
    this.color,
    this.message,
  });

  /// Indicador pequeño inline
  const LoadingIndicator.small({
    super.key,
    this.color,
    this.message,
  })  : size = 20,
        strokeWidth = 2;

  /// Indicador grande centrado
  const LoadingIndicator.large({
    super.key,
    this.color,
    this.message,
  })  : size = 60,
        strokeWidth = 4;
  final double size;
  final double strokeWidth;
  final Color? color;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? GustaguaColors.primaryCyan;

    final indicator = SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: AlwaysStoppedAnimation<Color>(effectiveColor),
      ),
    );

    if (message == null) {
      return indicator;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        indicator,
        const SizedBox(height: 16),
        Text(
          message!,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
              ),
        ),
      ],
    );
  }
}

/// Overlay de carga para cubrir contenido
class LoadingOverlay extends StatelessWidget {

  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.message,
    this.barrierColor,
  });
  final bool isLoading;
  final Widget child;
  final String? message;
  final Color? barrierColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Positioned.fill(
            child: Container(
              color: barrierColor ?? Colors.black.withValues(alpha: 0.3),
              child: Center(
                child: LoadingIndicator(message: message),
              ),
            ),
          ),
      ],
    );
  }
}
