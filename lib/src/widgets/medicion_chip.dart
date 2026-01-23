// lib/src/widgets/medicion_chip.dart
//
// Widget chip para mostrar mediciones con colores basados en rangos

import 'package:flutter/material.dart';

import 'medicion_input.dart';

/// Rangos predefinidos para mediciones comunes de piscinas.
class MedicionRangosPredefinidos {
  MedicionRangosPredefinidos._();

  /// Rangos para pH (ideal: 7.2-7.6)
  static const MedicionRangosConfig ph = MedicionRangosConfig(
    valorMin: 0,
    valorMax: 14,
    rangoCriticoBajo: 6.8,
    rangoWarningBajo: 7.0,
    rangoIdealMin: 7.2,
    rangoIdealMax: 7.6,
    rangoWarningAlto: 7.8,
    rangoCriticoAlto: 8.0,
  );

  /// Rangos para cloro en ppm (ideal: 1.0-3.0)
  static const MedicionRangosConfig cloro = MedicionRangosConfig(
    valorMin: 0,
    valorMax: 10,
    rangoCriticoBajo: 0.3,
    rangoWarningBajo: 0.5,
    rangoIdealMin: 1.0,
    rangoIdealMax: 3.0,
    rangoWarningAlto: 4.0,
    rangoCriticoAlto: 5.0,
  );

  /// Rangos para sal en ppm (ideal: 3000-3500)
  static const MedicionRangosConfig sal = MedicionRangosConfig(
    valorMin: 0,
    valorMax: 10000,
    rangoCriticoBajo: 2500,
    rangoWarningBajo: 2800,
    rangoIdealMin: 3000,
    rangoIdealMax: 3500,
    rangoWarningAlto: 4000,
    rangoCriticoAlto: 5000,
  );

  /// Rangos para temperatura en °C (ideal: 26-30)
  static const MedicionRangosConfig temperatura = MedicionRangosConfig(
    valorMin: 0,
    valorMax: 50,
    rangoCriticoBajo: 20,
    rangoWarningBajo: 24,
    rangoIdealMin: 26,
    rangoIdealMax: 30,
    rangoWarningAlto: 32,
    rangoCriticoAlto: 35,
  );
}

/// Tipo de medición para usar rangos predefinidos.
enum TipoMedicion {
  ph,
  cloro,
  sal,
  temperatura,
  otro,
}

extension TipoMedicionExt on TipoMedicion {
  /// Obtiene los rangos predefinidos para el tipo.
  MedicionRangosConfig get rangos {
    return switch (this) {
      TipoMedicion.ph => MedicionRangosPredefinidos.ph,
      TipoMedicion.cloro => MedicionRangosPredefinidos.cloro,
      TipoMedicion.sal => MedicionRangosPredefinidos.sal,
      TipoMedicion.temperatura => MedicionRangosPredefinidos.temperatura,
      TipoMedicion.otro => const MedicionRangosConfig(),
    };
  }

  /// Etiqueta por defecto.
  String get label {
    return switch (this) {
      TipoMedicion.ph => 'pH',
      TipoMedicion.cloro => 'Cloro',
      TipoMedicion.sal => 'Sal',
      TipoMedicion.temperatura => 'Temp',
      TipoMedicion.otro => '',
    };
  }

  /// Unidad por defecto.
  String get unidad {
    return switch (this) {
      TipoMedicion.ph => '',
      TipoMedicion.cloro => 'ppm',
      TipoMedicion.sal => 'ppm',
      TipoMedicion.temperatura => '°C',
      TipoMedicion.otro => '',
    };
  }
}

/// Chip compacto para mostrar una medición con color basado en rangos.
///
/// Ideal para listas de reportes donde se muestran múltiples mediciones.
///
/// Ejemplo:
/// ```dart
/// MedicionChip(
///   tipo: TipoMedicion.ph,
///   valor: 7.4,
/// )
/// // Muestra: "pH: 7.4" en verde (ideal)
///
/// MedicionChip(
///   tipo: TipoMedicion.cloro,
///   valor: 0.8,
/// )
/// // Muestra: "Cloro: 0.8 ppm" en amarillo/naranja (bajo)
/// ```
class MedicionChip extends StatelessWidget {
  const MedicionChip({
    super.key,
    required this.tipo,
    required this.valor,
    this.label,
    this.unidad,
    this.rangosOverride,
    this.showIcon = false,
    this.compact = true,
  });

  /// Tipo de medición (usa rangos predefinidos).
  final TipoMedicion tipo;

  /// Valor de la medición.
  final double? valor;

  /// Etiqueta personalizada (override del tipo).
  final String? label;

  /// Unidad personalizada (override del tipo).
  final String? unidad;

  /// Rangos personalizados (override de los predefinidos).
  final MedicionRangosConfig? rangosOverride;

  /// Si muestra ícono de estado.
  final bool showIcon;

  /// Si usa estilo compacto.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    if (valor == null) return const SizedBox.shrink();

    final rangos = rangosOverride ?? tipo.rangos;
    final estado = MedicionEstadoUIUtils.calcularEstado(valor, rangos);
    final color = MedicionEstadoUIUtils.colorFromEstado(estado);

    final displayLabel = label ?? tipo.label;
    final displayUnidad = unidad ?? tipo.unidad;
    final displayValue = _formatValue(valor!, tipo);

    final valueText = displayUnidad.isNotEmpty
        ? '$displayValue $displayUnidad'
        : displayValue;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 12,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(compact ? 8 : 12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showIcon) ...[
            Icon(
              MedicionEstadoUIUtils.iconFromEstado(estado),
              size: compact ? 14 : 16,
              color: color,
            ),
            SizedBox(width: compact ? 4 : 6),
          ],
          Text(
            '$displayLabel: $valueText',
            style: TextStyle(
              color: color,
              fontSize: compact ? 12 : 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _formatValue(double value, TipoMedicion tipo) {
    return switch (tipo) {
      TipoMedicion.ph => value.toStringAsFixed(1),
      TipoMedicion.cloro => value.toStringAsFixed(1),
      TipoMedicion.sal => value.toStringAsFixed(0),
      TipoMedicion.temperatura => value.toStringAsFixed(1),
      TipoMedicion.otro => value.toStringAsFixed(1),
    };
  }
}

/// Row de chips de mediciones para usar en cards de reportes.
///
/// Muestra automáticamente solo las mediciones con valor.
class MedicionesChipRow extends StatelessWidget {
  const MedicionesChipRow({
    super.key,
    this.ph,
    this.cloro,
    this.sal,
    this.temperatura,
    this.spacing = 8.0,
    this.showIcon = false,
  });

  /// Valor de pH.
  final double? ph;

  /// Valor de cloro en ppm.
  final double? cloro;

  /// Valor de sal en ppm.
  final int? sal;

  /// Valor de temperatura en °C.
  final double? temperatura;

  /// Espaciado entre chips.
  final double spacing;

  /// Si muestra íconos.
  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    final chips = <Widget>[];

    if (ph != null) {
      chips.add(MedicionChip(tipo: TipoMedicion.ph, valor: ph, showIcon: showIcon));
    }
    if (cloro != null) {
      chips.add(MedicionChip(tipo: TipoMedicion.cloro, valor: cloro, showIcon: showIcon));
    }
    if (sal != null) {
      chips.add(MedicionChip(tipo: TipoMedicion.sal, valor: sal!.toDouble(), showIcon: showIcon));
    }
    if (temperatura != null) {
      chips.add(MedicionChip(tipo: TipoMedicion.temperatura, valor: temperatura, showIcon: showIcon));
    }

    if (chips.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: spacing,
      runSpacing: spacing / 2,
      children: chips,
    );
  }
}
