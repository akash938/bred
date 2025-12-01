
import 'package:go_router/go_router.dart';
import 'package:velora/core/constants/route_paths.dart';
import 'package:velora/features/common/screens/common_screen.dart';
import 'package:velora/features/common/screens/sign_in_screen.dart';
import 'package:velora/features/common/screens/sign_up_screen.dart';
import 'package:velora/features/common/screens/splash_screen.dart';

class CommonRoutes {
  static final List<GoRoute> routes = [
    GoRoute(path: RoutePaths.splash, builder: (_, __) => const SplashScreen()),
    GoRoute(path: RoutePaths.common, builder: (_, __) => const CommonScreen()),
    GoRoute(path: RoutePaths.signup, builder: (_, __) => const SignUpScreen()),
    GoRoute(path: RoutePaths.signin, builder: (_, __) => const SignInScreen()),

  ];
}
