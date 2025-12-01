import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:velora/core/config/flavour_config.dart';

class LoggerService {
  factory LoggerService() => _instance;

  LoggerService._internal() {
    _logger = Logger(printer: PrettyPrinter(lineLength: 80));
  }

  static final LoggerService _instance = LoggerService._internal();
  late final Logger _logger;

  // Debug Logs (only in dev)
  void debug(String message) {
    if (FlavorConfig.instance.values.enableLogging && kDebugMode) {
      _logger.d(message);
    }
  }

  // Info Logs (dev and prod if enabled)
  void info(String message) {
    if (FlavorConfig.instance.values.enableLogging) {
      _logger.i(message);
    }
  }

  // Warning Logs
  void warn(String message) {
    if (FlavorConfig.instance.values.enableLogging) {
      _logger.w(message);
    }
  }

  // Error Logs and Crashlytics
  void error(
    String message, [
    Object? error,
    StackTrace? stack,
  ]) {
    // Always log errors locally
    _logger.e(message, error: error, stackTrace: stack);

    // Send to Firebase only in PROD
    if (FlavorConfig.instance.isProd) {
      FirebaseCrashlytics.instance.recordError(
        error ?? message,
        stack ?? StackTrace.current,
        reason: message,
        fatal: false,
      );
    }
  }
}
