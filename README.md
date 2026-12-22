# lib-ui

Design System compartido: temas, colores, tipografía y widgets reutilizables

**Estado: migrado desde el monorepo `gustagua`** — repo creado según la nomenclatura de [ADR-001](https://github.com/Gustagua/docs-organizacion/blob/main/docs/decisiones/ADR-001-multi-repo-capa-usuario-plataforma.md); el código y su historial vienen del monorepo original.

## Contexto

Parte del sistema [Gustagua](https://github.com/Gustagua). La arquitectura, los flujos y las decisiones viven en la [documentación de la organización](https://github.com/Gustagua/docs-organizacion).

- Antes: `packages/ui`. Depende de [`lib-core`](https://github.com/Gustagua/lib-core) por git. Lo usan todos los `front-*`.
- Stack: Flutter (paquete `gustagua_ui`).

## Solo presentación

Aquí vive **solo presentación**: temas, assets de marca y widgets sin reglas de negocio ni acceso a datos. Si un widget necesita saber *qué* mostrar, recibe los datos por parámetro.

## Desarrollo (Docker)

Todo corre en Docker; no hace falta Flutter en el host. La imagen (`lib-ui-dev:latest`) usa la misma versión de Flutter que las apps (3.35.7). La fuente única es `.flutter-version`: `bin/check.sh` falla si no coincide con la imagen de `dockerfile.dev`, con `environment.flutter` de `pubspec.yaml` o con el Flutter instalado. Subir la versión es cambiar todo a la vez.

```sh
docker compose -f compose.dev.yml build            # solo cuando cambia dockerfile.dev
docker compose -f compose.dev.yml run --rm flutter ./bin/check.sh   # pub get + análisis + tests
```

`bin/check.sh` corre `flutter analyze` estricto sobre `lib/` y `test/` (cualquier aviso, también `info`, frena el check; reglas en `analysis_options.yaml`) y `flutter test`. No hay baseline tolerado. En cada PR a `develop`, `staging` y `production` corre el mismo `bin/check.sh` en CI (`.forgejo/workflows/ci.yml`, check `ci / check (pull_request)`). Skills de dominio y su procedencia: `.claude/skills/PROCEDENCIA.md`.

## Libs compartidas: de dónde se resuelven

`gustagua_ui` depende de `gustagua_core` y se declara en `pubspec.yaml` con `url: https://github.com/Gustagua/lib-core.git` y `ref: vX.Y.Z`. La URL **se queda en GitHub** a propósito: es la única que ven todos los consumidores (Docker local, Actions de deploy y Codemagic); la forja corre en `localhost` y esos pipelines no la alcanzan. Las apps resuelven `gustagua_ui` por la misma vía (`https://github.com/Gustagua/lib-ui.git`, tag `vX.Y.Z`).

**En desarrollo y CI las libs se resuelven desde la copia local de la forja.** El servicio `flutter` de `compose.dev.yml` y el job de CI montan `/datos/gustagua-libs` en `/gustagua-libs` (solo lectura, sin tokens; la mantiene infra y se actualiza cada minuto) y apuntan `GIT_CONFIG_SYSTEM` a su `gitconfig`, que reescribe `https://github.com/Gustagua/lib-core` y `lib-ui` a esa copia. Los `pubspec.yaml` no cambian. En local se puede usar otra carpeta con `GUSTAGUA_LIBS=<ruta>`; si la carpeta no tiene el `gitconfig`, git va a GitHub.

GitHub es de solo lectura: **nadie empuja a mano** (ni personas ni agentes), y **se actualiza recién al pasar a producción** (Cristian, 22/12/2026, [lib-ui#19](http://localhost:3000/Gustagua/lib-ui/issues/19)). Lo que compila sin la copia local (Codemagic y los deploys en Actions) sigue resolviendo contra GitHub, así que necesita los tags allá. Orden para subir una lib:

1. Mergear el cambio en la lib (en la forja) y crear el tag `vX.Y.Z` (`lib-core` primero, después `lib-ui`).
2. Comprobar que el tag ya está en la copia local: `git -C /datos/gustagua-libs/lib-core.git tag -l vX.Y.Z`.
3. Recién entonces subir el `ref` en el `pubspec.yaml` del consumidor y correr `flutter pub get` en Docker.
4. Antes de un release que compile contra GitHub, comprobar que el tag está allá: `git ls-remote --tags https://github.com/Gustagua/lib-core.git vX.Y.Z`.

En `lib-ui` el `pubspec.lock` no se versiona (es un paquete), así que no hay lock que actualizar. Si algún día la URL pasa a la forja, es una decisión de Cristian (deploys y espejo) y un cambio coordinado en todos los consumidores.

## Releases

Las apps consumen `lib-ui` por git con tag (`ref: vX.Y.Z`), así que cada versión que llega a una app es un tag. Semver: antes de `1.0.0`, un cambio incompatible sube la menor (`0.x.0`) y uno compatible, el parche; desde `1.0.0`, la mayor.

1. En el PR del cambio, agregá la entrada en `CHANGELOG.md` (`## [X.Y.Z]`, con Agregado / Cambiado / Eliminado) y subí `version` en `pubspec.yaml`. `bin/check.sh` falla si la versión del pubspec no tiene su entrada.
2. Mergeá a `develop` (el check de CI tiene que estar verde).
3. Con `develop` ya mergeado, en el commit del merge: `git tag vX.Y.Z <sha>` y `git push origin vX.Y.Z`. El tag solo se crea cuando un issue lo pide (no se hace en cada PR); al tagear, el título de la entrada del changelog pasa de «pendiente de tag» a la fecha.
4. Comprobá que el tag está en la copia local (ver «Libs compartidas») y subí el `ref` en las apps, en cascada: `lib-core` → `lib-ui` → apps. Un cambio acá no llega a una app hasta que se actualiza su `ref`. Si `lib-core` subió de versión, subí también el `ref` de `gustagua_core` en el `pubspec.yaml` de `lib-ui` antes de tagear.

## Licencia

Uso propio — todos los derechos reservados. Ver [LICENSE](./LICENSE).
