import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:velora/core/services/logger_service.dart';
import 'package:velora/firebase_options.dart';
import 'package:velora/routes/app_router.dart';

class BredApp extends ConsumerWidget {
  const BredApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
      WidgetsFlutterBinding.ensureInitialized();
    LoggerService().info("Bred App Startup..");
    final router = ref.read(routerProvider);
    return MaterialApp.router(
      title: 'Bred',
      debugShowCheckedModeBanner: false,
      // themeMode: ThemeMode.light,
      // theme: AppTheme.lightTheme,
      // darkTheme: AppTheme.darkTheme,
      routerConfig: router,
    );
  }
}
