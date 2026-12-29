# Libro de Mormón — App móvil

Aplicación Flutter que muestra **15 escrituras del Libro de Mormón** (una
por libro del canon) acompañadas de **imágenes de inspiración SUD**.
Está construida sobre el mismo estilo visual y de código que
[`inspiracion_sud`](../inspiracion_sud) (la app hermana de la que
tomamos las imágenes) y consume el API REST descrito en
[`/home/calarcon/projects/LibrodeMormon`](../LibrodeMormon) que se sirve
en `http://172.16.1.250:8000`.

## Pantallas

1. **Inicio**: 15 versículos con su imagen SUD (aleatoria).
   - Pull-to-refresh para pedir nuevos versículos.
   - Botón `shuffle` para re-tirar las imágenes sin recargar el API.
   - Compartir versículo a otras apps (texto + URL canónica).
   - Tocar el versículo abre la URL canónica en churchofjesuschrist.org.
2. **Aplicaciones similares**: apps oficiales y proyectos hermanos
   recomendados (Biblioteca del Evangelio, Libro de Mormón, Inspiración
   SUD, Himnos SUD, Conference SUD, Mormon Channel).
3. **Acerca de**: créditos, fuentes de datos, política de privacidad,
   versión y enlaces útiles. Estructura en secciones, igual que
   `inspiracion_sud`.

## Arquitectura

```
lib/
├── core/
│   ├── constants/app_constants.dart     # URLs, timeouts, app info
│   ├── di/injection.dart                # Service Locator manual
│   ├── theme/app_theme.dart             # Tema claro / oscuro
│   └── utils/share_helper.dart          # Compartir y URL launcher
├── data/
│   ├── datasources/
│   │   ├── scripture_api_client.dart    # GET /api/one_per_book
│   │   └── sud_images_datasource.dart   # manifest inspiracion_sud
│   ├── models/
│   │   ├── scripture_verse.dart
│   │   └── sud_image.dart
│   └── repositories/
│       ├── scripture_repository.dart
│       └── sud_images_repository.dart
├── presentation/
│   ├── blocs/home_cubit.dart            # estado de la pantalla Inicio
│   ├── pages/
│   │   ├── root_shell.dart              # bottom nav (Inicio / Similares / Acerca de)
│   │   ├── home_page.dart
│   │   ├── similar_apps_page.dart
│   │   └── about_page.dart
│   └── widgets/
│       ├── scripture_with_image_card.dart
│       ├── section_header.dart
│       └── empty_state.dart
├── app.dart
└── main.dart
assets/
└── data/
    └── sud_images_sample.json           # 35 imágenes SUD offline-first
```

## Endpoints consumidos

| Endpoint | Uso |
|---|---|
| `GET /api/one_per_book` | Devuelve los 15 versículos (uno por libro) que se muestran en la pantalla de inicio. |

El API base es `http://172.16.1.250:8000` (configurable en
`AppConstants.apiBaseUrl`).

## Fuente de imágenes

Las imágenes de inspiración SUD se descargan desde el manifest público
de `inspiracion_sud`:

```
https://trivialm.elnodo.cc/inspirations.json
```

Cada entrada expone `image.url` apuntando a
`https://trivialm.elnodo.cc/normal/<nombre>.jpg` (o `.png`/`.jpeg`).

Si la red falla, la app cae automáticamente al manifest embebido en
`assets/data/sud_images_sample.json` (35 imágenes curadas).

## Cómo correr

```bash
cd /home/calarcon/projects/libro_mormon_app
flutter pub get
flutter run                 # en un emulador o dispositivo
```

> Requisitos: Flutter 3.19+ / Dart 3.3+.

### Tests

```bash
flutter test
```

## Decisiones de diseño

- **Imágenes aleatorias**: cada vez que el usuario abre Inicio o pulsa
  `shuffle`, se asigna al azar una imagen distinta a cada versículo.
- **Sin favoritos**: el objetivo de esta app es devocional y compartir;
  no hay pantalla de favoritos (a diferencia de `inspiracion_sud`).
- **Pull-to-refresh**: refresca tanto el API como el catálogo de imágenes.
- **Bottom nav**: tres pestañas (Inicio / Similares / Acerca de).
- **Modo oscuro**: soportado via `ThemeMode.system`.

## Notas

- Esta app **no es oficial** ni está afiliada a La Iglesia de Jesucristo
  de los Santos de los Últimos Días. El texto canónico proviene de
  churchofjesuschrist.org; las imágenes son material devocional sin
  fines de lucro alojado por el autor de `inspiracion_sud`.
- Para builds de release cambia `AppConstants.apiBaseUrl` a una URL
  HTTPS pública.
