// lib/src/widgets/active_filters_bar.dart
//
// Barra horizontal con chips de filtros activos

import 'package:flutter/material.dart';

/// Modelo genérico para filtros activos
class ActiveFilterItem {

  const ActiveFilterItem({
    required this.id,
    required this.label,
    this.icon,
    this.value,
  });
  final String id;
  final String label;
  final IconData? icon;
  final dynamic value;
}

/// Barra de filtros activos reutilizable
class ActiveFiltersBar extends StatelessWidget {

  const ActiveFiltersBar({
    super.key,
    required this.activeFilters,
    required this.onRemoveFilter,
    required this.onClearAll,
    this.title,
  });
  final List<ActiveFilterItem> activeFilters;
  final Function(ActiveFilterItem) onRemoveFilter;
  final VoidCallback onClearAll;
  final String? title;

  @override
  Widget build(BuildContext context) {
    if (activeFilters.isEmpty) return const SizedBox.shrink();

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
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
              const SizedBox(width: 6),
              Text(
                title ?? 'Filtros aplicados',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.7),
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
            children: activeFilters
                .map((filter) => _buildFilterChip(filter, theme))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(ActiveFilterItem filter, ThemeData theme) {
    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (filter.icon != null) ...[
            Icon(
              filter.icon!,
              size: 14,
              color: theme.colorScheme.onPrimary,
            ),
            const SizedBox(width: 6),
          ],
          Text(
            filter.label,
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
}
