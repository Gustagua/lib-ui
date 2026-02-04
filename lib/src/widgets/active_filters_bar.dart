// lib/src/widgets/active_filters_bar.dart
//
// Barra horizontal con chips de filtros activos
// Usa SelectedFilter de filter_button.dart (que usa modelos de gustagua_core)

import 'package:flutter/material.dart';
import 'package:gustagua_core/gustagua_core.dart';

import 'filter_button.dart';

/// Barra de filtros activos reutilizable.
///
/// Muestra los filtros seleccionados como chips removibles.
///
/// Ejemplo de uso:
/// ```dart
/// ActiveFiltersBar(
///   selectedFilters: _selectedFilters,
///   onRemoveFilter: (filter) {
///     setState(() => _selectedFilters.remove(filter));
///   },
///   onClearAll: () {
///     setState(() => _selectedFilters.clear());
///   },
/// )
/// ```
class ActiveFiltersBar extends StatelessWidget {
  const ActiveFiltersBar({
    super.key,
    required this.selectedFilters,
    required this.onRemoveFilter,
    required this.onClearAll,
    this.title,
    this.showTypeIcon = true,
  });

  /// Lista de filtros activos.
  final List<SelectedFilter> selectedFilters;

  /// Callback al remover un filtro.
  final void Function(SelectedFilter) onRemoveFilter;

  /// Callback al limpiar todos los filtros.
  final VoidCallback onClearAll;

  /// Título opcional (por defecto: 'Filtros aplicados').
  final String? title;

  /// Si mostrar el ícono del tipo de filtro en cada chip.
  final bool showTypeIcon;

  @override
  Widget build(BuildContext context) {
    if (selectedFilters.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.filter_list,
                size: 16,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
              const SizedBox(width: 6),
              Text(
                title ?? 'Filtros aplicados',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: onClearAll,
                style: TextButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'Limpiar todo',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: selectedFilters
                .map((filter) => _buildFilterChip(filter, theme))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(SelectedFilter filter, ThemeData theme) {
    final icon = filter.option.icon ?? _defaultIconForType(filter.type);
    
    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showTypeIcon) ...[
            Icon(
              icon,
              size: 14,
              color: theme.colorScheme.onPrimary,
            ),
            const SizedBox(width: 6),
          ],
          Text(
            filter.option.label,
            style: TextStyle(
              color: theme.colorScheme.onPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      selected: true,
      showCheckmark: false,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      backgroundColor: theme.colorScheme.primary,
      selectedColor: theme.colorScheme.primary,
      deleteIcon: Icon(
        Icons.close,
        size: 16,
        color: theme.colorScheme.onPrimary,
      ),
      onDeleted: () => onRemoveFilter(filter),
      onSelected: (_) {},
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }

  IconData _defaultIconForType(FilterType type) {
    return switch (type) {
      FilterType.estado => Icons.star_outline,
      FilterType.ph => Icons.science_outlined,
      FilterType.cloro => Icons.water_drop_outlined,
      FilterType.sal => Icons.grain,
      FilterType.fecha => Icons.calendar_today_outlined,
      FilterType.revision => Icons.verified_outlined,
      FilterType.piletero => Icons.person_outline,
      FilterType.hotel => Icons.business_outlined,
      FilterType.productos => Icons.inventory_2_outlined,
    };
  }
}
