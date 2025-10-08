import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/partner/tour_operator/presentation/pages/tour_operator_dashboard_page.dart';
import '../../features/partner/tour_operator/presentation/pages/create_tour_page.dart';
import '../../features/partner/tour_operator/presentation/pages/tour_operator_setup_page.dart';
import '../../features/partner/tour_operator/presentation/pages/post_trip_packages_page.dart';
import '../../features/partner/tour_operator/presentation/pages/calendar_availability_page.dart';
import '../../features/partner/tour_operator/presentation/pages/tour_bookings_page.dart';
import '../../features/partner/tour_operator/presentation/pages/tour_verification_page.dart';
import '../../features/partner/tour_operator/presentation/pages/partner_account_settings_page.dart';
import '../../features/partner/tour_operator/presentation/pages/partner_help_support_page.dart';
import '../../features/partner/tour_operator/presentation/pages/partner_legal_policies_page.dart';
import '../../features/partner/tour_operator/presentation/pages/partner_display_settings_page.dart';

List<RouteBase> buildTourOperatorRoutes() => [
  GoRoute(
    path: '/partner/tour/dashboard',
    name: 'partnerTourDashboard',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const TourOperatorDashboardPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/partner/tour/create',
    name: 'partnerTourCreate',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const CreateTourPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/partner/tour/setup',
    name: 'partnerTourSetup',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const TourOperatorSetupPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/partner/tour/post-packages',
    name: 'partnerTourPostPackages',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const PostTripPackagesPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/partner/tour/calendar',
    name: 'partnerTourCalendar',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const CalendarAvailabilityPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/partner/tour/bookings',
    name: 'partnerTourBookings',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const TourBookingsPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/partner/tour/verification',
    name: 'partnerTourVerification',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const TourVerificationPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/partner/tour/account',
    name: 'partnerTourAccount',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const PartnerAccountSettingsPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/partner/tour/help',
    name: 'partnerTourHelp',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const PartnerHelpSupportPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/partner/tour/legal',
    name: 'partnerTourLegal',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const PartnerLegalPoliciesPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/partner/tour/display',
    name: 'partnerTourDisplay',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const PartnerDisplaySettingsPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
];

Widget _fadeTransition(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
  return FadeTransition(
    opacity: CurvedAnimation(parent: animation, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic),
    child: child,
  );
}
