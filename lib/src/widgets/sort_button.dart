// lib/src/widgets/sort_button.dart
//
// Botón genérico para ordenamiento

import 'package:flutter/material.dart';

/// Opción de ordenamiento genérica para SortButton.
/// Nombrada SortButtonOption para evitar conflicto con SortOption de gustagua_core.
class SortButtonOption<T> {

  const SortButtonOption({
    required this.value,
    required this.label,
    required this.shortLabel,
    required this.icon,
    required this.isAscending,
  });
  final T value;
  final String label;
  final String shortLabel;
  final IconData icon;
  final bool isAscending;
}

/// Botón de ordenamiento reutilizable
class SortButton<T> extends StatelessWidget {

  const SortButton({
    super.key,
    required this.currentSort,
    required this.options,
    required this.onSortChanged,
    this.modalTitle,
  });
  final SortButtonOption<T> currentSort;
  final List<SortButtonOption<T>> options;
  final Function(SortButtonOption<T>) onSortChanged;
  final String? modalTitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return OutlinedButton.icon(
      icon: Icon(
        Icons.swap_vert,
        size: 18,
        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
      ),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            currentSort.shortLabel,
            style: TextStyle(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            currentSort.icon,
            size: 14,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ],
      ),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        side: BorderSide(
          color: theme.colorScheme.outline.withValues(alpha: 0.5),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      onPressed: () => _showSortOptions(context),
    );
  }

  void _showSortOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    modalTitle ?? 'Ordenar por',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...options.map((option) => _buildOptionTile(context, option)),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile(BuildContext context, SortButtonOption<T> option) {
    final theme = Theme.of(context);
    final isSelected = currentSort.value == option.value;

    return InkWell(
      onTap: () {
        onSortChanged(option);
        Navigator.of(context).pop();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        child: Row(
          children: [
            Icon(
              option.icon,
              size: 20,
              color: isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                option.label,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: isSelected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurface,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check,
                color: theme.colorScheme.primary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
