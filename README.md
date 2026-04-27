# ONPE Flutter

Reescritura completa del proyecto hacia Flutter.

## Estructura

- `lib/main.dart`: punto de entrada.
- `lib/app.dart`: composicion principal de la app.
- `lib/theme/`: tema visual.
- `lib/models/`: modelos simples.
- `lib/screens/`: pantallas principales.
- `lib/widgets/`: shell, layout base y componentes UI.

## Ejecutar

```bash
flutter pub get
flutter run
```

## Si faltan carpetas nativas

```bash
flutter create . --platforms=android,ios,web,windows,macos,linux
flutter pub get
flutter run
```

Nota: el objetivo de esta version es dejar el proyecto completamente orientado a Flutter.
