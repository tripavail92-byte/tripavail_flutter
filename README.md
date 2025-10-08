# TripAvail Flutter

[![CI](https://github.com/tripavail92-byte/tripavail_flutter/actions/workflows/ci.yml/badge.svg)](https://github.com/tripavail92-byte/tripavail_flutter/actions/workflows/ci.yml)

This is the fresh TripAvail Flutter app. The initial route opens the Traveler Profile at `/profile`.

## Quick start

1. Fetch deps and analyze

	 - Windows PowerShell
		 - `flutter pub get`
		 - `flutter analyze`

2. Run

	 - Select a device/emulator in VS Code or run:
		 - `flutter run`

The app should launch directly to the Traveler Profile page.

## Notes

- Router: `lib/app/router/app_router.dart` (initialLocation set to `/profile`)
- Main widget: `lib/app/app.dart`
- Traveler profile UI: `lib/features/traveler/presentation/pages/traveler_profile_page.dart`

## 🎨 Color system & design tokens

The TripAvail color system is implemented with brand tokens, semantic colors, gradients, and shadows.

- Tokens: `lib/app/theme/design_tokens.dart`
	- Palette: Rose (50–900), status colors, neutrals, borders/inputs
	- Gradients: brand/partner/success/warning/info + decorative sets
	- Shadows: modern, card elevations, dark variants
	- ColorScheme extension: quick access to gradients and status colors
- Color schemes: `lib/app/theme/color_schemes.dart`
	- Light uses Rose 600 as primary; Dark uses Rose 400 as primary
	- Uses modern Material fields (surface/surfaceContainerHighest, etc.)
- Theme: `lib/app/theme/app_theme.dart`
	- Applies the color schemes and wires tokens into common components (e.g., inputs)

### Usage examples

- Brand gradient background:

	```dart
	import 'package:flutter/material.dart';
	import 'package:tripavail_flutter/app/theme/design_tokens.dart';

	Container(
		decoration: BoxDecoration(
			gradient: TAGradients.linear(TAGradients.rosePrimary),
			borderRadius: BorderRadius.circular(12),
			boxShadow: TAShadows.card2,
		),
		child: ...,
	);
	```

- Access via ColorScheme extension:

	```dart
	final cs = Theme.of(context).colorScheme;
	final colors = cs.rosePrimaryGradient; // List<Color>
	```

- Glass morphism container (light):

	```dart
	Container(
		decoration: TAGradients.glassLight(radius: 16),
		child: ...,
	);
	```
