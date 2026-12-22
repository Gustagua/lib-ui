# Procedencia de las skills de este repo

Son skills `dart-*` y `flutter-*` que publica el equipo de Flutter en [flutter/agent-plugins](https://github.com/flutter/agent-plugins) (upstream de las `dart-*`: [dart-lang/skills](https://github.com/dart-lang/skills)). Doc: [docs.flutter.dev/ai/agent-skills](https://docs.flutter.dev/ai/agent-skills). Se copiaron tal cual de `front-pileteria-pileteros-mobile` (mismo commit `e5558ea`), que ya las tiene documentadas.

| Skill | Fuente oficial | Commit / versión | Licencia |
|---|---|---|---|
| `dart-add-unit-test` | [flutter/agent-plugins](https://github.com/flutter/agent-plugins) · `skills/dart-add-unit-test` | `e5558ea` (2026-12-17), copiada el 2026-12-22 de `front-pileteria-pileteros-mobile` | BSD-3-Clause (The Flutter Authors) |
| `dart-fix-runtime-errors` | [flutter/agent-plugins](https://github.com/flutter/agent-plugins) · `skills/dart-fix-runtime-errors` | `e5558ea` (2026-12-17), copiada el 2026-12-22 de `front-pileteria-pileteros-mobile` | BSD-3-Clause (The Flutter Authors) |
| `dart-resolve-package-conflicts` | [flutter/agent-plugins](https://github.com/flutter/agent-plugins) · `skills/dart-resolve-package-conflicts` | `e5558ea` (2026-12-17), copiada el 2026-12-22 de `front-pileteria-pileteros-mobile` | BSD-3-Clause (The Flutter Authors) |
| `dart-run-static-analysis` | [flutter/agent-plugins](https://github.com/flutter/agent-plugins) · `skills/dart-run-static-analysis` | `e5558ea` (2026-12-17), copiada el 2026-12-22 de `front-pileteria-pileteros-mobile` | BSD-3-Clause (The Flutter Authors) |
| `dart-use-doc-examples` | [flutter/agent-plugins](https://github.com/flutter/agent-plugins) · `skills/dart-use-doc-examples` | `e5558ea` (2026-12-17), copiada el 2026-12-22 de `front-pileteria-pileteros-mobile` | BSD-3-Clause (The Flutter Authors) |
| `dart-use-pattern-matching` | [flutter/agent-plugins](https://github.com/flutter/agent-plugins) · `skills/dart-use-pattern-matching` | `e5558ea` (2026-12-17), copiada el 2026-12-22 de `front-pileteria-pileteros-mobile` | BSD-3-Clause (The Flutter Authors) |
| `dart-write-documentation` | [flutter/agent-plugins](https://github.com/flutter/agent-plugins) · `skills/dart-write-documentation` | `e5558ea` (2026-12-17), copiada el 2026-12-22 de `front-pileteria-pileteros-mobile` | BSD-3-Clause (The Flutter Authors) |
| `flutter-add-widget-preview` | [flutter/agent-plugins](https://github.com/flutter/agent-plugins) · `skills/flutter-add-widget-preview` | `e5558ea` (2026-12-17), copiada el 2026-12-22 de `front-pileteria-pileteros-mobile` | BSD-3-Clause (The Flutter Authors) |
| `flutter-add-widget-test` | [flutter/agent-plugins](https://github.com/flutter/agent-plugins) · `skills/flutter-add-widget-test` | `e5558ea` (2026-12-17), copiada el 2026-12-22 de `front-pileteria-pileteros-mobile` | BSD-3-Clause (The Flutter Authors) |
| `flutter-apply-architecture-best-practices` | [flutter/agent-plugins](https://github.com/flutter/agent-plugins) · `skills/flutter-apply-architecture-best-practices` | `e5558ea` (2026-12-17), copiada el 2026-12-22 de `front-pileteria-pileteros-mobile` | BSD-3-Clause (The Flutter Authors) |
| `flutter-build-responsive-layout` | [flutter/agent-plugins](https://github.com/flutter/agent-plugins) · `skills/flutter-build-responsive-layout` | `e5558ea` (2026-12-17), copiada el 2026-12-22 de `front-pileteria-pileteros-mobile` | BSD-3-Clause (The Flutter Authors) |
| `flutter-fix-layout-issues` | [flutter/agent-plugins](https://github.com/flutter/agent-plugins) · `skills/flutter-fix-layout-issues` | `e5558ea` (2026-12-17), copiada el 2026-12-22 de `front-pileteria-pileteros-mobile` | BSD-3-Clause (The Flutter Authors) |

## Por qué estas y no otras

- Este repo es un kit de UI Flutter (temas y widgets, con tests de widgets): se instalaron las guías de Dart de tests, análisis, paquetes, estilo y documentación, y las de Flutter de widgets (tests, previews, layout responsive, arreglo de layout, arquitectura).
- **No** se instalaron `flutter-setup-localization`, `flutter-setup-declarative-routing`, `flutter-add-integration-test` (no hay app, rutas ni i18n propios), ni `flutter-implement-json-serialization`/`flutter-use-http-package` (no hay datos ni red), ni `dart-generate-test-mocks`, `dart-collect-coverage`, `dart-migrate-to-checks-package`, `dart-use-path-package`, `dart-use-primary-constructors`, `dart-use-ffigen`, `dart-setup-ffi-assets`, `dart-build-cli-app`.
- **No** se agregó el `.mcp.json` del repo fuente (`dart-mcp-server`): corre con el binario `dart` del host y este repo se desarrolla 100 % en Docker.

## Cómo refrescarlas

```sh
git clone --depth 1 https://github.com/flutter/agent-plugins /tmp/agent-plugins
for s in $(ls .claude/skills | grep -E '^(dart|flutter)-'); do
  diff -rq /tmp/agent-plugins/skills/$s .claude/skills/$s --exclude=LICENSE
done
# con diffs: rm -rf .claude/skills/<s> && cp -r /tmp/agent-plugins/skills/<s> .claude/skills/<s> && cp /tmp/agent-plugins/LICENSE .claude/skills/<s>/
```
