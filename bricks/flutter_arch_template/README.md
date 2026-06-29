# flutter_arch_template

Generates the app `lib` layer used by the architecture template.

```text
ARCHITECTURE.md
PUBSPEC_SNIPPET.md
lib/
  app.dart
  global_blocs.dart
  main.dart
  src/core/
    api/
      interseptors/
      storage/
    bloc/
    config/
    di/
    events/
    router/
    services/
    theme/
  src/screens/widgets_gallery/
```

Includes:

- Architecture guide with feature/core/screens boundaries and usage rules.
- `Dio` setup through `AppModule`.
- `AppConfig` with `API_BASE_URL` from `--dart-define`.
- `get_it` + `injectable` setup.
- `Talker` and `TalkerBlocObserver`.
- `AppBloc` with auto-cancelled stream subscriptions.
- `AppEventBus`.
- `AutoRoute` router with centralized app paths.
- `LocaleService` and locale interceptor.
- Simple one-token auth interceptor.
- Access/refresh-token auth interceptor.
- FCM token interceptor with APNS check for iOS/macOS.
- SharedPreferences token storages.
- Theme Tailor theme structure.
- Widgets gallery starter screen.

Usage:

```bash
mason get
mason make flutter_arch_template
```

Run with API URL:

```bash
flutter run --dart-define=API_BASE_URL=https://api.example.com
```

After generation:

```bash
flutter pub get
dart run build_runner build
```

Dependencies are listed in `__brick__/PUBSPEC_SNIPPET.md`.

Architecture rules are generated into `ARCHITECTURE.md`. Read it before adding a
new feature or moving code between `core`, `features`, and `screens`.
