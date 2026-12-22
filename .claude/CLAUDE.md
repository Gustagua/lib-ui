# lib-ui

Kit de UI compartido de Gustagua (paquete Flutter `gustagua_ui`): temas, colores, espaciados, assets de marca y widgets sin lógica de negocio. Depende de `lib-core` (`gustagua_core`) por git.

- **Sin app propia.** Se consume por git con tag `vX.Y.Z` (ADR-001); los `front-*` fijan el tag. Un cambio acá implica subir tag y subir el `ref` en las apps que lo usan. Un cambio incompatible exige versión mayor. No hay QA de vistas acá: lo hacen las apps al subir el ref.
- **Solo presentación:** los widgets reciben los datos por parámetro; nada de acceso a datos.
- **Stack:** Flutter 3.35.7 (misma versión que `front-pileteria-pileteros-mobile`), todo en Docker; no hace falta Flutter en el host.
- **Check** (pub get + `flutter analyze` + `flutter test`; análisis estricto: cualquier aviso frena el check, sin baseline):
  `docker compose -f compose.dev.yml run --rm flutter ./bin/check.sh`
  Con la cola de la PC: `docker-slot.sh lib-ui -- docker compose -f compose.dev.yml run --rm flutter ./bin/check.sh`. No uses `--build` salvo que cambies `dockerfile.dev`.
- **Skills de dominio** (Dart/Flutter oficiales) y su procedencia: `.claude/skills/PROCEDENCIA.md`.
- Ramas: `feature/*` → `develop` → `staging` → `production`. CI de PR en Forgejo (`.forgejo/workflows/ci.yml`, check `ci / check (pull_request)`, el mismo `bin/check.sh`). Release: CHANGELOG + tag (README, «Releases»).
