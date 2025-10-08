import 'package:flutter/material.dart';

// Core brand palette (Rose-based)
class TAColors {
  // Rose scale
  static const rose50 = Color(0xFFFFF1F2);
  static const rose100 = Color(0xFFFFE4E6);
  static const rose200 = Color(0xFFFECDD3);
  static const rose300 = Color(0xFFFDA4AF);
  static const rose400 = Color(0xFFFB7185);
  static const rose500 = Color(0xFFF43F5E);
  static const rose600 = Color(0xFFE11D48); // Primary brand color (Light)
  static const rose700 = Color(0xFFBE123C);
  static const rose800 = Color(0xFF9F1239);
  static const rose900 = Color(0xFF881337);

  // Status
  static const success = Color(0xFF10B981);
  static const successLight = Color(0xFFD1FAE5);
  static const successDark = Color(0xFF047857);

  static const warning = Color(0xFFF59E0B);
  static const warningLight = Color(0xFFFEF3C7);
  static const warningDark = Color(0xFFD97706);

  static const destructive = Color(0xFFEF4444);
  static const destructiveLight = Color(0xFFFEE2E2);
  static const destructiveDark = Color(0xFFDC2626);

  static const info = Color(0xFF3B82F6);
  static const infoLight = Color(0xFFDBEAFE);
  static const infoDark = Color(0xFF2563EB);

  // Pakistani market / payment brands
  static const easyPaisaGreen = Color(0xFF00A651);
  static const jazzCashRed = Color(0xFFED1C24);
  static const hblBlue = Color(0xFF005BAA);
  static const ublGreen = Color(0xFF0F7554);

  // Neutrals
  static const backgroundLight = Color(0xFFFFFFFF);
  static const backgroundSecondaryLight = Color(0xFFF8FAFC);
  static const backgroundTertiaryLight = Color(0xFFF1F5F9);

  static const backgroundDark = Color(0xFF0A0A0A);
  static const backgroundSecondaryDark = Color(0xFF1A1A1A);
  static const backgroundTertiaryDark = Color(0xFF2A2A2A);

  // Content (text)
  static const onLightPrimary = Color(0xFFFFFFFF);
  static const onDarkPrimary = Color(0xFFFFFFFF);

  static const textPrimaryLight = Color(0xFF0F0F0F); // ok-ish near black
  static const textSecondaryLight = Color(0xFF64748B); // Slate 500
  static const textMutedLight = Color(0xFF94A3B8); // Slate 400
  static const textSubtleLight = Color(0xFFCBD5E1); // Slate 300

  static const textPrimaryDark = Color(0xFFFFFFFF);
  static const textSecondaryDark = Color(0xFFE2E8F0); // Slate 200
  static const textMutedDark = Color(0xFFCBD5E1); // Slate 300
  static const textSubtleDark = Color(0xFF94A3B8); // Slate 400

  // Borders / inputs
  static const inputBgLight = Color(0xFFF3F3F5);
  static const inputBgDark = backgroundTertiaryDark;
  static const borderLight = Color(0x1A000000); // rgba(0,0,0,0.1)
  static const borderDark = backgroundTertiaryDark;
  static const borderSubtleLight = Color(0x0D000000); // rgba(0,0,0,0.05)
  static const borderSubtleDark = Color(0xFF1F1F1F);
}

// Gradients as reusable LinearGradients or color lists
class TAGradients {
  static const rosePrimary = [TAColors.rose600, TAColors.rose400];
  static const rosePrimaryHover = [TAColors.rose700, TAColors.rose500];
  static const rosePrimaryActive = [TAColors.rose800, TAColors.rose600];

  static const partner = [Color(0xFF8B5CF6), Color(0xFFEC4899)];
  static const partnerHover = [Color(0xFF7C3AED), Color(0xFFDB2777)];
  static const partnerActive = [Color(0xFF6D28D9), Color(0xFFBE185D)];

  static const success = [TAColors.success, Color(0xFF059669)];
  static const successSubtle = [TAColors.successLight, Color(0xFFA7F3D0)];

  static const warning = [TAColors.warning, TAColors.warningDark];
  static const warningSubtle = [TAColors.warningLight, Color(0xFFFDE68A)];

  static const info = [TAColors.info, TAColors.infoDark];
  static const infoSubtle = [TAColors.infoLight, Color(0xFFBFDBFE)];

  static const luxury = [Color(0xFFFCD34D), Color(0xFFF59E0B), TAColors.destructive];
  static const platinum = [Color(0xFFF8FAFC), Color(0xFFE2E8F0), Color(0xFF94A3B8)];
  static const ocean = [Color(0xFF0EA5E9), Color(0xFF0284C7), Color(0xFF0369A1)];
  static const sunset = [Color(0xFFFF9A9E), Color(0xFFFECFEF), Color(0xFFFECFEF)];
  static const mountain = [Color(0xFF6B7280), Color(0xFF4B5563), Color(0xFF374151)];
  static const desert = [Color(0xFFFED7AA), Color(0xFFFDBA74), Color(0xFFFB923C)];

  static LinearGradient linear(List<Color> colors,
          {Alignment begin = Alignment.topLeft, Alignment end = Alignment.bottomRight}) =>
      LinearGradient(begin: begin, end: end, colors: colors);

  // Glass morphism helpers
  static BoxDecoration glassLight({double radius = 16}) => BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: 0.10),
            Colors.white.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.20),
          width: 1,
        ),
      );

  static BoxDecoration glassDark({double radius = 16}) => BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.black.withValues(alpha: 0.10),
            Colors.black.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.10),
          width: 1,
        ),
      );
}

// Shadows
class TAShadows {
  static const modern = [
    BoxShadow(offset: Offset(0, 10), blurRadius: 25, spreadRadius: -3, color: Color(0x1A000000)),
    BoxShadow(offset: Offset(0, 4), blurRadius: 6, spreadRadius: -2, color: Color(0x0D000000)),
  ];
  static const airbnb = [
    BoxShadow(offset: Offset(0, 6), blurRadius: 16, color: Color(0x1F000000)),
  ];
  static const float = [
    BoxShadow(offset: Offset(0, 20), blurRadius: 25, spreadRadius: -5, color: Color(0x1A000000)),
    BoxShadow(offset: Offset(0, 10), blurRadius: 10, spreadRadius: -5, color: Color(0x0A000000)),
  ];
  static const card1 = [BoxShadow(offset: Offset(0, 1), blurRadius: 3, color: Color(0x1F000000))];
  static const card2 = [BoxShadow(offset: Offset(0, 4), blurRadius: 6, color: Color(0x1F000000))];
  static const card3 = [BoxShadow(offset: Offset(0, 10), blurRadius: 15, color: Color(0x1F000000))];
  static const card4 = [BoxShadow(offset: Offset(0, 20), blurRadius: 25, color: Color(0x26000000))];

  static const modernDark = [
    BoxShadow(offset: Offset(0, 10), blurRadius: 25, spreadRadius: -3, color: Color(0x80000000)),
    BoxShadow(offset: Offset(0, 4), blurRadius: 6, spreadRadius: -2, color: Color(0x4D000000)),
  ];
  static const card1Dark = [BoxShadow(offset: Offset(0, 1), blurRadius: 3, color: Color(0xCC000000))];
  static const card2Dark = [BoxShadow(offset: Offset(0, 4), blurRadius: 6, color: Color(0xCC000000))];
}

// ColorScheme extension for easy access
extension TripAvailColors on ColorScheme {
  List<Color> get rosePrimaryGradient => [TAColors.rose600, TAColors.rose400];
  List<Color> get partnerGradient => [const Color(0xFF8B5CF6), const Color(0xFFEC4899)];
  List<Color> get successGradient => [TAColors.success, const Color(0xFF059669)];

  Color get easyPaisaGreen => TAColors.easyPaisaGreen;
  Color get jazzCashRed => TAColors.jazzCashRed;
  Color get hblBlue => TAColors.hblBlue;
  Color get ublGreen => TAColors.ublGreen;

  Color get warningColor => TAColors.warning;
  Color get infoColor => TAColors.info;
  Color get successColor => TAColors.success;
}
