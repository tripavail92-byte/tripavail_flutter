import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/traveler/presentation/pages/traveler_profile_page.dart';
import '../../features/shell/root_scaffold.dart';
import 'traveler_routes.dart';
import 'hotel_manager_routes.dart';
import 'tour_operator_routes.dart';
import '../../features/partner/onboarding/presentation/pages/become_partner_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _rootShellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'rootShell');

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    ShellRoute(
      navigatorKey: _rootShellNavigatorKey,
      builder: (context, state, child) => RootScaffold(child: child),
      routes: [
        ...buildTravelerRoutes(),
        ...buildHotelManagerRoutes(),
        ...buildTourOperatorRoutes(),
      ],
    ),
    // Standalone pages
    GoRoute(path: '/profile', builder: (context, state) => const TravelerProfilePage()),
    GoRoute(path: '/partner/become', builder: (context, state) => const BecomePartnerPage()),
  ],
);

// removed placeholder; real home used
