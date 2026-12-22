// Contraste AA (WCAG 2.1, 1.4.3): 4,5:1 mínimo para texto normal.
// Se mide sobre lo que Flutter dibuja de verdad (fondo del Material y color
// resuelto del texto), no sobre constantes, así un cambio de tema que rompa el
// contraste hace fallar el test.
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gustagua_ui/gustagua_ui.dart';

const double _minimoAA = 4.5;

double _canal(double c) =>
    c <= 0.03928 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();

double _luminancia(Color c) =>
    0.2126 * _canal(c.r) + 0.7152 * _canal(c.g) + 0.0722 * _canal(c.b);

/// Compone [fg] (con su alfa) sobre el fondo opaco [bg].
Color _componer(Color fg, Color bg) => Color.alphaBlend(fg, bg);

double _contraste(Color fg, Color bg) {
  final a = _luminancia(_componer(fg, bg));
  final b = _luminancia(bg);
  final claro = math.max(a, b);
  final oscuro = math.min(a, b);
  return (claro + 0.05) / (oscuro + 0.05);
}

final Map<String, ThemeData Function()> _temas = {
  'claro': () => GustaguaTheme.light,
  'oscuro': () => GustaguaTheme.dark,
  'alto contraste claro': () => GustaguaTheme.highContrastLight,
  'alto contraste oscuro': () => GustaguaTheme.highContrastDark,
};

/// Color de fondo (opaco) del primer [Material] que dibuja [superficie].
Color _fondoDe(WidgetTester tester, Finder superficie) {
  final material = tester.widget<Material>(
    find.descendant(of: superficie, matching: find.byType(Material)).first,
  );
  final color = material.color;
  expect(color, isNotNull, reason: 'la superficie no tiene color propio');
  return color!;
}

/// Color de texto resuelto del [Text] con [etiqueta] dentro de [ambito].
Color _colorDeTexto(WidgetTester tester, Finder ambito, String etiqueta) {
  final texto = find.descendant(of: ambito, matching: find.text(etiqueta));
  final estilo = DefaultTextStyle.of(tester.element(texto)).style;
  final propio = tester.widget<Text>(texto).style;
  final color = propio?.color ?? estilo.color;
  expect(color, isNotNull);
  return color!;
}

void main() {
  group('EmptyState: subtítulo sobre el fondo de la pantalla', () {
    for (final entrada in _temas.entries) {
      testWidgets('tema ${entrada.key}', (tester) async {
        final tema = entrada.value();
        await tester.pumpWidget(
          MaterialApp(
            theme: tema,
            home: const Scaffold(
              body: EmptyState.empty(subtitle: 'Todavía no hay nada acá'),
            ),
          ),
        );
        final fondo = tema.scaffoldBackgroundColor;
        final color = _colorDeTexto(
          tester,
          find.byType(EmptyState),
          'Todavía no hay nada acá',
        );
        expect(
          _contraste(color, fondo),
          greaterThanOrEqualTo(_minimoAA),
          reason: 'subtítulo de EmptyState en tema ${entrada.key}',
        );
      });
    }

    testWidgets('el texto de .noConnection también cumple (tema claro)',
        (tester) async {
      final tema = GustaguaTheme.light;
      await tester.pumpWidget(
        MaterialApp(
          theme: tema,
          home: Scaffold(body: EmptyState.noConnection(onAction: () {})),
        ),
      );
      final color = _colorDeTexto(
        tester,
        find.byType(EmptyState),
        'Verifica tu conexión a internet',
      );
      expect(
        _contraste(color, tema.scaffoldBackgroundColor),
        greaterThanOrEqualTo(_minimoAA),
      );
    });
  });

  group('Botones de texto del tema', () {
    for (final entrada in _temas.entries) {
      testWidgets('diálogo, tema ${entrada.key}', (tester) async {
        final tema = entrada.value();
        await tester.pumpWidget(
          MaterialApp(
            theme: tema,
            home: Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('¿Descartar?'),
                      actions: [
                        TextButton(
                          onPressed: () {},
                          child: const Text('No, volver'),
                        ),
                      ],
                    ),
                  ),
                  child: const Text('abrir'),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.text('abrir'));
        await tester.pumpAndSettle();

        final dialogo = find.byType(AlertDialog);
        final fondo = _fondoDe(tester, dialogo);
        final boton = find.descendant(
          of: dialogo,
          matching: find.byType(TextButton),
        );
        final color = _colorDeTexto(tester, boton, 'No, volver');
        expect(
          _contraste(color, fondo),
          greaterThanOrEqualTo(_minimoAA),
          reason: 'botón de diálogo en tema ${entrada.key}',
        );
      });

      testWidgets('bottom sheet (avisos), tema ${entrada.key}', (tester) async {
        final tema = entrada.value();
        await tester.pumpWidget(
          MaterialApp(
            theme: tema,
            home: Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () => showModalBottomSheet<void>(
                    context: context,
                    builder: (_) => Padding(
                      padding: const EdgeInsets.all(16),
                      child: TextButton(
                        onPressed: () {},
                        child: const Text('No, volver'),
                      ),
                    ),
                  ),
                  child: const Text('abrir'),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.text('abrir'));
        await tester.pumpAndSettle();

        final hoja = find.byType(BottomSheet);
        final fondo = _fondoDe(tester, hoja);
        final boton = find.descendant(
          of: hoja,
          matching: find.byType(TextButton),
        );
        final color = _colorDeTexto(tester, boton, 'No, volver');
        expect(
          _contraste(color, fondo),
          greaterThanOrEqualTo(_minimoAA),
          reason: 'botón de texto en bottom sheet, tema ${entrada.key}',
        );
      });

      testWidgets('sobre el fondo de la pantalla, tema ${entrada.key}',
          (tester) async {
        final tema = entrada.value();
        await tester.pumpWidget(
          MaterialApp(
            theme: tema,
            home: Scaffold(
              body: TextButton(onPressed: () {}, child: const Text('Ver')),
            ),
          ),
        );
        final color = _colorDeTexto(tester, find.byType(TextButton), 'Ver');
        expect(
          _contraste(color, tema.scaffoldBackgroundColor),
          greaterThanOrEqualTo(_minimoAA),
        );
      });
    }
  });
}
