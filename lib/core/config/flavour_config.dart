enum Flavor { dev, prod, staging }

class FlavorValues {
  final String baseUrl;
  final bool enableLogging;
  final bool useMockData;
  final String analyticsKey;
  final String crashlyticsKey;
  final String googleMapsKey;

  const FlavorValues({
    required this.baseUrl,
    required this.enableLogging,
    required this.useMockData,
    required this.analyticsKey,
    required this.crashlyticsKey,
    this.googleMapsKey = '',
  });
}

class FlavorConfig {
  final Flavor flavor;
  final FlavorValues values;

  static FlavorConfig? _instance;

  FlavorConfig._(this.flavor, this.values);

  /// The correct setup method
  static void setup({
    required Flavor flavor,
    required FlavorValues values,
  }) {
    _instance ??= FlavorConfig._(flavor, values);
  }

  /// Access instance anywhere
  static FlavorConfig get instance {
    if (_instance == null) {
      throw Exception(
        'FlavorConfig not initialized. Call FlavorConfig.setup() in main.',
      );
    }
    return _instance!;
  }

  bool get isProd => flavor == Flavor.prod;
  bool get isDev => flavor == Flavor.dev;
  bool get isStaging => flavor == Flavor.staging;
}
