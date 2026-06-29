final class AppConfig {
  const AppConfig({required this.apiBaseUrl});

  static const current = AppConfig(
    apiBaseUrl: String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'https://archi-test.local',
    ),
  );

  final String apiBaseUrl;
}
