import 'package:flutter/material.dart';
import '../../../../app/theme/design_tokens.dart';
import '../../shared/models/partner_role.dart';

class ModernProfileCard extends StatelessWidget {
  const ModernProfileCard({
    super.key,
    required this.name,
    required this.email,
    required this.location,
    this.role,
    this.ribbonLabel,
    this.ribbonGradient,
    required this.completion, // 0..1
    this.avatarUrl,
    this.isOnline = false,
    this.onClose,
  });

  final String name;
  final String email;
  final String location;
  final PartnerRole? role;
  final String? ribbonLabel; // used when role is null
  final Gradient? ribbonGradient;
  final double completion; // 0..1
  final String? avatarUrl;
  final bool isOnline;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final tt = theme.textTheme;

    const purple = Color(0xFF8B5CF6);
    const pink = Color(0xFFEC4899);
    const lightGray = Color(0xFFE5E7EB);

    final String roleText = role?.label ?? ribbonLabel ?? '';

    return Container(
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cs.surfaceContainerHighest),
        boxShadow: TAShadows.card2,
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (roleText.isNotEmpty) ...[
                  // Full-width role ribbon
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(14),
                      topRight: Radius.circular(14),
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        gradient: ribbonGradient ?? const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF0B0F14), Color(0xFF1F2937)],
                        ),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                            const SizedBox(width: 6),
                            Text(
                              roleText,
                              style: tt.labelSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Avatar with online dot
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: purple,
                          backgroundImage: (avatarUrl != null && avatarUrl!.isNotEmpty)
                              ? NetworkImage(avatarUrl!)
                              : null,
                          child: (avatarUrl == null || avatarUrl!.isEmpty)
                              ? Text(
                                  name.isNotEmpty ? name[0].toUpperCase() : 'M',
                                  style: tt.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                                )
                              : null,
                        ),
                        if (isOnline)
                          Positioned(
                            right: -2,
                            bottom: -2,
                            child: Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: const [BoxShadow(blurRadius: 2, color: Colors.black12)],
                              ),
                              child: Container(
                                margin: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                          const SizedBox(height: 2),
                          Text(email, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.location_on_outlined, size: 16, color: cs.onSurfaceVariant),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(location, style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant), overflow: TextOverflow.ellipsis),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Completion row
                Row(
                  children: [
                    Text('Profile Completion', style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
                    const Spacer(),
                    Text('${(completion * 100).round()}%', style: tt.labelMedium?.copyWith(fontWeight: FontWeight.w700)),
                  ],
                ),
                const SizedBox(height: 8),
                // Gradient progress bar per spec
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Stack(
                    children: [
                      Container(height: 8, color: lightGray),
                      FractionallySizedBox(
                        widthFactor: completion.clamp(0, 1),
                        child: Container(
                          height: 8,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [purple, pink],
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
          // Close (X) button top-right
          Positioned(
            right: 6,
            top: 6,
            child: IconButton(
              icon: const Icon(Icons.close, size: 18),
              tooltip: 'Close',
              onPressed: onClose,
              splashRadius: 18,
            ),
          ),
        ],
      ),
    );
  }
}
