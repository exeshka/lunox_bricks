Add these dependencies to `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter

  auto_route: 11.1.0
  dio: ^5.9.2
  event_bus:
  firebase_core:
  firebase_messaging: ^16.4.1
  flutter_bloc:
  freezed_annotation: ^3.1.0
  get_it:
  injectable:
  json_annotation: ^4.12.0
  retrofit: ^4.9.2
  rxdart:
  shared_preferences: ^2.5.5
  swiftuikit:
    git:
      url: https://github.com/exeshka/swiftuikit.git
      ref: 1.0.0
  talker_bloc_logger: ^5.1.17
  talker_flutter: ^5.1.17
  theme_tailor_annotation:

dev_dependencies:
  auto_route_generator:
  build_runner: ^2.15.0
  freezed:
  injectable_generator:
  json_serializable: ^6.14.0
  retrofit_generator: ^10.2.7
  theme_tailor:
```

Then run:

```bash
flutter pub get
dart run build_runner build
```
