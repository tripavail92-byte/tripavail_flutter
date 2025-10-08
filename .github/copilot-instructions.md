# Copilot Instructions — TripAvail Flutter

Purpose: Give AI coding agents the context to be productive in this repo quickly. Keep suggestions aligned with the architecture, conventions, and workflows actually used here.

## Architecture at a glance
- Entrypoint and DI: `lib/main.dart` wraps the app in `ProviderScope` (Riverpod 3). Top app widget is `TripAvailApp` in `lib/app/app.dart`.
- Routing: `go_router` with a root `ShellRoute` in `lib/app/router/app_router.dart`. Feature routes are split by audience:
  - Traveler: `lib/app/router/traveler_routes.dart` (/, /hotels, /tours, /messages)
  - Partner (hotel manager): `lib/app/router/hotel_manager_routes.dart`
  - Partner (tour operator): `lib/app/router/tour_operator_routes.dart`
  - Standalone: `/profile`, `/partner/become`
- Shell: `lib/features/shell/root_scaffold.dart` provides AppBar, Drawer variants, and bottom NavigationBar. It listens to Riverpod notifiers for drawer open and partner mode.
- State management: Flutter Riverpod v3 Notifier API. Examples: `themeModeProvider`, `partnerModeProvider`, `partnerRoleProvider`, `openDrawerRequestProvider`.
- Theme system: Tokens in `lib/app/theme/design_tokens.dart`, color schemes in `color_schemes.dart`, and wiring in `app_theme.dart`. Uses Material 3.
- Data layer (demo): `lib/features/traveler/data/profile_repository.dart` uses `shared_preferences` for local persistence. JSON helpers in models (manual toJson/fromJson). Mock asset loader in `lib/features/partner/shared/data/mock_data_loader.dart` for `assets/data/*`.

## Key conventions and patterns
- Riverpod usage:
  - UI: `ConsumerWidget`/`ConsumerStatefulWidget`; access state with `ref.watch(...)`.
  - Imperative actions: use `ref.read(provider.notifier)` for mutations (e.g., theme toggle, partner mode).
  - Guard against using `ref` after `await` inside widgets; capture notifiers before awaits (see `PartnerService.switchBackToTraveler`).
- Routing patterns:
  - Use `context.go('/path')` to navigate; routes are declared centrally in the router files.
  - Page transitions use `CustomTransitionPage` with a fade helper for consistency; follow the existing pattern when adding routes.
  - Root shell computes selected tab from the current location; keep paths in sync with `_indexForLocation` in `RootScaffold`.
- Theming:
  - Prefer tokens (`TAColors`, `TAGradients`, `TAShadows`) instead of ad-hoc colors.
  - Example: `decoration: TAGradients.glassLight(radius: 16)` or `TAGradients.linear(TAGradients.rosePrimary)`.
- Persistence:
  - `ThemeMode` is persisted under `themeMode` key in SharedPreferences via `ThemeModeNotifier`.
  - User profile is cached under `ta_user_profile` via `ProfileRepository`.

## Developer workflows
- Get started (Windows PowerShell):
  - `flutter pub get`; `flutter analyze`; `flutter run`
- Codegen: Freezed/json_serializable are listed but not used yet; most models are handwritten. Do not add `part *.g.dart` unless you also configure build_runner.
- Linting: `analysis_options.yaml` extends `flutter_lints`. Also includes `riverpod_lint` and `custom_lint` in dev deps; if you add new providers, prefer Riverpod 3 Notifier patterns.
- Assets: Declared under `assets/data/` in `pubspec.yaml`. Load with `rootBundle.loadString(...)` (see `MockDataLoader`). Keep paths under `assets/`.

## How to add a feature (concrete example)
- Add a Traveler page with routing and Riverpod state:
  1) Create page under `lib/features/<area>/presentation/pages/my_page.dart` as `ConsumerWidget`.
  2) Register route in `lib/app/router/traveler_routes.dart` using the existing `CustomTransitionPage` fade.
  3) If state is needed, add providers in `presentation/providers/` and/or a repository in `data/`.
  4) Use tokens from `lib/app/theme/design_tokens.dart` for visuals.

## Edge cases and gotchas
- Initial route: README states initial route opens `/profile`, but router `initialLocation` is `'/'`. Adjust docs or code if you rely on `/profile` as start.
- Partner mode affects shell UI and drawers; when toggling roles/mode, update both providers and consider navigation (see `PartnerService`).
- Don’t block UI with long `await` in build; use providers/FutureProviders and invalidate via `ref.invalidate(provider)` when refreshing (as in Traveler Profile page).

## File map for quick orientation
- App: `lib/app/app.dart`, `lib/main.dart`
- Router: `lib/app/router/*`
- Theme: `lib/app/theme/*`
- Shell (scaffold/drawers): `lib/features/shell/root_scaffold.dart`
- Traveler: `lib/features/traveler/...`
- Partner shared: `lib/features/partner/shared/...`

If unsure, search for `ref.watch(` to find state flows or `GoRoute(` to locate navigation entries.
