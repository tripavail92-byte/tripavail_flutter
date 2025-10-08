import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/partner_role_provider.dart';
import '../providers/partner_mode_provider.dart';

class PartnerService {
  static Future<void> switchBackToTraveler(WidgetRef ref, GoRouter router) async {
    // Capture notifiers and state BEFORE any await to avoid using ref after dispose.
    final roleNotifier = ref.read(partnerRoleProvider.notifier);
    final modeNotifier = ref.read(partnerModeProvider.notifier);
    final isPartner = ref.read(partnerModeProvider);

    await roleNotifier.setRole(null);
    if (isPartner) modeNotifier.toggle();
    router.go('/');
  }
}
