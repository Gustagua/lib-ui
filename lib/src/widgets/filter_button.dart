// lib/src/widgets/filter_button.dart
//
// Botón para abrir filtros con modal

import 'package:flutter/material.dart';

/// Grupo de filtros disponibles
class FilterGroup {

  const FilterGroup({
    required this.id,
    required this.label,
    required this.icon,
    required this.options,
    this.allowMultiple = false,
  });
  final String id;
  final String label;
  final IconData icon;
  final List<FilterItem> options;
  final bool allowMultiple;
}

/// Item individual de filtro
class FilterItem {

  const FilterItem({
    required this.id,
    required this.label,
    this.icon,
    required this.value,
    this.metadata,
  });
  final String id;
  final String label;
  final IconData? icon;
  final dynamic value;
  final Map<String, dynamic>? metadata;
}

/// Filtro seleccionado activo
class SelectedFilter {

  const SelectedFilter({
    required this.groupId,
    required this.item,
  });
  final String groupId;
  final FilterItem item;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SelectedFilter &&
          runtimeType == other.runtimeType &&
          groupId == other.groupId &&
          item.id == other.item.id;

  @override
  int get hashCode => Object.hash(groupId, item.id);
}

/// Callback cuando cambian los filtros seleccionados
typedef OnFiltersChanged = void Function(List<SelectedFilter> filters);

/// Botón de filtros con modal
class FilterButton extends StatelessWidget {

  const FilterButton({
    super.key,
    required this.filterGroups,
    required this.selectedFilters,
    required this.onFiltersChanged,
    this.buttonLabel,
    this.modalTitle,
    this.customGroupBuilder,
  });
  final List<FilterGroup> filterGroups;
  final List<SelectedFilter> selectedFilters;
  final OnFiltersChanged onFiltersChanged;
  final String? buttonLabel;
  final String? modalTitle;
  final Widget Function(FilterGroup group, BuildContext context)?
      customGroupBuilder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasFilters = selectedFilters.isNotEmpty;

    return OutlinedButton.icon(
      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(
            Icons.tune,
            size: 18,
            color: hasFilters
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
          if (hasFilters)
            Positioned(
              right: -6,
              top: -6,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(
                  minWidth: 14,
                  minHeight: 14,
                ),
                child: Center(
                  child: Text(
                    selectedFilters.length.toString(),
                    style: TextStyle(
                      color: theme.colorScheme.onPrimary,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      label: Text(
        buttonLabel ?? 'Filtros',
        style: TextStyle(
          color: hasFilters
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurface.withValues(alpha: 0.8),
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        side: BorderSide(
          color: hasFilters
              ? theme.colorScheme.primary
              : theme.colorScheme.outline.withValues(alpha: 0.5),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      onPressed: () => _showFilterModal(context),
    );
  }

  void _showFilterModal(BuildContext rootContext) {
    showModalBottomSheet(
      context: rootContext,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _FilterModal(
        filterGroups: filterGroups,
        selectedFilters: selectedFilters,
        onFiltersChanged: onFiltersChanged,
        title: modalTitle ?? 'Filtrar',
        customGroupBuilder: customGroupBuilder,
      ),
    );
  }
}

/// Modal de filtros
class _FilterModal extends StatefulWidget {

  const _FilterModal({
    required this.filterGroups,
    required this.selectedFilters,
    required this.onFiltersChanged,
    required this.title,
    this.customGroupBuilder,
  });
  final List<FilterGroup> filterGroups;
  final List<SelectedFilter> selectedFilters;
  final OnFiltersChanged onFiltersChanged;
  final String title;
  final Widget Function(FilterGroup group, BuildContext context)?
      customGroupBuilder;

  @override
  State<_FilterModal> createState() => _FilterModalState();
}

class _FilterModalState extends State<_FilterModal> {
  late List<SelectedFilter> _tempSelection;

  @override
  void initState() {
    super.initState();
    _tempSelection = List.from(widget.selectedFilters);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.7,
      ),
      child: DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.3,
        maxChildSize: 0.9,
        builder: (context, scrollController) => Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Drag handle
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (_tempSelection.isNotEmpty)
                      TextButton(
                        onPressed: () => setState(() => _tempSelection = []),
                        child: const Text('Limpiar'),
                      ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              // Filter groups
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    const SizedBox(height: 12),
                    for (final group in widget.filterGroups) ...[
                      if (widget.customGroupBuilder != null)
                        widget.customGroupBuilder!(group, context)
                      else
                        _buildFilterGroup(group, theme),
                      const SizedBox(height: 16),
                    ],
                    const SizedBox(height: 80),
                  ],
                ),
              ),
              // Apply button
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        widget.onFiltersChanged(_tempSelection);
                        Navigator.pop(context);
                      },
                      child: Text(
                        _tempSelection.isEmpty
                            ? 'Quitar filtros'
                            : 'Aplicar ${_tempSelection.length} filtros',
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterGroup(FilterGroup group, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(group.icon, size: 20, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              group.label,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: group.options.map((option) {
            final isSelected = _tempSelection.any(
              (s) => s.groupId == group.id && s.item.id == option.id,
            );

            return FilterChip(
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (option.icon != null) ...[
                    Icon(option.icon, size: 16),
                    const SizedBox(width: 4),
                  ],
                  Text(option.label),
                ],
              ),
              selected: isSelected,
              showCheckmark: false,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    // Si no permite múltiples, remover otros del mismo grupo
                    if (!group.allowMultiple) {
                      _tempSelection.removeWhere((s) => s.groupId == group.id);
                    }
                    _tempSelection.add(SelectedFilter(
                      groupId: group.id,
                      item: option,
                    ));
                  } else {
                    _tempSelection.removeWhere(
                      (s) => s.groupId == group.id && s.item.id == option.id,
                    );
                  }
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
