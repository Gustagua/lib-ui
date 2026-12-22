// Los colores `Color(0x…)` que estaban sueltos en el tema y en `GustaguaLogo`
// ahora salen de `GustaguaColors`. Estos tests fijan los valores de ANTES del
// refactor (literales en el test), así un cambio visible los hace fallar.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gustagua_ui/gustagua_ui.dart';

/// Bundle sin assets: obliga a `Image.asset` a caer en el fallback del logo.
class _BundleVacio extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async =>
      throw FlutterError('sin asset: $key');
}

/// Colores de fondo de los `Container` con `BoxDecoration` dentro del logo.
List<Color> _fondosDelLogo(WidgetTester tester) => tester
    .widgetList<Container>(
      find.descendant(
        of: find.byType(GustaguaLogo),
        matching: find.byType(Container),
      ),
    )
    .map((c) => c.decoration)
    .whereType<BoxDecoration>()
    .map((d) => d.color)
    .whereType<Color>()
    .toList();

Future<void> _montarLogo(
  WidgetTester tester, {
  required Brightness brillo,
  required Widget logo,
}) async {
  await tester.pumpWidget(
    DefaultAssetBundle(
      bundle: _BundleVacio(),
      child: MaterialApp(
        theme: brillo == Brightness.light
            ? GustaguaTheme.light
            : GustaguaTheme.dark,
        home: Scaffold(body: Center(child: logo)),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  group('GustaguaLogo (fallback sin asset)', () {
    const cianDeMarca = Color(0xFF00ACC1);

    for (final brillo in Brightness.values) {
      testWidgets('isotipo: fondo cian de marca en tema ${brillo.name}',
          (tester) async {
        await _montarLogo(
          tester,
          brillo: brillo,
          logo: const GustaguaLogo.mark(size: 80),
        );
        expect(_fondosDelLogo(tester), [cianDeMarca]);
      });

      testWidgets('logo completo: fondo cian de marca en tema ${brillo.name}',
          (tester) async {
        await _montarLogo(
          tester,
          brillo: brillo,
          logo: const GustaguaLogo.full(size: 80),
        );
        expect(_fondosDelLogo(tester), [cianDeMarca]);
      });
    }
  });

  group('Tema de alto contraste claro', () {
    test(
        'el secundario conserva su valor (0xFF004D5C) y sale de GustaguaColors',
        () {
      expect(
        GustaguaTheme.highContrastLight.colorScheme.secondary,
        const Color(0xFF004D5C),
      );
      expect(
        GustaguaTheme.highContrastLight.colorScheme.secondary,
        GustaguaColors.highContrastSecondary,
      );
    });

    test('los otros temas no cambian su secundario', () {
      expect(
          GustaguaTheme.light.colorScheme.secondary, GustaguaColors.accentBlue);
      expect(
          GustaguaTheme.dark.colorScheme.secondary, GustaguaColors.accentBlue);
      expect(
        GustaguaTheme.highContrastDark.colorScheme.secondary,
        GustaguaColors.primaryCyan,
      );
    });
  });
}
