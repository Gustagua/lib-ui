// lib/src/widgets/estado_chip.dart
//
// Chip para mostrar estados con colores semánticos (ej: estado de piscina)

import 'package:flutter/material.dart';
import '../theme/colors.dart';

/// Widget para mostrar estados con diferentes representaciones visuales
class EstadoChip extends StatelessWidget {
  const EstadoChip({
    super.key,
    this.estado,
    this.useDropdown = false,
    this.onChanged,
    this.customLabels,
    this.customColors,
  });
  final int? estado;
  final bool useDropdown;
  final Function(int?)? onChanged;
  final List<String>? customLabels;
  final List<Color>? customColors;

  List<String> get _labels =>
      customLabels ??
      const [
        'Muy malo',
        'Malo',
        'Regular',
        'Bueno',
        'Excelente',
      ];

  List<Color> get _colors => customColors ?? GustaguaColors.estadosColores;

  @override
  Widget build(BuildContext context) {
    if (useDropdown) {
      return _buildDropdown(context);
    }
    return _buildChip();
  }

  Widget _buildChip() {
    if (estado == null || estado! < 0 || estado! >= _labels.length) {
      return const Chip(label: Text('Sin estado'));
    }

    return Chip(
      label: Text(_labels[estado!]),
      backgroundColor: _colors[estado!],
    );
  }

  Widget _buildDropdown(BuildContext context) {
    return DropdownButtonFormField<int>(
      // `initialValue` solo vale al crear el campo: la key lo recrea cuando el
      // padre cambia `estado`, así sigue reflejando el valor externo como el
      // antiguo `value`.
      key: ValueKey<int?>(estado),
      decoration: InputDecoration(
        labelText: 'Estado *',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      initialValue: estado,
      hint: const Text('Seleccione el estado'),
      items: _labels
          .asMap()
          .entries
          .map((entry) => DropdownMenuItem(
                value: entry.key,
                child: Text(entry.value),
              ))
          .toList(),
      onChanged: onChanged,
      validator: (value) {
        if (value == null) {
          return 'Debe seleccionar un estado';
        }
        return null;
      },
    );
  }
}

/// Widget selector de estado con chips seleccionables
class EstadoSelector extends StatelessWidget {
  const EstadoSelector({
    super.key,
    this.estado,
    this.onChanged,
    this.label,
    this.customLabels,
    this.customColors,
  });
  final int? estado;
  final Function(int?)? onChanged;
  final String? label;
  final List<String>? customLabels;
  final List<Color>? customColors;

  List<String> get _labels =>
      customLabels ??
      const [
        'Muy malo',
        'Malo',
        'Regular',
        'Bueno',
        'Excelente',
      ];

  List<Color> get _colors => customColors ?? GustaguaColors.estadosColores;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null)
          Text(
            label!,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        if (label != null) const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: List.generate(_labels.length, (index) {
            final isSelected = estado == index;
            return ChoiceChip(
              label: Text(_labels[index]),
              selected: isSelected,
              selectedColor: _colors[index],
              backgroundColor: Colors.grey.shade200,
              onSelected: onChanged != null
                  ? (selected) {
                      if (selected) {
                        onChanged!(index);
                      }
                    }
                  : null,
            );
          }),
        ),
      ],
    );
  }
}
