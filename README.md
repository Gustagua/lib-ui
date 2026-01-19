# gustagua_ui

Design System y componentes UI compartidos para todas las aplicaciones Gustagua.

## Instalación

El paquete ya está incluido como dependencia local en todas las apps del monorepo.

```yaml
# pubspec.yaml de tu app
dependencies:
  gustagua_ui:
    path: ../../../packages/ui  # ajustar según ubicación
```

Luego ejecutar:
```bash
melos bootstrap
```

## Uso

```dart
import 'package:gustagua_ui/gustagua_ui.dart';
```

---

## 🎨 Theme

### Configuración de MaterialApp

```dart
MaterialApp(
  theme: GustaguaTheme.light,
  darkTheme: GustaguaTheme.dark,
  themeMode: ThemeMode.system,  // o .light / .dark
  // ...
);
```

### Temas disponibles

| Tema | Getter | Uso |
|------|--------|-----|
| Light | `GustaguaTheme.light` | Uso normal diurno |
| Dark | `GustaguaTheme.dark` | Uso nocturno |
| High Contrast Light | `GustaguaTheme.highContrastLight` | Luz solar intensa |
| High Contrast Dark | `GustaguaTheme.highContrastDark` | Alto contraste oscuro |

### Colores de marca

```dart
import 'package:gustagua_ui/gustagua_ui.dart';

// Colores principales
GustaguaColors.primaryCyan      // #00ACC1
GustaguaColors.primaryDarkCyan  // #00838F
GustaguaColors.accentBlue       // #0277BD
GustaguaColors.brandTeal        // #0EA5A6

// Estados (ej: piscina)
GustaguaColors.estadosColores   // [muyMalo, malo, regular, bueno, excelente]

// Semánticos
GustaguaColors.success
GustaguaColors.warning
GustaguaColors.error
GustaguaColors.info
```

### Spacing y Radius

```dart
// Espaciado (múltiplos de 4)
GustaguaSpacing.xs   // 4
GustaguaSpacing.sm   // 8
GustaguaSpacing.md   // 12
GustaguaSpacing.lg   // 16
GustaguaSpacing.xl   // 20
GustaguaSpacing.xxl  // 24

// Radius
GustaguaRadius.sm    // 8
GustaguaRadius.md    // 12
GustaguaRadius.lg    // 16
GustaguaRadius.full  // 999 (pill)
```

---

## 🧩 Widgets

### GustaguaLogo

Logo de marca con variantes.

```dart
// Logo completo (ícono + texto)
GustaguaLogo.full(size: 48)

// Solo marca/ícono
GustaguaLogo.mark(size: 32)

// Versión oscura forzada
GustaguaLogo(variant: LogoVariant.full, useDarkVersion: true)
```

### AdaptiveButton

Botón que se adapta al tema (alto contraste automático).

```dart
AdaptiveButton(
  text: 'Guardar',
  icon: Icons.save,
  onPressed: () {},
  type: AdaptiveButtonType.primary,  // primary, secondary, outline, text
  isLoading: false,
  width: 200,
)
```

### AdaptiveCard

Card que ajusta bordes/elevación según el tema.

```dart
AdaptiveCard(
  onTap: () {},
  padding: EdgeInsets.all(16),
  margin: EdgeInsets.all(8),
  child: Text('Contenido'),
)
```

### EstadoChip / EstadoSelector

Para mostrar/seleccionar estados con colores semánticos.

```dart
// Chip de solo lectura
EstadoChip(estado: 3)  // "Bueno" en verde

// Dropdown
EstadoChip(
  estado: currentEstado,
  useDropdown: true,
  onChanged: (val) => setState(() => currentEstado = val),
)

// Selector con chips
EstadoSelector(
  estado: currentEstado,
  label: 'Estado de la piscina:',
  onChanged: (val) => setState(() => currentEstado = val),
)
```

### ActiveFiltersBar

Barra de filtros activos con chips removibles.

```dart
ActiveFiltersBar(
  activeFilters: [
    ActiveFilterItem(id: '1', label: 'Hotel A', icon: Icons.hotel),
    ActiveFilterItem(id: '2', label: 'Pendiente', icon: Icons.pending),
  ],
  onRemoveFilter: (filter) => removeFilter(filter.id),
  onClearAll: () => clearAllFilters(),
)
```

### SortButton

Botón para ordenamiento con modal de opciones.

```dart
SortButton<MySortOption>(
  currentSort: currentSort,
  options: [
    SortOption(value: MySortOption.dateAsc, label: 'Fecha (antigua)', shortLabel: 'Fecha', icon: Icons.arrow_upward, isAscending: true),
    SortOption(value: MySortOption.dateDesc, label: 'Fecha (reciente)', shortLabel: 'Fecha', icon: Icons.arrow_downward, isAscending: false),
  ],
  onSortChanged: (option) => setState(() => currentSort = option),
)
```

### ImageCarousel

Carrusel de imágenes con navegación y paginación.

```dart
// Desde URLs
ImageCarousel.fromUrls(
  imageUrls: ['https://...', 'https://...'],
  height: 200,
  onImageTap: (index) => openFullscreen(index),
)

// Desde ImageProviders
ImageCarousel(
  images: [AssetImage('...'), NetworkImage('...')],
  height: 200,
)
```

### LoadingIndicator

Indicadores de carga consistentes.

```dart
// Normal
LoadingIndicator()

// Con mensaje
LoadingIndicator(message: 'Cargando datos...')

// Variantes de tamaño
LoadingIndicator.small()
LoadingIndicator.large()

// Overlay sobre contenido
LoadingOverlay(
  isLoading: isLoading,
  message: 'Guardando...',
  child: MyContent(),
)
```

### EmptyState

Estados vacíos con ícono, mensaje y acción opcional.

```dart
// Genérico
EmptyState(
  icon: Icons.inbox,
  title: 'Sin datos',
  subtitle: 'No hay registros disponibles',
  actionLabel: 'Crear nuevo',
  onAction: () => createNew(),
)

// Presets
EmptyState.noResults(subtitle: 'Intenta con otros filtros')
EmptyState.noConnection(onAction: () => retry())
EmptyState.empty()
```

---

## 📁 Assets

### Logos de marca

Ubicados en `assets/brand/`:

| Archivo | Uso |
|---------|-----|
| `logo_light.png` | Logo completo para fondo claro |
| `logo_dark.png` | Logo completo para fondo oscuro |
| `mark_light.png` | Solo marca para fondo claro |
| `mark_dark.png` | Solo marca para fondo oscuro |

Para usar directamente:
```dart
Image.asset('packages/gustagua_ui/assets/brand/logo_light.png')
```

O preferiblemente usar el widget `GustaguaLogo`.

---

## Estructura del paquete

```
packages/ui/
├── pubspec.yaml
├── README.md
├── assets/
│   └── brand/
│       ├── logo_dark.png
│       ├── logo_light.png
│       ├── mark_dark.png
│       └── mark_light.png
└── lib/
    ├── gustagua_ui.dart           # Entry point
    └── src/
        ├── theme/
        │   ├── theme.dart          # Barrel export
        │   ├── colors.dart         # Paleta de colores
        │   ├── spacing.dart        # Tokens de spacing/radius
        │   └── gustagua_theme.dart # ThemeData variants
        └── widgets/
            ├── widgets.dart        # Barrel export
            ├── adaptive_button.dart
            ├── adaptive_card.dart
            ├── active_filters_bar.dart
            ├── empty_state.dart
            ├── estado_chip.dart
            ├── gustagua_logo.dart
            ├── image_carousel.dart
            ├── loading_indicator.dart
            └── sort_button.dart
```
