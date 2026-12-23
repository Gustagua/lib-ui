# Changelog

Formato [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y versionado semántico
([semver](https://semver.org/lang/es/)). Antes de `1.0.0`, un cambio incompatible sube la
versión menor (`0.x.0`); desde `1.0.0`, la mayor. Cada versión publicada tiene su tag `vX.Y.Z`
(proceso en el README, «Releases»).

## [0.3.0] - pendiente de tag

### Cambiado
- `gustagua_core` sube de `ref: v0.3.0` a `v0.4.0` (lib-ui#21). Las apps reciben con él `argentinaDay`
  (día de calendario en hora de Argentina), y `TaskSchedule.fromTareaPiscina` pasa a tomar ese día de la
  última ejecución (ver el changelog de `lib-core`).
- En desarrollo y CI las libs se resuelven desde la copia local de la forja (PR #20).

## [0.2.0] - 2026-12-22

### Agregado
- Tokens `GustaguaColors.primaryTextCyan` y `GustaguaColors.highContrastSecondary` (PR #11 y #12).
- Tests de widgets básicos: `EmptyState`, `LoadingIndicator`, `LoadingOverlay`, `AdaptiveButton` y
  `AdaptiveCard`; además de los de `EstadoChip`, contraste AA y colores sin hardcodear (issue #4).
- CI de PR en Forgejo Actions (`.forgejo/workflows/ci.yml`, check `ci / check (pull_request)`), que corre `bin/check.sh`.
- Docker de desarrollo (`dockerfile.dev`, `compose.dev.yml`) y `bin/check.sh`, que también valida que
  la versión del `pubspec.yaml` tenga su entrada en este archivo (PR #7).

### Cambiado
- Flutter fijado en 3.35.7 (`.flutter-version`) (PR #10).
- Check estricto: `flutter analyze` sin avisos tolerados, `flutter_lints` 6 y las reglas
  `unawaited_futures` y `use_build_context_synchronously` (PR #13).
- Contraste AA: el subtítulo de `EmptyState` y los `TextButton` del tema claro (PR #11).
- Los colores de texto de botones de texto y el secundario de alto contraste salen de
  `GustaguaColors`, no de `Color(0x…)` sueltos (PR #12).
- `EstadoChip` (dropdown) usa `initialValue` en lugar de `value`, deprecado, y sigue el cambio de estado del padre.
- `gustagua_core` sube de `ref: v0.0.1` a `v0.3.0` (lib-ui#15). Las apps reciben con él `LoggerPort`,
  `TaskSchedule` y `supabase_flutter` `^2.13.0`; `EnvironmentConfig.serviceRoleKey` ya no existe (ver
  el changelog de `lib-core`).

## [0.1.0]

- Versión inicial migrada desde el monorepo (`packages/ui`).
