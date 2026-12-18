# lib-ui

Design System compartido: temas, colores, tipografía y widgets reutilizables

**Estado: migrado desde el monorepo `gustagua`** — repo creado según la nomenclatura de [ADR-001](https://github.com/Gustagua/docs-organizacion/blob/main/docs/decisiones/ADR-001-multi-repo-capa-usuario-plataforma.md); el código y su historial vienen del monorepo original.

## Contexto

Parte del sistema [Gustagua](https://github.com/Gustagua). La arquitectura, los flujos y las decisiones viven en la [documentación de la organización](https://github.com/Gustagua/docs-organizacion).

- Antes: `packages/ui`. Depende de [`lib-core`](https://github.com/Gustagua/lib-core) por git. Lo usan todos los `front-*`.
- Stack: Flutter (paquete `gustagua_ui`).

## Solo presentación

Aquí vive **solo presentación**: temas, assets de marca y widgets sin reglas de negocio ni acceso a datos. Si un widget necesita saber *qué* mostrar, recibe los datos por parámetro.

## Licencia

Uso propio — todos los derechos reservados. Ver [LICENSE](./LICENSE).
