import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:velora/core/services/env_service.dart';
import 'package:velora/core/config/flavour_config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:velora/app/app.dart';
import 'firebase_options.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
  );

  await EnvService.load('.env.dev');

  FlavorConfig.setup(
    flavor: Flavor.dev,
    values: FlavorValues(
      baseUrl: EnvService.get('BASE_URL'),
      enableLogging: EnvService.getBool('ENABLE_LOGGING'),
      useMockData: EnvService.getBool('USE_MOCK'),
      analyticsKey: EnvService.get('ANALYTICS_KEY'),
      crashlyticsKey: EnvService.get('CRASHLYTICS_KEY'),
      googleMapsKey: EnvService.get('GOOGLE_MAPS_KEY'),
    ),
  );

  runApp(const ProviderScope(child: BredApp()));
}
