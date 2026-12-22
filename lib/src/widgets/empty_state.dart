// lib/src/widgets/empty_state.dart
//
// Widget para estados vacíos

import 'package:flutter/material.dart';

/// Widget para mostrar estados vacíos con ícono, mensaje y acción opcional
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
    this.iconSize = 64,
  });

  /// Estado vacío para listas sin resultados
  const EmptyState.noResults({
    super.key,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  })  : icon = Icons.search_off,
        title = 'Sin resultados',
        iconSize = 64;

  /// Estado vacío para errores de conexión
  const EmptyState.noConnection({
    super.key,
    this.actionLabel = 'Reintentar',
    this.onAction,
  })  : icon = Icons.wifi_off,
        title = 'Sin conexión',
        subtitle = 'Verifica tu conexión a internet',
        iconSize = 64;

  /// Estado vacío genérico
  const EmptyState.empty({
    super.key,
    this.title = 'Sin datos',
    this.subtitle,
    this.actionLabel,
    this.onAction,
  })  : icon = Icons.inbox_outlined,
        iconSize = 64;
  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: iconSize,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  // alpha 0.65: con 0.5 el gris quedaba en 4,0:1 sobre blanco (< AA 4,5:1).
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
