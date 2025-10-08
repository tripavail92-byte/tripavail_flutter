import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers/theme_mode_provider.dart';
import '../../app/theme/design_tokens.dart';
import '../../features/partner/shared/models/partner_role.dart';
import '../../features/partner/shared/providers/partner_mode_provider.dart';
import '../../features/partner/shared/providers/partner_role_provider.dart';
import '../../features/partner/shared/services/partner_service.dart';
import '../../features/partner/shared/widgets/partner_flip_animation.dart';
import '../../features/partner/shared/widgets/partner_menu_card.dart';
import '../../features/partner/shared/providers/partner_badges_provider.dart';
import '../../features/partner/shared/widgets/modern_profile_card.dart';
import '../../features/traveler/data/models/user_profile.dart';
import '../../features/traveler/presentation/providers/profile_providers.dart';
import '../messages/presentation/providers/unread_provider.dart';
import '../shell/presentation/providers/open_drawer_provider.dart';

class RootScaffold extends ConsumerStatefulWidget {
  const RootScaffold({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<RootScaffold> createState() => _RootScaffoldState();
}

class _RootScaffoldState extends ConsumerState<RootScaffold> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  int _indexForLocation(String location) {
    if (location.startsWith('/hotels')) return 1;
    if (location.startsWith('/tours')) return 2;
    if (location.startsWith('/messages')) return 3;
    return 0; // home
  }

  String _titleForLocation(String location) {
    if (location.startsWith('/partner/hotel')) return 'Hotel Manager';
    if (location.startsWith('/partner/tour')) return 'Tour Operator';
    if (location.startsWith('/hotels')) return 'Hotels';
    if (location.startsWith('/tours')) return 'Tours';
    if (location.startsWith('/messages')) return 'Messages';
    return 'Home';
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final idx = _indexForLocation(location);
    final isPartner = ref.watch(partnerModeProvider);
    final unread = ref.watch(unreadMessagesCountProvider);
    final role = ref.watch(partnerRoleProvider);

    ref.listen<bool>(openDrawerRequestProvider, (prev, next) {
      if (next == true) {
        Future.microtask(() {
          if (mounted) {
            _scaffoldKey.currentState?.openDrawer();
            ref.read(openDrawerRequestProvider.notifier).clear();
          }
        });
      }
    });

    return Scaffold(
      key: _scaffoldKey,
      drawer: role == PartnerRole.hotelManager
          ? const _HotelManagerDrawer()
          : role == PartnerRole.tourOperator
              ? const _TourOperatorDrawer()
              : const AppDrawer(),
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Text(_titleForLocation(location)),
        flexibleSpace: isPartner
            ? Container(
                decoration: BoxDecoration(
                  gradient: TAGradients.linear(TAGradients.partner),
                ),
              )
            : null,
      ),
      body: widget.child,
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: DecoratedBox(
            decoration: Theme.of(context).brightness == Brightness.dark
                ? TAGradients.glassDark(radius: 16)
                : TAGradients.glassLight(radius: 16),
            child: NavigationBar(
              selectedIndex: idx,
              onDestinationSelected: (i) {
                HapticFeedback.selectionClick();
                switch (i) {
                  case 0:
                    context.go('/');
                    break;
                  case 1:
                    context.go('/hotels');
                    break;
                  case 2:
                    context.go('/tours');
                    break;
                  case 3:
                    context.go('/messages');
                    break;
                }
              },
              destinations: [
                const NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
                const NavigationDestination(icon: Icon(Icons.hotel_outlined), selectedIcon: Icon(Icons.hotel), label: 'Hotels'),
                const NavigationDestination(icon: Icon(Icons.tour_outlined), selectedIcon: Icon(Icons.tour), label: 'Tours'),
                NavigationDestination(
                  icon: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Icon(Icons.message_outlined),
                      if (unread > 0)
                        Positioned(
                          right: -4,
                          top: -4,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary, shape: BoxShape.circle),
                            constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                            child: Center(
                              child: Text(
                                unread.toString(),
                                style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  selectedIcon: const Icon(Icons.message),
                  label: 'Messages',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final profileAsync = ref.watch(userProfileProvider);
    final location = GoRouterState.of(context).uri.toString();
    final cs = Theme.of(context).colorScheme;
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
          children: [
            // Traveler profile card with top ribbon
            profileAsync.when(
              data: (p) {
                final completion = _completionFromProfile(p);
                return ModernProfileCard(
                  name: p.name.isNotEmpty ? p.name : 'Maria Rodriguez',
                  email: p.email.isNotEmpty ? p.email : 'maria.rodriguez@gmail.com',
                  location: p.fullLocation.isNotEmpty ? p.fullLocation : 'Lahore, Pakistan',
                  ribbonLabel: 'Traveler',
                  ribbonGradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF0B0F14), Color(0xFF1F2937)],
                  ),
                  completion: completion,
                  avatarUrl: p.avatar.isEmpty ? null : p.avatar,
                  isOnline: true,
                  onClose: () => Navigator.of(context).pop(),
                );
              },
              loading: () => const SizedBox(height: 110),
              error: (e, _) => const SizedBox.shrink(),
            ),
            const SizedBox(height: 16),
            const _SectionLabel('Explore'),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.dashboard_outlined,
              title: 'Dashboard',
              selected: location == '/',
              onTap: () {
                Navigator.of(context).pop();
                context.go('/');
              },
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.flight_takeoff_outlined,
              title: 'My Trips',
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.favorite_border,
              title: 'Wishlist',
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
            const SizedBox(height: 16),
            const _SectionLabel('Account'),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.person_outline,
              title: 'My Profile',
              selected: location.startsWith('/profile'),
              onTap: () {
                Navigator.of(context).pop();
                context.push('/profile');
              },
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.payment_outlined,
              title: 'Payment Methods',
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.settings_outlined,
              title: 'Account Settings',
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.help_outline,
              title: 'Help & Support',
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
            const SizedBox(height: 16),
            // Appearance card
            DecoratedBox(
              decoration: BoxDecoration(
                color: cs.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: cs.surfaceContainerHighest),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  children: [
                    Icon(Icons.brightness_6_outlined, color: cs.onSurfaceVariant),
                    const SizedBox(width: 12),
                    const Expanded(child: Text('Light Mode')),
                    Switch(
                      value: themeMode != ThemeMode.dark,
                      onChanged: (_) => ref.read(themeModeProvider.notifier).toggle(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Become a Partner CTA as a modular gradient card
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: TAGradients.linear(TAGradients.partner),
                borderRadius: BorderRadius.circular(12),
                boxShadow: TAShadows.card2,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () async {
                    final router = GoRouter.of(context);
                    await showGeneralDialog(
                      context: context,
                      barrierDismissible: false,
                      barrierColor: Colors.transparent,
                      pageBuilder: (ctx, animation, secondaryAnimation) {
                        return Stack(children: [
                          PartnerFlipAnimation(
                            onComplete: () {
                              Navigator.of(ctx).pop();
                              Future.microtask(() => router.push('/partner/become'));
                            },
                          ),
                        ]);
                      },
                      transitionBuilder: (ctx, anim, secondary, child) => FadeTransition(opacity: anim, child: child),
                      transitionDuration: const Duration(milliseconds: 150),
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(
                      children: [
                        Icon(Icons.work_outline, color: Colors.white),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Become a Partner\nJoin TripAvail and grow your business',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                          ),
                        ),
                        Icon(Icons.chevron_right, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Center(child: Text('Version 1.0.0 • Made with ❤')),
          ],
        ),
      ),
    );
  }
}

class _HotelManagerDrawer extends ConsumerWidget {
  const _HotelManagerDrawer();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final location = GoRouterState.of(context).uri.toString();
    final cs = Theme.of(context).colorScheme;
    final drafts = ref.watch(packageDraftsCountProvider);
    final profileAsync = ref.watch(userProfileProvider);
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
          children: [
            // Elevated but not filled profile section
            profileAsync.when(
              data: (p) {
                final completion = _completionFromProfile(p);
                return ModernProfileCard(
                  name: p.name.isNotEmpty ? p.name : 'Maria Rodriguez',
                  email: p.email.isNotEmpty ? p.email : 'maria.rodriguez@gmail.com',
                  location: p.fullLocation.isNotEmpty ? p.fullLocation : 'Lahore, Pakistan',
                  role: PartnerRole.hotelManager,
                  completion: completion,
                  avatarUrl: p.avatar.isEmpty ? null : p.avatar,
                  isOnline: true,
                  onClose: () => Navigator.of(context).pop(),
                );
              },
              loading: () => const SizedBox(height: 110),
              error: (e, _) => const SizedBox.shrink(),
            ),
            const SizedBox(height: 16),
            const _SectionLabel('Getting Started'),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.apartment_outlined,
              title: 'List your hotel',
              selected: location == '/partner/hotel/list-hotel',
              onTap: () => context.go('/partner/hotel/list-hotel'),
            ),
            const SizedBox(height: 12),
            const _SectionLabel('Management'),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.dashboard_outlined,
              title: 'Dashboard',
              selected: location == '/partner/hotel/dashboard',
              onTap: () => context.go('/partner/hotel/dashboard'),
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.card_travel_outlined,
              title: 'List your package',
              badgeText: drafts > 0 ? '$drafts drafts' : null,
              selected: location == '/partner/hotel/list-package',
              onTap: () => context.go('/partner/hotel/list-package'),
            ),
            const SizedBox(height: 16),
            // Appearance card
            DecoratedBox(
              decoration: BoxDecoration(
                color: cs.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: cs.surfaceContainerHighest),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  children: [
                    Icon(Icons.brightness_6_outlined, color: cs.onSurfaceVariant),
                    const SizedBox(width: 12),
                    const Expanded(child: Text('Light Mode')),
                    Switch(
                      value: themeMode != ThemeMode.dark,
                      onChanged: (_) => ref.read(themeModeProvider.notifier).toggle(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Switch back card
            Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () async {
                  await PartnerService.switchBackToTraveler(ref, GoRouter.of(context));
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: cs.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: cs.surfaceContainerHighest),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.switch_left, color: cs.onSurfaceVariant),
                      const SizedBox(width: 12),
                      const Expanded(child: Text('Switch back to traveler')),
                      Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TourOperatorDrawer extends ConsumerWidget {
  const _TourOperatorDrawer();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final location = GoRouterState.of(context).uri.toString();
    final cs = Theme.of(context).colorScheme;
    final pending = ref.watch(pendingVerificationsCountProvider);
    final profileAsync = ref.watch(userProfileProvider);
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
          children: [
            // Elevated but not filled profile section
            profileAsync.when(
              data: (p) {
                final completion = _completionFromProfile(p);
                return ModernProfileCard(
                  name: p.name.isNotEmpty ? p.name : 'Maria Rodriguez',
                  email: p.email.isNotEmpty ? p.email : 'maria.rodriguez@gmail.com',
                  location: p.fullLocation.isNotEmpty ? p.fullLocation : 'Lahore, Pakistan',
                  role: PartnerRole.tourOperator,
                  completion: completion,
                  avatarUrl: p.avatar.isEmpty ? null : p.avatar,
                  isOnline: true,
                  onClose: () => Navigator.of(context).pop(),
                );
              },
              loading: () => const SizedBox(height: 110),
              error: (e, _) => const SizedBox.shrink(),
            ),
            const SizedBox(height: 16),
            const _SectionLabel('Getting Started'),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.add_circle_outline,
              title: 'Create New Tour',
              selected: location == '/partner/tour/create',
              onTap: () => context.go('/partner/tour/create'),
            ),
            const SizedBox(height: 12),
            const _SectionLabel('Management'),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.add_circle_outline,
              title: 'Create New Tour',
              selected: location == '/partner/tour/create',
              onTap: () => context.go('/partner/tour/create'),
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.settings_applications_outlined,
              title: 'Tour Operator Setup',
              selected: location == '/partner/tour/setup',
              onTap: () => context.go('/partner/tour/setup'),
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.dashboard_outlined,
              title: 'Dashboard',
              selected: location == '/partner/tour/dashboard',
              onTap: () => context.go('/partner/tour/dashboard'),
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.card_travel_outlined,
              title: 'Post Trip Packages',
              selected: location == '/partner/tour/post-packages',
              onTap: () => context.go('/partner/tour/post-packages'),
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.calendar_month_outlined,
              title: 'Calendar & Availability',
              selected: location == '/partner/tour/calendar',
              onTap: () => context.go('/partner/tour/calendar'),
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.book_online_outlined,
              title: 'Bookings (Trips)',
              selected: location == '/partner/tour/bookings',
              onTap: () => context.go('/partner/tour/bookings'),
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.verified_user_outlined,
              title: 'Verification',
              badgeText: pending > 0 ? '$pending pending' : null,
              selected: location == '/partner/tour/verification',
              onTap: () => context.go('/partner/tour/verification'),
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.settings_outlined,
              title: 'Account Settings',
              selected: location == '/partner/tour/account',
              onTap: () => context.go('/partner/tour/account'),
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.help_outline,
              title: 'Help & Support',
              selected: location == '/partner/tour/help',
              onTap: () => context.go('/partner/tour/help'),
            ),
            const SizedBox(height: 8),
            PartnerMenuCard(
              icon: Icons.gavel_outlined,
              title: 'Legal & Policies',
              selected: location == '/partner/tour/legal',
              onTap: () => context.go('/partner/tour/legal'),
            ),
            const SizedBox(height: 16),
            // Appearance card
            DecoratedBox(
              decoration: BoxDecoration(
                color: cs.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: cs.surfaceContainerHighest),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  children: [
                    Icon(Icons.brightness_6_outlined, color: cs.onSurfaceVariant),
                    const SizedBox(width: 12),
                    const Expanded(child: Text('Light Mode')),
                    Switch(
                      value: themeMode != ThemeMode.dark,
                      onChanged: (_) => ref.read(themeModeProvider.notifier).toggle(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Switch back card
            Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () async {
                  await PartnerService.switchBackToTraveler(ref, GoRouter.of(context));
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: cs.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: cs.surfaceContainerHighest),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.switch_left, color: cs.onSurfaceVariant),
                      const SizedBox(width: 12),
                      const Expanded(child: Text('Switch back to traveler')),
                      Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
                    ],
                  ),
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () async {
                await PartnerService.switchBackToTraveler(ref, GoRouter.of(context));
              },
              icon: const Icon(Icons.switch_left),
              label: const Text('Switch back to traveler'),
            ),
          ],
        ),
      ),
    );
  }
}

 

// Legacy drawer header removed in favor of ModernProfileCard

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Text(
      text,
      style: tt.labelLarge?.copyWith(
        color: cs.onSurfaceVariant,
        letterSpacing: 0.2,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

// Simple shared completion heuristic mirroring traveler header calculation
double _completionFromProfile(UserProfile p) {
  var score = 0;
  if (p.name.isNotEmpty) score++;
  if (p.email.isNotEmpty) score++;
  if (p.phoneNumber.isNotEmpty) score++;
  if (p.avatar.isNotEmpty) score++;
  if (p.fullLocation.isNotEmpty) score++;
  return score / 5;
}
