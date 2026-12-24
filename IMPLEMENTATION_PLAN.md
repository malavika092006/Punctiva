# IMPLEMENTATION_PLAN — Punctiva

> Step 2 deliverable. No application code is written until this plan is approved.

## 1. Goal

**App name:** Punctiva (project name `punctiva`, package id `com.example.punctiva`, version `1.0.0`).

**Statement (proposed — PROMPT.md placeholders were not filled in):**
Punctiva is an offline-first punctuality tracker for students and working professionals who want to
show up on time. It lets you schedule commitments, check in when you arrive, and see how reliable
you are.

**Outcome (proposed):**
Opening the app shows today's commitments with one-tap check-in, a live punctuality streak and
score, and lets you add or edit a commitment and see your history and stats — no login, no internet
required.

**Template:** Common-Template (PROMPT.md). Working folder: `Source-Code/`.

---

## 2. Screens and bottom navigation

Bottom navigation (`NavigationBar`, Material 3) — 4 destinations:

| Tab | Screen | One-line purpose |
|---|---|---|
| Today | `TodayScreen` | Today's commitments in time order, one-tap check-in, day summary and streak banner. |
| Schedule | `ScheduleScreen` | All commitments list with search/filter, add, edit and delete. |
| Insights | `InsightsScreen` | Punctuality score, on-time/late/missed counts, streaks, last-7-days chart, category breakdown. |
| Settings | `SettingsScreen` | Theme mode (system/light/dark), grace period, load sample data, clear data, about. |

Secondary screen: `CommitmentFormScreen` (pushed from Schedule) — add/edit a commitment with
validation (title required, date/time picker, category, optional notes).

---

## 3. Data model and local persistence (offline-first)

No login, no backend, no network calls. All data lives on-device.

**Models** (`lib/data/models/`):

- `Commitment`
  - `id` (String — timestamp + counter, no uuid dependency)
  - `title` (String, required, trimmed, 1–80 chars)
  - `category` (enum: `classSession`, `work`, `personal`, `appointment`, `other`)
  - `scheduledAt` (DateTime — stored as UTC ISO-8601, displayed local)
  - `notes` (String, optional)
  - `createdAt` (DateTime, UTC)
- `CheckIn`
  - `commitmentId` (String)
  - `checkedInAt` (DateTime, UTC)
  - `status` (enum: `onTime`, `late`)
  - `minutesLate` (int, 0 when on time)
- `AppSettings`
  - `themeMode` (`system` | `light` | `dark`, default `system`)
  - `graceMinutes` (int, default `5` — check-in up to `scheduledAt + graceMinutes` counts as on time)
  - `schemaVersion` (int, default `1`)
- `PunctualityStats` (derived, not persisted): total, onTime, late, missed, onTimeRate, currentStreak,
  bestStreak, last7Days counts, per-category totals.

**Status rules** (pure logic in `lib/domain/`):

- No check-in and `now < scheduledAt` → `upcoming`
- No check-in and `scheduledAt <= now <= scheduledAt + grace` → `due` (can check in on time)
- No check-in and `now > scheduledAt + grace` → `overdue` (checking in now records `late`)
- Checked in with `checkedInAt <= scheduledAt + grace` → `onTime`
- Checked in later → `late`
- No check-in and the commitment's local day has ended → `missed` (counts against the score)

**Persistence** (`lib/data/local/`):

- `shared_preferences` as the offline store (works on Android and Web, no native setup).
- Keys: `punctiva.schemaVersion`, `punctiva.commitments`, `punctiva.checkIns`, `punctiva.settings`
  (JSON-encoded strings).
- `LocalStore` interface with `SharedPreferencesLocalStore` (production) and `InMemoryLocalStore`
  (tests).
- `CommitmentRepository` / `SettingsRepository` read/write JSON and migrate by `schemaVersion`.
- `AppController extends ChangeNotifier` loads once at startup, exposes immutable state and actions
  (`addCommitment`, `updateCommitment`, `deleteCommitment`, `checkIn`, `updateSettings`,
  `loadSampleData`, `clearData`), and persists after every mutation.
- First launch: empty state with "Add commitment" and "Load sample data" actions.
- Dependencies: `shared_preferences`, `intl` only. No notification plugin (keeps Web + Android
  reliable and offline).

---

## 4. Theme and `lib/` structure

**Theme:** Material 3 (`useMaterial3: true`), `ColorScheme.fromSeed` with a deep indigo seed
(`0xFF3F51B5`), both `light` and `dark` themes, persisted `themeMode`. Typography, cards, chips and
buttons follow M3 defaults; shared spacing/radius constants in `app_theme.dart`.

```
lib/
├── main.dart                          # WidgetsFlutterBinding, init store + AppController, runApp
├── app.dart                           # MaterialApp: themes, themeMode, home: AppShell
├── core/
│   ├── constants/app_constants.dart   # app name, version, default grace, storage keys
│   ├── theme/app_theme.dart           # light/dark M3 ThemeData, seed color, shared styles
│   └── utils/date_time_utils.dart     # UTC/local conversion, day bounds, friendly formatting
├── domain/
│   ├── check_in_evaluator.dart        # pure status rules (upcoming/due/overdue/onTime/late/missed)
│   └── punctuality_calculator.dart    # pure stats: rate, streaks, last-7-days, per-category
├── data/
│   ├── models/
│   │   ├── commitment.dart            # Commitment + Category enum + JSON
│   │   ├── check_in.dart              # CheckIn + Status enum + JSON
│   │   ├── app_settings.dart          # AppSettings + ThemeMode option + JSON
│   │   └── punctuality_stats.dart     # Derived stats value object
│   ├── local/
│   │   ├── local_store.dart           # Key/value storage interface
│   │   └── shared_preferences_local_store.dart
│   ├── repositories/
│   │   ├── commitment_repository.dart # Load/save commitments + check-ins, schema migration
│   │   └── settings_repository.dart
│   └── seed/sample_data.dart          # Realistic demo commitments for empty states/screenshots
├── state/
│   └── app_controller.dart            # ChangeNotifier: state, actions, persistence
├── features/
│   ├── today/today_screen.dart        # Today tab: summary, streak, commitment cards, check-in
│   ├── schedule/
│   │   ├── schedule_screen.dart       # Schedule tab: list, search/filter, FAB add
│   │   └── commitment_form_screen.dart# Add/edit form with validation
│   ├── insights/insights_screen.dart  # Insights tab: score, counts, chart, categories
│   └── settings/settings_screen.dart  # Settings tab: theme, grace, data actions, about
└── widgets/
    ├── app_shell.dart                 # Scaffold + NavigationBar + IndexedStack tabs
    ├── commitment_card.dart           # Reusable card with status, time, check-in action
    ├── status_chip.dart               # Colored status pill
    ├── empty_state.dart               # Illustration-free empty state with actions
    └── week_bar_chart.dart            # Lightweight 7-day bar chart (plain widgets, no chart dep)
```

`test/` mirrors the logic: `domain/check_in_evaluator_test.dart`,
`domain/punctuality_calculator_test.dart`, `data/model_serialization_test.dart`,
`data/repository_test.dart` (in-memory store), `widget/app_shell_test.dart`,
`widget/check_in_flow_test.dart`.

---

## 5. Milestones (M1–M6)

Each milestone is a working, `flutter analyze`-clean, `flutter test`-passing increment and one commit
checkpoint (2 commits via the agent: change + changelog).

| Milestone | Delivers | Screenshot (`assets/screenshots/`) | Verification |
|---|---|---|---|
| **M1 — App shell & theme** | `app.dart`, M3 light/dark theme, `AppShell` with 4-destination `NavigationBar`, placeholder screens for Today/Schedule/Insights/Settings. | `01-app-shell.png` | `flutter analyze` 0 issues; `flutter test` (widget test: 4 destinations render and switch). |
| **M2 — Data layer & Schedule CRUD** | Models + JSON, `LocalStore`/SharedPreferences, repositories, `AppController`; Schedule list with add/edit/delete form, validation, category picker, empty state with "Load sample data". Data survives restart. | `02-schedule.png` | analyze + test (serialization round-trip, repository with in-memory store, form validation). |
| **M3 — Today dashboard & check-in** | Today tab: today's commitments sorted by time, one-tap check-in, on-time/late via grace period, status chips, day summary, streak banner; check-in persisted. | `03-today-dashboard.png` | analyze + test (evaluator boundaries: on time at exactly `scheduledAt + grace`, late after, missed after day end; streak calculation). |
| **M4 — Insights & statistics** | Punctuality `%`, on-time/late/missed totals, current and best streak, last-7-days bar chart, per-category breakdown, empty state when no history. | `04-insights.png` | analyze + test (calculator: filters, rates, 7-day buckets, best/current streak edge cases). |
| **M5 — Settings & data controls** | Theme mode selector (system/light/dark) applied live and persisted, grace period setting, load sample data, clear-all with confirmation dialog, about/version; polished empty/error states. | `05-settings.png` | analyze + test (settings persistence, grace-period override changes check-in status, clear data). |
| **M6 — Dark mode, search/filter & polish** | Dark-theme pass across all screens, Schedule search box + category filter chips, automatic `missed` status for past unchecked commitments, widget tests for check-in flow, `Source-Code/README.md` usage notes. | `06-dark-mode.png` | analyze 0 issues + full `flutter test`; final verification repeated in Step 5. |

Screenshot order (5–6 development screenshots, captured full-primary-screen from Chrome via
`flutter run -d chrome --web-port=8080`): `01-app-shell.png`, `02-schedule.png`,
`03-today-dashboard.png`, `04-insights.png`, `05-settings.png`, `06-dark-mode.png`. Each is
referenced in that checkpoint's changelog entry; if capture fails the changelog says
"screenshot not captured" — never fabricated.

---

## 6. Verification at every milestone

1. `flutter analyze` → 0 errors/issues; paste real output in chat.
2. `flutter test` → all tests pass; paste real output in chat; add tests for the logic introduced
   in that milestone.
3. Run on Chrome (`flutter run -d chrome --web-port=8080`), confirm the new state works, capture
   exactly one screenshot into `assets/screenshots/NN-short-name.png`.
4. Commit checkpoint: list changed files, propose message, wait for the user's reply, then commit
   via the `commit-progression-changelog-builder` skill (primary commit + separate
   `docs(changelog): record progression for <hash>` commit) and push to `origin`.

**Release (Step 5):** final analyze/test, `flutter build apk --release` →
`apk/punctiva-1.0.0.apk`, `flutter build appbundle --release` → `apk/punctiva-1.0.0.aab`, report
sizes (do not commit binaries), keylogger check via `setup\keylogger\Windows\check.ps1`, final
report.

---

## 7. Risks and open questions

1. **Statement/Outcome were placeholders** in PROMPT.md. The proposals in section 1 are used unless
   you replace them; the app scope is built around them.
2. **Missing tools (from Step 1 audit):** `flutter`, `dart`, `python`, `adb` are not installed or
   not on PATH. Step 3 (`flutter create`), every analyze/test, screenshots, release builds, and the
   changelog script's Python dependency are blocked until Flutter SDK (and Python for the script,
   plus Android SDK/ADB for APK work) are installed. Nothing will be faked.
3. **Commit count:** the template expects 20 commits from 10 checkpoints × 2. Step 1 was read-only
   and produced no file changes, so no audit commit will be created (no padding). If a milestone is
   genuinely too large for one checkpoint it will be split into two to reach the target honestly.
4. **SharedPreferences storage limits:** fine for a personal tracker (hundreds of commitments); a
   `schemaVersion` field allows a later migration to SQLite/Hive if needed.
5. **No notifications:** check-in is manual and in-app to stay reliable offline on Web and Android.
   Local notifications could be added later as a separate increment.
6. **Release signing:** Flutter's default debug signing is used for release builds (noted in
   `apk/README.md`); a production keystore is out of scope for this template build.
7. **Timezone handling:** all timestamps stored in UTC, day boundaries computed in local time;
   tests set explicit times to avoid flakiness.
