import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:velora/core/constants/route_paths.dart';
import 'package:velora/routes/booking_routes.dart';
import 'package:velora/routes/common_routes.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return AppRouter.router;
});

class AppRouter {
  static final router = GoRouter(
    navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'routerKey'),
    debugLogDiagnostics: kDebugMode,
    
    initialLocation: RoutePaths.splash,
    routes: [...CommonRoutes.routes, ...BookingRoutes.routes],
  );
}
