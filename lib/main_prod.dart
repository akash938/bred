import 'package:flutter/material.dart';
import 'package:velora/core/services/env_service.dart';
import 'package:velora/core/config/flavour_config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:velora/app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await EnvService.load('.env.prod');

  FlavorConfig.setup(
    flavor: Flavor.prod,
    values: FlavorValues(
      baseUrl: EnvService.get('BASE_URL'),
      enableLogging: false,
      useMockData: false,
      analyticsKey: EnvService.get('ANALYTICS_KEY'),
      crashlyticsKey: EnvService.get('CRASHLYTICS_KEY'),
      googleMapsKey: EnvService.get('GOOGLE_MAPS_KEY'),
    ),
  );

  runApp(const ProviderScope(child: BredApp()));
}
