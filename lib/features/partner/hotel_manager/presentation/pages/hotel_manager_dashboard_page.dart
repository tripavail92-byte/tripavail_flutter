import 'package:flutter/material.dart';
import '../../../../../app/theme/design_tokens.dart';
import 'package:go_router/go_router.dart';
import 'package:tripavail_flutter/shared/widgets/buttons/ta_button.dart';

class HotelManagerDashboardPage extends StatelessWidget {
  const HotelManagerDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hotel Manager'),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: TAGradients.linear(TAGradients.partner)),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Dashboard', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              _StatCard(title: 'Active Rooms', value: '24'),
              _StatCard(title: 'Bookings Today', value: '18'),
              _StatCard(title: 'Occupancy', value: '76%'),
            ],
          ),
          const SizedBox(height: 24),
          Text('Quick Actions', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TAButtons.hotelManager(
                  onPressed: () => context.go('/partner/hotel/list-hotel'),
                  child: const Text('List your hotel'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TAButtons.hotelManager(
                  onPressed: () => context.go('/partner/hotel/list-package'),
                  child: const Text('List your package'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.title, required this.value});
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SizedBox(
      width: 220,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(blurRadius: 10, color: Colors.black12, offset: Offset(0, 6))],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: cs.onSurfaceVariant)),
              const SizedBox(height: 6),
              Text(value, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }
}
