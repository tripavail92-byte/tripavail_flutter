import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/hotels/presentation/pages/hotels_page.dart';
import '../../features/tours/presentation/pages/tours_page.dart';
import '../../features/messages/presentation/pages/messages_page.dart';

List<RouteBase> buildTravelerRoutes() => [
  GoRoute(
    path: '/',
    name: 'home',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const HomePage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/hotels',
    name: 'hotels',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const HotelsPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/tours',
    name: 'tours',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const ToursPage(),
      transitionsBuilder: _fadeTransition,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 140),
    ),
  ),
  GoRoute(
    path: '/messages',
    name: 'messages',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const MessagesPage(),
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
