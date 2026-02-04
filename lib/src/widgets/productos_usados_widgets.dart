import 'package:flutter/material.dart';
import 'package:gustagua_core/gustagua_core.dart';

import '../theme/colors.dart';
import '../theme/spacing.dart';

/// Widget genérico para mostrar lista de productos usados.
///
/// Usado en:
/// - GPG-Mobile: Formulario de reporte (con opción de eliminar)
/// - VPG-Web: Detalle de reporte (solo lectura o editable)
///
/// Para personalizar el comportamiento de eliminación, usa [onRemove].
/// Si [onRemove] es null, no se muestra el botón de eliminar.
class ProductosUsadosList extends StatelessWidget {
  const ProductosUsadosList({
    super.key,
    required this.productos,
    this.onRemove,
    this.emptyMessage = 'No hay productos agregados',
    this.showHeader = true,
    this.headerTitle = 'Productos Agregados',
  });

  /// Lista de productos a mostrar.
  final List<ProductoUsado> productos;

  /// Callback cuando se elimina un producto.
  /// Si es null, no se muestra el botón de eliminar.
  final void Function(int index)? onRemove;

  /// Mensaje cuando la lista está vacía.
  final String emptyMessage;

  /// Si mostrar el header con el título.
  final bool showHeader;

  /// Título del header.
  final String headerTitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (productos.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: GustaguaSpacing.sm),
        child: Text(
          emptyMessage,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontStyle: FontStyle.italic,
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showHeader) ...[
          Text(
            '$headerTitle:',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: GustaguaSpacing.sm),
        ],
        ...productos.asMap().entries.map((entry) {
          final index = entry.key;
          final producto = entry.value;
          return _ProductoUsadoItem(
            producto: producto,
            onRemove: onRemove != null ? () => onRemove!(index) : null,
          );
        }),
      ],
    );
  }
}

class _ProductoUsadoItem extends StatelessWidget {
  const _ProductoUsadoItem({
    required this.producto,
    this.onRemove,
  });

  final ProductoUsado producto;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: GustaguaSpacing.sm),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: GustaguaColors.primaryCyan.withValues(alpha: 0.1),
          child: const Icon(
            Icons.inventory_2_outlined,
            color: GustaguaColors.primaryCyan,
            size: 20,
          ),
        ),
        title: Text(
          producto.producto.nombre,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          'Marca: ${producto.marca.nombre} | Cantidad: ${producto.cantidad.toStringAsFixed(1)}',
          style: theme.textTheme.bodySmall,
        ),
        trailing: onRemove != null
            ? IconButton(
                icon: const Icon(Icons.delete_outline),
                color: GustaguaColors.error,
                onPressed: onRemove,
                tooltip: 'Eliminar producto',
              )
            : null,
      ),
    );
  }
}

/// Widget de Card completo para productos usados.
///
/// Incluye header con icono y opcionalmente botón para agregar.
/// Usa [ProductosUsadosList] internamente.
class ProductosUsadosCard extends StatelessWidget {
  const ProductosUsadosCard({
    super.key,
    required this.productos,
    this.onRemove,
    this.onAdd,
    this.title = 'Productos Usados',
    this.addButtonText = 'Agregar Producto',
    this.emptyMessage = 'No hay productos agregados',
  });

  /// Lista de productos a mostrar.
  final List<ProductoUsado> productos;

  /// Callback cuando se elimina un producto.
  final void Function(int index)? onRemove;

  /// Callback cuando se quiere agregar un producto.
  /// Si es null, no se muestra el botón de agregar.
  final VoidCallback? onAdd;

  /// Título del card.
  final String title;

  /// Texto del botón de agregar.
  final String addButtonText;

  /// Mensaje cuando no hay productos.
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(GustaguaSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                const Icon(Icons.inventory_2, color: GustaguaColors.primaryCyan),
                const SizedBox(width: GustaguaSpacing.sm),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: GustaguaSpacing.md),

            // Botón agregar (si está habilitado)
            if (onAdd != null) ...[
              OutlinedButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add),
                label: Text(addButtonText),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
              ),
              const SizedBox(height: GustaguaSpacing.md),
            ],

            // Lista de productos
            ProductosUsadosList(
              productos: productos,
              onRemove: onRemove,
              emptyMessage: emptyMessage,
              showHeader: productos.isNotEmpty,
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget para mostrar productos en modo solo lectura (detalle de reporte).
///
/// Usado en VPG-Web para mostrar los productos de un reporte guardado.
/// Convierte [ReporteItem] a formato visual usando los snapshots.
class ProductosReporteList extends StatelessWidget {
  const ProductosReporteList({
    super.key,
    required this.items,
    this.emptyMessage = 'Sin productos registrados',
  });

  /// Items del reporte (con snapshots).
  final List<ReporteItem> items;

  /// Mensaje cuando no hay items.
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (items.isEmpty) {
      return Text(
        emptyMessage,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontStyle: FontStyle.italic,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((item) => _ReporteItemTile(item: item)).toList(),
    );
  }
}

class _ReporteItemTile extends StatelessWidget {
  const _ReporteItemTile({required this.item});

  final ReporteItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: GustaguaSpacing.sm),
      child: Row(
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 16,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: GustaguaSpacing.sm),
          Expanded(
            child: Text(
              item.nombreSnapshot ?? 'Producto #${item.itemId}',
              style: theme.textTheme.bodyMedium,
            ),
          ),
          if (item.marcaSnapshot != null) ...[
            Text(
              item.marcaSnapshot!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: GustaguaSpacing.sm),
          ],
          if (item.cantidadUsada != null)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: GustaguaSpacing.sm,
                vertical: GustaguaSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: GustaguaColors.primaryCyan.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '${item.cantidadUsada!.toStringAsFixed(1)}',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: GustaguaColors.primaryCyan,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
