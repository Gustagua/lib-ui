// lib/src/widgets/estado_piscina_selector.dart
//
// Widget selector de estado de piscina con chips seleccionables (versión mejorada)

import 'package:flutter/material.dart';

import '../theme/colors.dart';
import '../theme/spacing.dart';

/// Widget para seleccionar el estado general de una piscina.
///
/// Muestra 5 opciones: Muy malo, Malo, Regular, Bueno, Excelente.
/// Puede usarse como chip readonly o como selector interactivo.
class EstadoPiscinaSelector extends StatelessWidget {
  const EstadoPiscinaSelector({
    super.key,
    this.estado,
    this.onChanged,
    this.label = 'Estado de la Piscina',
    this.enabled = true,
    this.showLabel = true,
    this.showIndicator = true,
  });

  /// Valor actual del estado (0-4, donde 0=Muy malo, 4=Excelente)
  final int? estado;

  /// Callback cuando cambia el estado seleccionado
  final ValueChanged<int?>? onChanged;

  /// Etiqueta del widget
  final String label;

  /// Si el widget está habilitado para interacción
  final bool enabled;

  /// Si se muestra la etiqueta
  final bool showLabel;

  /// Si se muestra el indicador de color circular
  final bool showIndicator;

  static const List<String> estadosTexto = [
    'Muy malo',
    'Malo',
    'Regular',
    'Bueno',
    'Excelente',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: GustaguaSpacing.sm),
      child: Padding(
        padding: const EdgeInsets.all(GustaguaSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  Icons.pool,
                  size: 20,
                  color: estado != null &&
                          estado! >= 0 &&
                          estado! < GustaguaColors.estadosColores.length
                      ? GustaguaColors.estadosColores[estado!]
                      : theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                if (showLabel)
                  Expanded(
                    child: Text(
                      label,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                if (!showLabel) const Spacer(),
                if (showIndicator && estado != null) ...[
                  const SizedBox(width: 8),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: GustaguaColors.estadosColores[estado!],
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: GustaguaColors.estadosColores[estado!]
                              .withValues(alpha: 0.4),
                          blurRadius: 4,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: GustaguaSpacing.sm),
            // Chips
            Wrap(
              spacing: GustaguaSpacing.xs,
              runSpacing: GustaguaSpacing.xs,
              children: List.generate(estadosTexto.length, (index) {
                final isSelected = estado == index;
                final color = GustaguaColors.estadosColores[index];

                return ChoiceChip(
                  label: Text(estadosTexto[index]),
                  selected: isSelected,
                  onSelected: enabled
                      ? (_) => onChanged?.call(isSelected ? null : index)
                      : null,
                  selectedColor: color.withValues(alpha: 0.3),
                  labelStyle: TextStyle(
                    color: isSelected
                        ? color
                        : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                  side: BorderSide(
                    color: isSelected ? color : theme.colorScheme.outline,
                    width: isSelected ? 2 : 1,
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

/// Chip compacto para mostrar el estado de piscina (solo lectura).
class EstadoPiscinaChip extends StatelessWidget {
  const EstadoPiscinaChip({
    super.key,
    this.estado,
  });

  final int? estado;

  @override
  Widget build(BuildContext context) {
    if (estado == null ||
        estado! < 0 ||
        estado! >= EstadoPiscinaSelector.estadosTexto.length) {
      return const Chip(label: Text('Sin estado'));
    }

    final color = GustaguaColors.estadosColores[estado!];
    return Chip(
      label: Text(EstadoPiscinaSelector.estadosTexto[estado!]),
      backgroundColor: color.withValues(alpha: 0.3),
      side: BorderSide(color: color),
    );
  }
}
