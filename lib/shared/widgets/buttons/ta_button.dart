import 'package:flutter/material.dart';
import 'package:tripavail_flutter/app/theme/design_tokens.dart';

enum TARole {
  traveler,
  hotelManager,
  tourOperator,
}

enum TAButtonKind { filled }

typedef TAOnPressed = void Function()?;

class TAButton extends StatelessWidget {
  const TAButton({
    super.key,
    required this.role,
    required this.onPressed,
    required this.child,
    this.kind = TAButtonKind.filled,
    this.height = 48,
    this.radius = 12,
    this.padding,
  });

  final TARole role;
  final TAOnPressed onPressed;
  final Widget child;
  final TAButtonKind kind;
  final double height;
  final double radius;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = _backgroundColors(cs);
    final shadow = _shadow();

    final decoration = _decoration(colors);

    final content = DefaultTextStyle.merge(
      style: TextStyle(
        color: _foregroundColor(cs),
        fontWeight: FontWeight.w600,
      ),
      child: IconTheme.merge(
        data: IconThemeData(color: _foregroundColor(cs), size: 20),
        child: child,
      ),
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOutCubic,
      height: height,
      decoration: decoration.copyWith(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: shadow,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(radius),
          onTap: onPressed,
          splashColor: Colors.white.withValues(alpha: 0.08),
          highlightColor: Colors.white.withValues(alpha: 0.04),
          child: Padding(
            padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
            child: Center(child: content),
          ),
        ),
      ),
    );
  }

  // Background colors/gradient depending on role.
  List<Color>? _backgroundColors(ColorScheme cs) {
    switch (role) {
      case TARole.traveler:
        return cs.rosePrimaryGradient;
      case TARole.hotelManager:
        return cs.partnerGradient;
      case TARole.tourOperator:
        return null; // solid color from scheme
    }
  }

  // Button decoration: gradient for travelers/hotel managers, solid for tour operator.
  BoxDecoration _decoration(List<Color>? colors) {
    if (role == TARole.tourOperator || colors == null) {
      return BoxDecoration(color: TAColors.tourCoral);
    }
    return BoxDecoration(
      gradient: TAGradients.linear(colors),
    );
  }

  // Foreground contrast color
  Color _foregroundColor(ColorScheme cs) {
    return Colors.white;
  }

  // Role-based button shadows
  List<BoxShadow> _shadow() {
    switch (role) {
      case TARole.traveler:
        return TAShadows.buttonTravelers;
      case TARole.hotelManager:
        return TAShadows.buttonHotelManagers;
      case TARole.tourOperator:
        return TAShadows.buttonTourOperators;
    }
  }
}

// Convenience builders
class TAButtons {
  static TAButton traveler({Key? key, required TAOnPressed onPressed, required Widget child}) =>
      TAButton(key: key, role: TARole.traveler, onPressed: onPressed, child: child);

  static TAButton hotelManager({Key? key, required TAOnPressed onPressed, required Widget child}) =>
      TAButton(key: key, role: TARole.hotelManager, onPressed: onPressed, child: child);

  static TAButton tourOperator({Key? key, required TAOnPressed onPressed, required Widget child}) =>
      TAButton(key: key, role: TARole.tourOperator, onPressed: onPressed, child: child);
}
