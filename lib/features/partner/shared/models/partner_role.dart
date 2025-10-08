import 'package:flutter/material.dart';

enum PartnerRole { hotelManager, tourOperator }

extension PartnerRoleX on PartnerRole {
  String get label => switch (this) {
        PartnerRole.hotelManager => 'Hotel Manager',
        PartnerRole.tourOperator => 'Tour Operator',
      };

  /// Short code for persistence
  String get storageCode => switch (this) {
        PartnerRole.hotelManager => 'hotel',
        PartnerRole.tourOperator => 'tour',
      };

  /// Default landing dashboard route
  String get defaultDashboardPath => switch (this) {
        PartnerRole.hotelManager => '/partner/hotel/dashboard',
        PartnerRole.tourOperator => '/partner/tour/dashboard',
      };

  /// Representative icon for the role (UI helper)
  IconData get icon => switch (this) {
        PartnerRole.hotelManager => Icons.apartment_outlined,
        PartnerRole.tourOperator => Icons.hiking,
      };

  // Role accent color helpers (fallback to theme when not used directly)
  Color accent(ColorScheme cs) => switch (this) {
        PartnerRole.hotelManager => cs.primary,
        PartnerRole.tourOperator => cs.secondary,
      };

  Gradient accentGradient(ColorScheme cs) => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: switch (this) {
          PartnerRole.hotelManager => [
              cs.primary.withValues(alpha: 0.14),
              cs.primary.withValues(alpha: 0.07),
            ],
          PartnerRole.tourOperator => [
              cs.secondary.withValues(alpha: 0.14),
              cs.secondary.withValues(alpha: 0.07),
            ],
        },
      );

  static PartnerRole? fromStorage(String? code) {
    return switch (code) {
      'hotel' => PartnerRole.hotelManager,
      'tour' => PartnerRole.tourOperator,
      null => null,
      _ => null,
    };
  }

  static PartnerRole? fromLabel(String? label) {
    if (label == null) return null;
    final normalized = label.toLowerCase();
    if (normalized.contains('hotel')) return PartnerRole.hotelManager;
    if (normalized.contains('tour')) return PartnerRole.tourOperator;
    return null;
  }
}
