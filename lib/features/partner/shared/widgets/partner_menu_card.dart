import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PartnerMenuCard extends StatefulWidget {
  const PartnerMenuCard({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.badgeText,
    this.badgeColor,
    this.selected = false,
    this.onTap,
    this.useGradient = true,
    this.gradient,
    this.haptics = true,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final String? badgeText;
  final Color? badgeColor;
  final bool selected;
  final VoidCallback? onTap;
  final bool useGradient;
  final Gradient? gradient;
  final bool haptics;

  @override
  State<PartnerMenuCard> createState() => _PartnerMenuCardState();
}

class _PartnerMenuCardState extends State<PartnerMenuCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final tt = theme.textTheme;

    final bool selected = widget.selected;
    // Neutral background/border regardless of selection
    final Color border = cs.surfaceContainerHigh;
    final Color iconBg = cs.surfaceContainerHighest;
    final Color targetIconColor = (selected || _pressed) ? cs.primary : cs.onSurfaceVariant;
    final Gradient effectiveGradient = widget.gradient ?? LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        cs.surface,
        cs.surfaceContainerHigh,
      ],
    );

    return AnimatedScale(
      scale: _pressed ? 0.995 : 1.0,
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeOut,
      child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          if (widget.haptics) HapticFeedback.selectionClick();
          widget.onTap?.call();
        },
        onTapDown: (_) => _setPressed(true),
        onTapCancel: () => _setPressed(false),
        onTapUp: (_) => _setPressed(false),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: widget.useGradient ? effectiveGradient : null,
            color: widget.useGradient ? null : cs.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: border, width: 1),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconBg,
                  shape: BoxShape.circle,
                ),
                child: AnimatedScale(
                  duration: const Duration(milliseconds: 140),
                  scale: (selected || _pressed) ? 1.12 : 1.0,
                  curve: Curves.easeOut,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 160),
                    switchInCurve: Curves.easeOut,
                    switchOutCurve: Curves.easeIn,
                    child: Icon(
                      widget.icon,
                      key: ValueKey<Color>(targetIconColor),
                      color: targetIconColor,
                      size: 20,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.title,
                            style: tt.titleSmall?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w600),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (widget.badgeText != null)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: (widget.badgeColor ?? cs.secondaryContainer),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              widget.badgeText!,
                              style: tt.labelSmall?.copyWith(color: cs.onSecondaryContainer),
                            ),
                          ),
                      ],
                    ),
                    if (widget.subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        widget.subtitle!,
                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
            ],
          ),
        ),
      ),
    ),
    );
  }
}
