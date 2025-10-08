# Drift Seeding Plan

When introducing Drift for local storage:

- Create `app/db/app_database.dart` with tables for `packages`, `hotels`, `bookings`.
- Add a `seed()` function that reads JSON from `assets/data/` using `MockDataLoader` and inserts into tables inside a transaction.
- Call `await db.seed()` as part of repository `init()` in debug/profile builds.
- Gate seeding behind a flag (e.g. `enableLocalSeeding` in `--dart-define`) to avoid accidental prod seeding.
