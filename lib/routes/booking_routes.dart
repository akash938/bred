import 'package:go_router/go_router.dart';
import 'package:velora/core/constants/route_paths.dart';
import 'package:velora/features/bookings/screens/contact_us_screen.dart';
import 'package:velora/features/bookings/screens/discover_new_venture.dart.dart';
import 'package:velora/features/bookings/screens/home_screen.dart';

// dart format off
class BookingRoutes {
  static final List<GoRoute> routes = [
    GoRoute(path: RoutePaths.bookingHome, builder: (_, __) => HomeScreen()),
    GoRoute(path: RoutePaths.discoverNewVenture, builder: (_, __) => DiscoverNewVenture()),
    GoRoute(path: RoutePaths.bookingContact, builder: (_, __) => ContactUsScreen()),

  ];
}
