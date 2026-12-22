import 'package:flutter_test/flutter_test.dart';
import 'package:gustagua_ui/gustagua_ui.dart';

void main() {
  test('el paquete gustagua_ui se importa y expone el tema', () {
    expect(GustaguaTheme.light, isNotNull);
  });
}
