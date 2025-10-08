import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../partner/shared/providers/partner_role_provider.dart';
import '../../../partner/shared/providers/partner_mode_provider.dart';
import '../../../partner/shared/widgets/partner_flip_animation.dart';
import '../../../../app/theme/design_tokens.dart';
import '../../../shell/presentation/providers/open_drawer_provider.dart';
import '../../../partner/shared/models/partner_role.dart';

class BecomePartnerPage extends ConsumerStatefulWidget {
  const BecomePartnerPage({super.key});

  @override
  ConsumerState<BecomePartnerPage> createState() => _BecomePartnerPageState();
}

class _BecomePartnerPageState extends ConsumerState<BecomePartnerPage> {
  bool _showFlip = false;

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: const [Color(0xFFF8FAFC), Colors.white],
        ),
        boxShadow: TAShadows.card2,
      ),
      child: Column(
        children: [
          Text('Become a Partner', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text('Choose a role below to get started', style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Become a Partner'),
        centerTitle: true,
        flexibleSpace: Container(decoration: BoxDecoration(gradient: TAGradients.linear(TAGradients.partner))),
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildHeader(context),
              const SizedBox(height: 16),
              LayoutBuilder(builder: (context, constraints) {
                final isWide = constraints.maxWidth > 700;
                final grid = SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWide ? 2 : 1,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: isWide ? 1.2 : 1.0,
                );
                return GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: grid,
                  children: [
                    _PartnerCard(
                      title: 'Hotel Manager',
                      subtitle: 'Hotels & Stays',
                      icon: LucideIcons.building2,
                      primaryColor: cs.primary,
                      badgeText: 'Popular',
                      badgeColor: cs.primary,
                      benefits: const [
                        'List rooms and manage availability',
                        'Dynamic pricing and promotions',
                        'Tools for reviews and messaging',
                        'Insights and analytics dashboard',
                      ],
                      buttonText: 'Start as Hotel Manager',
                      animationDelay: const Duration(milliseconds: 0),
                      onTap: () async {
                        setState(() => _showFlip = true);
                        // Capture router/notifier before async gaps to avoid context across awaits
                        final router = GoRouter.of(context);
                        final drawerNotifier = ref.read(openDrawerRequestProvider.notifier);
                        // Enable partner mode + set role, then navigate
                        ref.read(partnerModeProvider.notifier).toggle();
                        await ref.read(partnerRoleProvider.notifier).setRole(PartnerRole.hotelManager);
                        if (!mounted) return;
                        // Delay to allow flip to finish before navigating, then go to dashboard
                        Future.delayed(const Duration(milliseconds: 900), () {
                          router.go('/partner/hotel/dashboard');
                          // Ask shell to open the drawer shortly after
                          Future.delayed(const Duration(milliseconds: 400), () {
                            drawerNotifier.request();
                          });
                        });
                      },
                    ),
                    _PartnerCard(
                      title: 'Tour Operator',
                      subtitle: 'Experiences & Tours',
                      icon: LucideIcons.mapPin,
                      primaryColor: Colors.deepPurple,
                      badgeText: 'Trending',
                      badgeColor: Colors.deepPurple,
                      benefits: const [
                        'Publish curated tour packages',
                        'Manage bookings and schedules',
                        'Chat with travelers in real-time',
                        'Partner analytics and insights',
                      ],
                      buttonText: 'Start as Tour Operator',
                      animationDelay: const Duration(milliseconds: 150),
                      onTap: () async {
                        setState(() => _showFlip = true);
                        final router = GoRouter.of(context);
                        final drawerNotifier = ref.read(openDrawerRequestProvider.notifier);
                        ref.read(partnerModeProvider.notifier).toggle();
                        await ref.read(partnerRoleProvider.notifier).setRole(PartnerRole.tourOperator);
                        if (!mounted) return;
                        Future.delayed(const Duration(milliseconds: 900), () {
                          router.go('/partner/tour/dashboard');
                          Future.delayed(const Duration(milliseconds: 400), () {
                            drawerNotifier.request();
                          });
                        });
                      },
                    ),
                  ],
                );
              }),
              const SizedBox(height: 24),
              // Social proof / trust indicators (simple placeholder)
              Center(
                child: Text('12K+ partners • 150K+ monthly bookings • 95% satisfaction',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
              ),
              const SizedBox(height: 24),
              Center(
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.help_outline),
                  label: const Text('Contact Partner Support'),
                ),
              ),
            ],
          ),
          if (_showFlip)
            PartnerFlipAnimation(
              onComplete: () => setState(() => _showFlip = false),
            ),
        ],
      ),
    );
  }
}

class _PartnerCard extends StatelessWidget {
  const _PartnerCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.benefits,
    required this.buttonText,
    required this.onTap,
    required this.primaryColor,
    required this.badgeText,
    required this.badgeColor,
    required this.animationDelay,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> benefits;
  final String buttonText;
  final VoidCallback onTap;
  final Color primaryColor;
  final String badgeText;
  final Color badgeColor;
  final Duration animationDelay;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 600),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(
                opacity: value,
            child: GestureDetector(
              onTap: onTap,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: TAShadows.card2,
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 16,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                              color: badgeColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(badgeText == 'Popular' ? Icons.star : Icons.trending_up, size: 16, color: badgeColor),
                            const SizedBox(width: 4),
                            Text(badgeText, style: TextStyle(color: badgeColor, fontSize: 12, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(colors: [primaryColor, primaryColor.withValues(alpha: 0.8)]),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Icon(icon, color: Colors.white, size: 32),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.grey[900])),
                                    Text(subtitle, style: TextStyle(fontSize: 16, color: primaryColor, fontWeight: FontWeight.w600)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          ...benefits.map((b) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Row(
                                  children: [
                                    Container(width: 8, height: 8, decoration: BoxDecoration(color: primaryColor, shape: BoxShape.circle)),
                                    const SizedBox(width: 12),
                                    Expanded(child: Text(b, style: TextStyle(color: Colors.grey[600], fontSize: 16))),
                                  ],
                                ),
                              )),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                  gradient: LinearGradient(colors: [primaryColor, primaryColor.withValues(alpha: 0.8)]),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: onTap,
                                  borderRadius: BorderRadius.circular(16),
                                  child: const Center(
                                    child: Text('Get Started', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

