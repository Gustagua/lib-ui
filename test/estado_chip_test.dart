import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gustagua_ui/gustagua_ui.dart';

Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  group('EstadoChip (dropdown)', () {
    testWidgets('muestra el estado recibido', (tester) async {
      await tester.pumpWidget(
        _app(const EstadoChip(estado: 3, useDropdown: true)),
      );
      expect(find.text('Bueno'), findsOneWidget);
    });

    testWidgets('sin estado muestra la ayuda', (tester) async {
      await tester.pumpWidget(_app(const EstadoChip(useDropdown: true)));
      expect(find.text('Seleccione el estado'), findsOneWidget);
    });

    testWidgets('sigue el cambio de estado que hace el padre', (tester) async {
      await tester.pumpWidget(
        _app(const EstadoChip(estado: 0, useDropdown: true)),
      );
      expect(find.text('Muy malo'), findsOneWidget);

      await tester.pumpWidget(
        _app(const EstadoChip(estado: 4, useDropdown: true)),
      );
      expect(find.text('Excelente'), findsOneWidget);
      expect(find.text('Muy malo'), findsNothing);
    });

    testWidgets('al elegir una opción avisa por onChanged', (tester) async {
      int? elegido;
      await tester.pumpWidget(
        _app(
          EstadoChip(
            useDropdown: true,
            onChanged: (valor) => elegido = valor,
          ),
        ),
      );
      await tester.tap(find.byType(DropdownButtonFormField<int>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Regular').last);
      await tester.pumpAndSettle();
      expect(elegido, 2);
    });
  });

  testWidgets('EstadoChip como chip muestra la etiqueta', (tester) async {
    await tester.pumpWidget(_app(const EstadoChip(estado: 1)));
    expect(find.text('Malo'), findsOneWidget);
  });
}
