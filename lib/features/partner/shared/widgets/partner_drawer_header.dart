import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../traveler/presentation/providers/profile_providers.dart';
import '../../../traveler/data/models/user_profile.dart';
import '../models/partner_role.dart';

class PartnerDrawerHeader extends ConsumerWidget {
  const PartnerDrawerHeader({super.key, this.role, this.roleLabel});
  final PartnerRole? role;
  final String? roleLabel;

  double _completion(UserProfile p) {
    var score = 0;
    if (p.name.isNotEmpty) score++;
    if (p.email.isNotEmpty) score++;
    if (p.phoneNumber.isNotEmpty) score++;
    if (p.avatar.isNotEmpty) score++;
    if (p.fullLocation.isNotEmpty) score++;
    return score / 5;
  }

  Widget _roleTag(BuildContext context, String label, {PartnerRole? role}) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final bool isHotel = role == PartnerRole.hotelManager;
    final Color bg = role == null
        ? cs.secondaryContainer
        : (isHotel ? cs.primaryContainer : cs.secondaryContainer);
    final Color fg = role == null
        ? cs.onSecondaryContainer
        : (isHotel ? cs.onPrimaryContainer : cs.onSecondaryContainer);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: tt.labelSmall?.copyWith(color: fg)),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(userProfileProvider);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final tt = theme.textTheme;
    return profileAsync.when(
      data: (p) {
        final completion = _completion(p);
        final percent = (completion * 100).clamp(0, 100).round();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundImage: p.avatar.isNotEmpty ? NetworkImage(p.avatar) : null,
                  child: p.avatar.isEmpty
                      ? Text(
                          p.name.isNotEmpty ? p.name[0].toUpperCase() : 'U',
                          style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                        )
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.name.isNotEmpty ? p.name : 'Unknown',
                        style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        p.email,
                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (role != null) ...[
                            Icon(role!.icon, size: 14, color: cs.onSurfaceVariant),
                          ],
                          _roleTag(context, (role?.label) ?? (roleLabel ?? ''), role: role),
                          if (p.fullLocation.isNotEmpty) ...[
                            Icon(Icons.location_on, size: 14, color: cs.onSurfaceVariant),
                            Text(
                              p.fullLocation,
                              style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.task_alt, size: 16, color: cs.primary),
                const SizedBox(width: 6),
                Text(
                  'Profile Completion $percent%',
                  style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: completion,
                minHeight: 6,
                backgroundColor: cs.surfaceContainerHighest,
                color: cs.primary,
              ),
            ),
          ],
        );
      },
      loading: () {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(backgroundColor: cs.surfaceContainerHighest, child: const Text('P')),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 16, width: 140, color: cs.surfaceContainerHighest),
                      const SizedBox(height: 6),
                      Container(height: 12, width: 180, color: cs.surfaceContainerHighest),
                      const SizedBox(height: 8),
                      Container(height: 20, width: 90, decoration: BoxDecoration(color: cs.surfaceContainerHighest, borderRadius: BorderRadius.circular(10))),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.task_alt, size: 16, color: cs.surfaceContainerHighest),
                const SizedBox(width: 6),
                Container(height: 12, width: 140, color: cs.surfaceContainerHighest),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: null,
                minHeight: 6,
                backgroundColor: cs.surfaceContainerHighest,
              ),
            ),
          ],
        );
      },
      error: (err, stack) => Text(
        'Profile unavailable',
        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
      ),
    );
  }
}
