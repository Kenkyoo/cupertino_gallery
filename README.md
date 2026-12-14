# Cupertino Gallery

[![Deploy](https://github.com/Kenkyoo/cupertino_gallery/actions/workflows/deploy.yml/badge.svg)](https://github.com/Kenkyoo/cupertino_gallery/actions/workflows/deploy.yml)

Galería interactiva de los componentes de **Cupertino** (el estilo iOS) en Flutter, construida a partir de un codelab y ampliada con funciones y diseño propios. Cada demo muestra el widget funcionando y permite ver su código fuente al instante.

**[Ver demo en vivo →](https://kenkyoo.github.io/cupertino_gallery/)**

<!-- Agrega aquí capturas de pantalla: -->
<!-- ![Galería en modo oscuro](docs/screenshot-dark.png) -->

## Características

- **21 componentes Cupertino** organizados por categorías (controles, selectores, diálogos y menús, feedback, listas y texto).
- **Búsqueda en vivo** para encontrar un widget por nombre.
- **Layout adaptativo:** en pantallas anchas muestra la lista a la izquierda y la demo a la derecha; en pantallas estrechas navega de pantalla en pantalla.
- **Vista de código:** el botón *Code* de cada demo abre un sheet con el código fuente real de esa página, con botón para copiarlo.
- **Tema Catppuccin:** paleta Mocha (oscuro) y Latte (claro) aplicada a fondos, barras y texto.
- **Color de acento configurable** con 7 opciones.
- **Ajustes persistentes:** modo oscuro, tamaño de texto y color de acento se guardan entre sesiones.

## Componentes incluidos

| Categoría | Widgets |
|---|---|
| Controles | Button, Checkbox, Radio, Search Text Field, Segmented Control, Sliding Segmented Control, Slider, Switch, Text Field |
| Selectores | Date Picker, Picker, Time Picker |
| Diálogos y menús | Action Sheet, Alert Dialog, Context Menu, Popup Surface, Sheet |
| Feedback | Activity Indicator |
| Listas y texto | List Tile, Scrollbar, Text Theme |

## Tecnologías

- [Flutter](https://flutter.dev) (canal **beta**, Dart `^3.14`)
- [`cupertino_ui`](https://pub.dev/packages/cupertino_ui) y [`material_ui`](https://pub.dev/packages/material_ui)
- [`shared_preferences`](https://pub.dev/packages/shared_preferences) para la persistencia
- GitHub Actions + GitHub Pages para el despliegue

## Ejecutar localmente

Requisitos: Flutter en el canal beta.

```bash
flutter channel beta
flutter upgrade

git clone https://github.com/Kenkyoo/cupertino_gallery.git
cd cupertino_gallery
flutter pub get
flutter run -d chrome
```

Para servir en un puerto fijo (necesario para que los ajustes persistan entre ejecuciones en web, ya que dependen del origen):

```bash
flutter run -d web-server --web-port 8080
```

## Estructura del proyecto

```
lib/
├── main.dart               # Estado global, tema y persistencia
├── gallery_home.dart       # Pestañas Widgets / Settings
├── widgets_page.dart       # Lista con búsqueda y layout adaptativo
├── widget_registry.dart    # Registro único de todos los widgets
├── code_view.dart          # Marco de la demo y sheet de código
├── settings_page.dart      # Modo oscuro, acento, tamaño de texto
├── accent_colors.dart      # Opciones de color de acento
├── catppuccin.dart         # Paletas Mocha y Latte
└── widgets/                # Una página de demo por componente
```

## Agregar un widget nuevo

1. Crea `lib/widgets/mi_widget_page.dart` con la demo. El nombre debe seguir la convención: título en minúsculas con guiones bajos y sufijo `_page` (por ejemplo, el título `Mi Widget` → `mi_widget_page.dart`).
2. Añade una entrada en `widgetRegistry`, dentro de `lib/widget_registry.dart`:

```dart
WidgetEntry(
  title: 'Mi Widget',
  icon: CupertinoIcons.star,
  category: WidgetCategory.inputs,
  builder: (_) => const MiWidgetPage(),
),
```

Con eso aparece en la lista, en la búsqueda y con su vista de código, sin tocar nada más.

## Despliegue

Cada push a `main` ejecuta el workflow de `.github/workflows/deploy.yml`, que compila la web con `--base-href "/cupertino_gallery/"` y la publica en GitHub Pages.

## Créditos

Basado en un codelab de Flutter sobre componentes Cupertino. Paleta de colores: [Catppuccin](https://catppuccin.com).
