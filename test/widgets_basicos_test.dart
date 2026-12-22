import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gustagua_ui/gustagua_ui.dart';

Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  group('EmptyState', () {
    testWidgets('muestra ícono y título', (tester) async {
      await tester.pumpWidget(
        _app(const EmptyState(icon: Icons.inbox, title: 'Nada por acá')),
      );
      expect(find.text('Nada por acá'), findsOneWidget);
      expect(find.byIcon(Icons.inbox), findsOneWidget);
      expect(find.byType(ElevatedButton), findsNothing);
    });

    testWidgets('sin onAction no dibuja el botón aunque haya etiqueta', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(const EmptyState.empty(actionLabel: 'Crear')),
      );
      expect(find.text('Crear'), findsNothing);
    });

    testWidgets('la acción avisa por onAction', (tester) async {
      var toques = 0;
      await tester.pumpWidget(
        _app(
          EmptyState.noResults(
            subtitle: 'Probá otro filtro',
            actionLabel: 'Limpiar',
            onAction: () => toques++,
          ),
        ),
      );
      expect(find.text('Sin resultados'), findsOneWidget);
      expect(find.text('Probá otro filtro'), findsOneWidget);
      await tester.tap(find.text('Limpiar'));
      expect(toques, 1);
    });

    testWidgets('noConnection trae mensaje y reintento por defecto', (
      tester,
    ) async {
      var reintentos = 0;
      await tester.pumpWidget(
        _app(EmptyState.noConnection(onAction: () => reintentos++)),
      );
      expect(find.text('Sin conexión'), findsOneWidget);
      await tester.tap(find.text('Reintentar'));
      expect(reintentos, 1);
    });
  });

  group('LoadingIndicator y LoadingOverlay', () {
    testWidgets('sin mensaje solo dibuja el indicador', (tester) async {
      await tester.pumpWidget(_app(const LoadingIndicator()));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.byType(Text), findsNothing);
    });

    testWidgets('con mensaje lo muestra junto al indicador', (tester) async {
      await tester.pumpWidget(
        _app(const LoadingIndicator.large(message: 'Cargando reportes')),
      );
      expect(find.text('Cargando reportes'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('el overlay solo cubre el contenido mientras carga', (
      tester,
    ) async {
      Widget overlay({required bool isLoading}) => _app(
            LoadingOverlay(
              isLoading: isLoading,
              message: 'Guardando',
              child: const SizedBox.expand(child: Text('contenido')),
            ),
          );

      await tester.pumpWidget(overlay(isLoading: false));
      expect(find.text('contenido'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);

      await tester.pumpWidget(overlay(isLoading: true));
      expect(find.text('contenido'), findsOneWidget);
      expect(find.text('Guardando'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });

  group('AdaptiveButton', () {
    testWidgets('cada tipo usa su botón de Material', (tester) async {
      const tipos = <AdaptiveButtonType, Type>{
        AdaptiveButtonType.primary: ElevatedButton,
        AdaptiveButtonType.secondary: FilledButton,
        AdaptiveButtonType.outline: OutlinedButton,
        AdaptiveButtonType.text: TextButton,
      };
      for (final entry in tipos.entries) {
        await tester.pumpWidget(
          _app(
            AdaptiveButton(text: 'Aceptar', type: entry.key, onPressed: () {}),
          ),
        );
        expect(
          find.byType(entry.value),
          findsOneWidget,
          reason: '${entry.key}',
        );
        expect(find.text('Aceptar'), findsOneWidget);
      }
    });

    testWidgets('el toque avisa por onPressed y muestra el ícono', (
      tester,
    ) async {
      var toques = 0;
      await tester.pumpWidget(
        _app(
          AdaptiveButton(
            text: 'Guardar',
            icon: Icons.save,
            onPressed: () => toques++,
          ),
        ),
      );
      expect(find.byIcon(Icons.save), findsOneWidget);
      await tester.tap(find.text('Guardar'));
      expect(toques, 1);
    });

    testWidgets('sin onPressed queda deshabilitado', (tester) async {
      await tester.pumpWidget(_app(const AdaptiveButton(text: 'Guardar')));
      final boton = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(boton.onPressed, isNull);
    });

    testWidgets(
      'cargando muestra el indicador, oculta el texto y no responde',
      (tester) async {
        var toques = 0;
        await tester.pumpWidget(
          _app(
            AdaptiveButton(
              text: 'Guardar',
              isLoading: true,
              onPressed: () => toques++,
            ),
          ),
        );
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        expect(find.text('Guardar'), findsNothing);
        await tester.tap(find.byType(ElevatedButton), warnIfMissed: false);
        expect(toques, 0);
      },
    );
  });

  group('AdaptiveCard', () {
    testWidgets('muestra el contenido y avisa por onTap', (tester) async {
      var toques = 0;
      await tester.pumpWidget(
        _app(
          AdaptiveCard(
            onTap: () => toques++,
            child: const Text('Piscina Norte'),
          ),
        ),
      );
      expect(find.text('Piscina Norte'), findsOneWidget);
      await tester.tap(find.text('Piscina Norte'));
      expect(toques, 1);
    });

    testWidgets('respeta el color y el padding recibidos', (tester) async {
      await tester.pumpWidget(
        _app(
          const AdaptiveCard(
            color: Colors.amber,
            padding: EdgeInsets.all(3),
            child: Text('x'),
          ),
        ),
      );
      final material = tester.widget<Material>(
        find
            .descendant(
              of: find.byType(AdaptiveCard),
              matching: find.byType(Material),
            )
            .first,
      );
      expect(material.color, Colors.amber);
      final padding = tester.widget<Container>(
        find
            .ancestor(of: find.text('x'), matching: find.byType(Container))
            .first,
      );
      expect(padding.padding, const EdgeInsets.all(3));
    });
  });
}
