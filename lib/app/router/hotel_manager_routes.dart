import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/partner/hotel_manager/presentation/pages/hotel_manager_dashboard_page.dart';
import '../../features/partner/hotel_manager/presentation/pages/list_hotel_page.dart';
import '../../features/partner/hotel_manager/presentation/pages/list_package_page.dart';

List<RouteBase> buildHotelManagerRoutes() => [
  GoRoute(
    path: '/partner/hotel/dashboard',
    name: 'partnerHotelDashboard',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const HotelManagerDashboardPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/partner/hotel/list-hotel',
    name: 'partnerHotelListHotel',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const ListHotelPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/partner/hotel/list-package',
    name: 'partnerHotelListPackage',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const ListPackagePage(),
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
