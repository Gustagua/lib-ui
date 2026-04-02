// lib/src/widgets/medicion_input.dart
//
// Widget genérico para entrada de mediciones con visualización de estado

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/colors.dart';
import '../theme/spacing.dart';

/// Configuración de rangos para una medición (compatible con gustagua_core).
///
/// Permite definir límites para cada nivel de estado.
class MedicionRangosConfig {
  const MedicionRangosConfig({
    this.valorMin,
    this.valorMax,
    this.rangoCriticoBajo,
    this.rangoWarningBajo,
    this.rangoIdealMin,
    this.rangoIdealMax,
    this.rangoWarningAlto,
    this.rangoCriticoAlto,
  });

  final double? valorMin;
  final double? valorMax;
  final double? rangoCriticoBajo;
  final double? rangoWarningBajo;
  final double? rangoIdealMin;
  final double? rangoIdealMax;
  final double? rangoWarningAlto;
  final double? rangoCriticoAlto;

  bool get hasRangos =>
      rangoCriticoBajo != null ||
      rangoWarningBajo != null ||
      rangoIdealMin != null ||
      rangoIdealMax != null ||
      rangoWarningAlto != null ||
      rangoCriticoAlto != null;
}

/// Estados posibles de una medición.
enum MedicionEstadoUI {
  sinDato,
  criticoBajo,
  warningBajo,
  ideal,
  warningAlto,
  criticoAlto,
  sinRango,
}

/// Utilidades para calcular y visualizar estados de mediciones.
class MedicionEstadoUIUtils {
  MedicionEstadoUIUtils._();

  /// Calcula el estado de una medición basado en rangos configurados.
  static MedicionEstadoUI calcularEstado(
    double? valor,
    MedicionRangosConfig rangos,
  ) {
    if (valor == null) return MedicionEstadoUI.sinDato;
    if (!rangos.hasRangos) return MedicionEstadoUI.sinRango;

    // Crítico bajo
    if (rangos.rangoCriticoBajo != null && valor < rangos.rangoCriticoBajo!) {
      return MedicionEstadoUI.criticoBajo;
    }

    // Crítico alto
    if (rangos.rangoCriticoAlto != null && valor > rangos.rangoCriticoAlto!) {
      return MedicionEstadoUI.criticoAlto;
    }

    // Warning bajo
    if (rangos.rangoWarningBajo != null && valor < rangos.rangoWarningBajo!) {
      return MedicionEstadoUI.warningBajo;
    }

    // Warning alto
    if (rangos.rangoWarningAlto != null && valor > rangos.rangoWarningAlto!) {
      return MedicionEstadoUI.warningAlto;
    }

    // Ideal (si está en rango)
    if (rangos.rangoIdealMin != null && rangos.rangoIdealMax != null) {
      if (valor >= rangos.rangoIdealMin! && valor <= rangos.rangoIdealMax!) {
        return MedicionEstadoUI.ideal;
      }
      // Entre warning e ideal
      if (valor < rangos.rangoIdealMin!) return MedicionEstadoUI.warningBajo;
      if (valor > rangos.rangoIdealMax!) return MedicionEstadoUI.warningAlto;
    }

    return MedicionEstadoUI.sinRango;
  }

  /// Obtiene el color asociado a un estado.
  static Color colorFromEstado(MedicionEstadoUI estado) {
    return switch (estado) {
      MedicionEstadoUI.sinDato => Colors.grey,
      MedicionEstadoUI.criticoBajo => GustaguaColors.estadoMuyMalo,
      MedicionEstadoUI.criticoAlto => GustaguaColors.estadoMuyMalo,
      MedicionEstadoUI.warningBajo => GustaguaColors.estadoMalo,
      MedicionEstadoUI.warningAlto => GustaguaColors.estadoMalo,
      MedicionEstadoUI.ideal => GustaguaColors.estadoBueno,
      MedicionEstadoUI.sinRango => Colors.grey.shade600,
    };
  }

  /// Obtiene el ícono asociado a un estado.
  static IconData iconFromEstado(MedicionEstadoUI estado) {
    return switch (estado) {
      MedicionEstadoUI.sinDato => Icons.remove_circle_outline,
      MedicionEstadoUI.criticoBajo => Icons.arrow_downward,
      MedicionEstadoUI.criticoAlto => Icons.arrow_upward,
      MedicionEstadoUI.warningBajo => Icons.trending_down,
      MedicionEstadoUI.warningAlto => Icons.trending_up,
      MedicionEstadoUI.ideal => Icons.check_circle,
      MedicionEstadoUI.sinRango => Icons.help_outline,
    };
  }

  /// Obtiene texto descriptivo del estado.
  static String textoFromEstado(MedicionEstadoUI estado) {
    return switch (estado) {
      MedicionEstadoUI.sinDato => 'Sin dato',
      MedicionEstadoUI.criticoBajo => 'Crítico (bajo)',
      MedicionEstadoUI.criticoAlto => 'Crítico (alto)',
      MedicionEstadoUI.warningBajo => 'Atención (bajo)',
      MedicionEstadoUI.warningAlto => 'Atención (alto)',
      MedicionEstadoUI.ideal => 'Ideal',
      MedicionEstadoUI.sinRango => 'Sin rango',
    };
  }
}

/// Widget para entrada de medición numérica con visualización de estado.
///
/// Muestra un campo de texto con indicador de color basado en rangos.
class MedicionNumericaInput extends StatelessWidget {
  const MedicionNumericaInput({
    super.key,
    required this.label,
    this.valor,
    this.onChanged,
    this.rangos,
    this.unidad,
    this.icono,
    this.helperText,
    this.enabled = true,
    this.showStateIndicator = true,
  });

  final String label;
  final double? valor;
  final ValueChanged<double?>? onChanged;
  final MedicionRangosConfig? rangos;
  final String? unidad;
  final IconData? icono;
  final String? helperText;
  final bool enabled;
  final bool showStateIndicator;

  MedicionEstadoUI get _estado {
    if (valor == null || rangos == null) return MedicionEstadoUI.sinDato;
    return MedicionEstadoUIUtils.calcularEstado(valor, rangos!);
  }

  Color get _estadoColor => MedicionEstadoUIUtils.colorFromEstado(_estado);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = TextEditingController(text: valor?.toString() ?? '');
    controller.selection = TextSelection.fromPosition(
      TextPosition(offset: controller.text.length),
    );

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
                if (icono != null) ...[
                  Icon(
                    icono,
                    size: 20,
                    color: showStateIndicator && valor != null
                        ? _estadoColor
                        : theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(
                    label,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (unidad != null)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(unidad!, style: theme.textTheme.labelSmall),
                  ),
                if (showStateIndicator && valor != null) ...[
                  const SizedBox(width: 8),
                  _EstadoIndicator(color: _estadoColor),
                ],
              ],
            ),
            const SizedBox(height: GustaguaSpacing.sm),
            // Input
            TextFormField(
              controller: controller,
              enabled: enabled,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                DecimalInputFormatter(),
              ],
              decoration: InputDecoration(
                hintText: _getHintText(),
                helperText: helperText,
                helperMaxLines: 2,
                border: const OutlineInputBorder(),
                prefixIcon: Icon(
                  icono ?? Icons.straighten,
                  color: valor != null ? _estadoColor : null,
                ),
                suffixText: unidad,
              ),
              onChanged: (text) {
                final normalized = text.replaceAll(',', '.');
                final parsed = double.tryParse(normalized);
                onChanged?.call(parsed);
              },
            ),
          ],
        ),
      ),
    );
  }

  String _getHintText() {
    if (rangos == null) return 'Valor';
    final min = rangos!.valorMin;
    final max = rangos!.valorMax;
    if (min != null && max != null) {
      return '$min - $max';
    }
    return 'Valor';
  }
}

/// Widget para entrada de medición con opciones enum (chips seleccionables).
///
/// Soporta escalas de 5 niveles con colores semánticos.
class MedicionEnumInput extends StatelessWidget {
  const MedicionEnumInput({
    super.key,
    required this.label,
    required this.opciones,
    this.valorSeleccionado,
    this.onChanged,
    this.icono,
    this.enabled = true,
    this.showStateIndicator = true,
  });

  final String label;
  final List<String> opciones;
  final String? valorSeleccionado;
  final ValueChanged<String?>? onChanged;
  final IconData? icono;
  final bool enabled;
  final bool showStateIndicator;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedIndex = valorSeleccionado != null
        ? opciones.indexOf(valorSeleccionado!)
        : -1;
    final selectedColor = selectedIndex >= 0
        ? _getColorForIndex(selectedIndex, opciones.length)
        : null;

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
                if (icono != null) ...[
                  Icon(
                    icono,
                    size: 20,
                    color: selectedColor ?? theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(
                    label,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (showStateIndicator && selectedColor != null) ...[
                  const SizedBox(width: 8),
                  _EstadoIndicator(color: selectedColor),
                ],
              ],
            ),
            const SizedBox(height: GustaguaSpacing.sm),
            // Chips
            Wrap(
              spacing: GustaguaSpacing.xs,
              runSpacing: GustaguaSpacing.xs,
              children: opciones.asMap().entries.map((entry) {
                final index = entry.key;
                final valor = entry.value;
                final isSelected = valorSeleccionado == valor;
                final color = _getColorForIndex(index, opciones.length);

                return ChoiceChip(
                  label: Text(_formatLabel(valor)),
                  selected: isSelected,
                  onSelected: enabled
                      ? (_) => onChanged?.call(isSelected ? null : valor)
                      : null,
                  selectedColor: color.withValues(alpha: 0.3),
                  labelStyle: TextStyle(
                    color: isSelected
                        ? color
                        : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                  side: BorderSide(
                    color: isSelected ? color : theme.colorScheme.outline,
                    width: isSelected ? 2 : 1,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Color _getColorForIndex(int index, int total) {
    if (total <= 1) return GustaguaColors.primaryCyan;
    final ratio = index / (total - 1);
    // Gradiente de rojo a verde
    if (ratio <= 0.2) return GustaguaColors.estadoMuyMalo;
    if (ratio <= 0.4) return GustaguaColors.estadoMalo;
    if (ratio <= 0.6) return GustaguaColors.estadoRegular;
    if (ratio <= 0.8) return GustaguaColors.estadoBueno;
    return GustaguaColors.estadoExcelente;
  }

  String _formatLabel(String value) {
    // Convertir snake_case a Title Case
    return value
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) => word.isNotEmpty
            ? '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}'
            : '')
        .join(' ');
  }
}

/// Formateador para entradas decimales compatibles con Supabase.
///
/// - Convierte comas a puntos (teclados español/europeo)
/// - Impide múltiples puntos decimales (ej. 0.0.0)
/// - Limita a [decimalPlaces] decimales (por defecto 2)
class DecimalInputFormatter extends TextInputFormatter {
  DecimalInputFormatter({this.decimalPlaces = 2});

  final int decimalPlaces;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Reemplazar coma por punto
    var text = newValue.text.replaceAll(',', '.');

    // Si ya hay un punto y se intenta agregar otro, rechazar
    if ('.'.allMatches(text).length > 1) {
      return oldValue;
    }

    // Validar formato: dígitos opcionales, un punto opcional, hasta N decimales
    final regex = RegExp('^\\d*\\.?\\d{0,$decimalPlaces}\$');
    if (!regex.hasMatch(text)) {
      return oldValue;
    }

    // Calcular posición del cursor tras reemplazo de coma→punto
    var offset = newValue.selection.baseOffset;
    final commasBefore = newValue.text.substring(0, offset).split(',').length - 1;
    if (commasBefore > 0) {
      // Mantener la misma posición lógica
      offset = offset.clamp(0, text.length);
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: offset.clamp(0, text.length)),
    );
  }
}

/// Indicador circular de estado con color y sombra.
class _EstadoIndicator extends StatelessWidget {
  const _EstadoIndicator({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.4),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }
}

/// Widget público de indicador de estado (para uso externo).
class EstadoIndicator extends StatelessWidget {
  const EstadoIndicator({
    super.key,
    required this.color,
    this.size = 12,
  });

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.4),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }
}
