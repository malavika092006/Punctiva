# Punctiva — Implementation Plan

> **App name:** Punctiva  
> **Platform:** Flutter (Dart), Material 3 (Android & Web preview)  
> **Working folder:** `Source-Code/`  
> **Themes:** Light & Dark (Material 3 `ColorScheme.fromSeed`)  
> **Persistence:** Offline-first (local JSON / `shared_preferences`, no login required)

---

## 1. Application Objectives

- **Statement:** Punctiva is an offline-first punctuation learning and practice mobile app built for students, writers, and language learners who want to master English punctuation rules through concise lessons and interactive drills.
- **Outcome:** Opening the app takes the user straight to a clean dashboard showing daily learning progress, streak, and quick access to structured punctuation lessons, interactive quizzes, a sentence-fixing practice mode, and bookmarked rules—with all progress saved locally on the device.
- **Core Goals:**
  - Teach essential English punctuation marks (`.` `,` `;` `:` `?` `!` `'` `"` `—` `-` `()` `...`) with clear rules, before/after examples, and common mistakes.
  - Reinforce understanding through instant-feedback quizzes and interactive punctuation-placement exercises.
  - Track streaks, mastery per punctuation mark, quiz history, and bookmarks 100% offline.
  - Deliver a calm, editorial reading experience in both light and dark Material 3 themes.

---

## 2. Screen Descriptions

| Screen | File | One-line Description |
|---|---|---|
| **Home Dashboard** | `home_screen.dart` | Shows daily greeting, streak card, overall mastery ring, "Continue Learning" card, quick-practice shortcuts, and today's Punctuation Tip. |
| **Learn (Rules Catalog)** | `learn_screen.dart` | Displays filterable/searchable cards for all 12 punctuation marks with category chips, mastery progress bars, and bookmark toggles. |
| **Lesson Detail** | `lesson_detail_screen.dart` | Presents a single mark's rule explanation, correct vs. incorrect examples, quick tips, bookmark action, "Mark Complete" toggle, and "Practice This Mark" CTA. |
| **Practice Hub** | `practice_hub_screen.dart` | Offers practice modes: Quick Quiz (5/10/15 Qs), Fix-the-Sentence drills, Category Challenge, and Mistake Review (previously missed items). |
| **Quiz Session** | `quiz_session_screen.dart` | Runs an interactive multiple-choice or tap-to-punctuate session with progress bar, instant explanation banner, score counter, and next button. |
| **Quiz Results** | `quiz_results_screen.dart` | Summarizes session score, accuracy, XP/streak update, per-question explanation review, and Retry / Back to Hub actions. |
| **Progress & Stats** | `progress_screen.dart` | Visualizes weekly activity bars, current/best streak, total questions answered, accuracy rate, and per-mark mastery breakdown. |
| **Settings** | `settings_screen.dart` | Controls Light / Dark / System theme mode, daily goal target, sound/haptic feedback toggle, font size preference, and reset progress confirmation. |

---

## 3. Bottom Navigation

Persistent Material 3 `NavigationBar` with **4 primary destinations**:

| Index | Label | Icon (Outlined / Filled) | Root Screen |
|---|---|---|---|
| 0 | **Home** | `home_outlined` / `home` | `HomeScreen` |
| 1 | **Learn** | `menu_book_outlined` / `menu_book` | `LearnScreen` |
| 2 | **Practice** | `quiz_outlined` / `quiz` | `PracticeHubScreen` |
| 3 | **Progress** | `insights_outlined` / `insights` | `ProgressScreen` |

- `LessonDetailScreen`, `QuizSessionScreen`, `QuizResultsScreen`, and `SettingsScreen` (reachable from the top AppBar gear icon) open as pushed routes without cluttering the bottom bar.

---

## 4. UI Design & Colour Theme

Built with **Material 3** (`useMaterial3: true`), supporting **Light**, **Dark**, and **System** theme modes.

### Colour Palette

| Role | Light Theme | Dark Theme | Purpose |
|---|---|---|---|
| **Primary (Editorial Indigo)** | `#3949AB` | `#9FA8DA` | Active nav, primary CTAs, progress rings |
| **Secondary (Teal Ink)** | `#00796B` | `#80CBC4` | Mastery badges, completed lessons |
| **Tertiary (Amber Highlight)** | `#D97706` | `#FBBF24` | Streaks, tips, bookmarks |
| **Background / Surface** | `#F8F7F4` (Warm Paper) | `#12131A` (Ink Night) | Comfortable reading background |
| **Card / Surface Container** | `#FFFFFF` | `#1C1E29` | Lesson cards, quiz tiles, stats panels |
| **Correct / Success** | `#1B8A5A` | `#5FD19B` | Right-answer feedback & examples |
| **Error / Incorrect** | `#C62828` | `#EF9A9A` | Wrong-answer feedback & common mistakes |
| **Text Primary** | `#1A1C23` | `#ECEEF4` | Headlines, body prose |
| **Text Muted** | `#5B6170` | `#9AA0B4` | Subtitles, metadata, captions |

### Typography & Component Guidelines
- **Headings / Display:** Clean serif-inspired emphasis for punctuation glyphs (`fontSize: 32–40` bold on mark badges).
- **Body / UI:** High-readability sans-serif with generous line height (`1.45`) for sentence examples.
- **Shapes:** Rounded cards (`BorderRadius.circular(16)`), pill chips (`BorderRadius.circular(999)`), subtle 1px hairline borders instead of heavy shadows.
- **Spacing:** Consistent `8 / 12 / 16 / 24 px` grid with comfortable tap targets (`>= 48dp`).

---

## 5. Data Models

Located under `Source-Code/lib/models/`:

### `PunctuationRule`
- `String id` — unique slug (e.g., `comma`, `semicolon`)
- `String symbol` — visual glyph (e.g., `,`, `;`, `—`)
- `String name` — display name (e.g., `Comma`)
- `String category` — `End Marks` | `Pauses & Lists` | `Quotes & Notes` | `Connectors`
- `String shortSummary` — one-line rule preview
- `String explanation` — clear multi-line rule guide
- `List<ExamplePair> examples` — `incorrect`, `correct`, `note`
- `List<String> commonMistakes` — pitfalls to avoid

### `ExamplePair`
- `String incorrect`
- `String correct`
- `String note`

### `PracticeQuestion`
- `String id`
- `String ruleId` — links back to `PunctuationRule`
- `QuestionType type` — `multipleChoice` | `fixSentence`
- `String prompt` — instruction or sentence with missing punctuation
- `List<String> options` — answer choices (2–4 options)
- `int correctIndex` — index into `options`
- `String explanation` — shown immediately after answering

### `QuizAttempt`
- `String id`
- `String mode` — `quickQuiz` | `fixSentence` | `rulePractice` | `mistakeReview`
- `String? ruleId` — optional filter when practicing one mark
- `DateTime completedAt`
- `int totalQuestions`
- `int correctAnswers`
- `List<String> missedQuestionIds`

### `UserProgress`
- `Set<String> completedRuleIds`
- `Set<String> bookmarkedRuleIds`
- `Set<String> missedQuestionIds`
- `Map<String, int> ruleCorrectCounts`
- `Map<String, int> ruleAttemptCounts`
- `List<QuizAttempt> attemptHistory`
- `int currentStreak`
- `int bestStreak`
- `DateTime? lastActiveDate`
- `int dailyGoal` (default `10` questions/day)
- `Map<String, int> dailyActivity` (`YYYY-MM-DD -> questions answered`)

### `AppSettings`
- `ThemeMode themeMode` (`system` | `light` | `dark`)
- `int dailyGoal` (`5` | `10` | `15` | `20`)
- `bool hapticsEnabled`
- `double fontScale` (`0.9` | `1.0` | `1.15`)

---

## 6. Offline Local Storage

- **100% Offline-First:** All punctuation lessons and practice questions ship bundled in Dart data files (`lib/data/`), so the app works immediately with zero network calls or login.
- **Persistence Layer:** `shared_preferences` storing compact JSON-encoded payloads (works cleanly on both **Android** and **Web/Chrome** with zero native build friction).
  - `punctiva_progress_v1` → serialized `UserProgress`
  - `punctiva_settings_v1` → serialized `AppSettings`
- **Repository Abstraction:** `StorageService` wraps `SharedPreferences` behind typed `loadProgress()`, `saveProgress()`, `loadSettings()`, `saveSettings()`, and `resetAll()` methods so unit/widget tests can easily inject in-memory mocks (`SharedPreferences.setMockInitialValues({})`).
- **State Management:** Built-in `ChangeNotifier` + `ListenableBuilder` via `PunctivaController` (lightweight, zero unnecessary dependencies, fast to compile and easy to test).

---

## 7. Flutter Folder Structure

Inside `Source-Code/lib/`:

```text
Source-Code/
  lib/
    main.dart                         # App entry, theme & root NavigationBar shell
    app.dart                          # MaterialApp wiring, themeMode, routes
    core/
      theme/
        app_theme.dart                # Material 3 light & dark ThemeData
        app_colors.dart               # Semantic palette constants
      constants/
        app_strings.dart              # Shared labels & storage keys
    models/
      punctuation_rule.dart           # PunctuationRule & ExamplePair models
      practice_question.dart          # PracticeQuestion & QuestionType
      quiz_attempt.dart               # QuizAttempt summary model
      user_progress.dart              # UserProgress + JSON serialization
      app_settings.dart               # AppSettings + JSON serialization
    data/
      punctuation_rules_data.dart     # Curated 12-mark lesson catalog
      practice_questions_data.dart    # 36+ MC & Fix-the-Sentence questions
    services/
      storage_service.dart            # Offline SharedPreferences JSON persistence
    state/
      punctiva_controller.dart        # ChangeNotifier for progress, streaks & settings
    widgets/
      mark_badge.dart                 # Styled large punctuation symbol tile
      progress_ring.dart              # Mastery circular indicator
      stat_card.dart                  # Reusable dashboard/stats card
      option_tile.dart                # Quiz answer button with feedback states
      empty_state.dart                # Friendly empty/filter state widget
    screens/
      home_screen.dart                # Tab 0: Dashboard
      learn_screen.dart               # Tab 1: Rules catalog & search/filter
      lesson_detail_screen.dart       # Rule lesson & examples view
      practice_hub_screen.dart        # Tab 2: Mode selector
      quiz_session_screen.dart        # Interactive quiz / sentence-fix runner
      quiz_results_screen.dart        # Score & answer explanations
      progress_screen.dart            # Tab 3: Streaks, weekly chart, mastery
      settings_screen.dart            # Theme, daily goal, reset progress
  test/
    models_test.dart                  # JSON serialization & progress logic tests
    controller_test.dart              # Streaks, mastery & persistence tests
    widget_test.dart                  # App navigation, theme & quiz flow smoke tests
```

---

## 8. Six Development Milestones

| Milestone | Deliverable | Screenshot |
|---|---|---|
| **M1 — Foundation, Theme & Navigation** | Scaffold Flutter project in `Source-Code/`, add `shared_preferences`, Material 3 light/dark `AppTheme`, data models, `StorageService`, `PunctivaController`, and 4-tab `NavigationBar` shell with placeholder cards. | `assets/screenshots/01-home-shell.png` |
| **M2 — Home Dashboard & Daily Tips** | Curated 12 punctuation rules & 36+ questions in `lib/data/`, complete `HomeScreen` with greeting, streak card, mastery ring, Continue Learning card, quick-practice shortcuts, and Daily Punctuation Tip. | `assets/screenshots/02-home-dashboard.png` |
| **M3 — Learn Catalog & Lesson Detail** | Full `LearnScreen` with search, category filter chips, mastery bars, and bookmarking, plus `LessonDetailScreen` with incorrect/correct examples, common mistakes, Mark Complete toggle, and Practice This Mark button. | `assets/screenshots/03-learn-lesson.png` |
| **M4 — Practice Hub & Interactive Quiz** | `PracticeHubScreen` (Quick Quiz, Fix-the-Sentence, Category Challenge, Mistake Review), `QuizSessionScreen` with instant explanation feedback, and `QuizResultsScreen` with score summary and review list. | `assets/screenshots/04-practice-quiz.png` |
| **M5 — Progress Analytics & Streaks** | `ProgressScreen` showing current/best streak, daily goal progress bar, 7-day activity bar chart, overall accuracy, and per-mark mastery list with jump-to-lesson navigation. | `assets/screenshots/05-progress-stats.png` |
| **M6 — Settings, Dark Mode & Polish** | `SettingsScreen` (Light/Dark/System theme switcher, daily goal selector, haptics toggle, font scale, reset confirmation), dark theme polish, edge-case handling, and full test coverage. | `assets/screenshots/06-settings-dark-mode.png` |

---

## 9. Testing Procedures

Run inside `Source-Code/` at **every milestone (M1–M6)**:

1. **Static analysis:**
   ```powershell
   flutter analyze
   ```
   Must report **0 errors** (and clean warnings where possible).
2. **Automated tests:**
   ```powershell
   flutter test
   ```
   - `models_test.dart`: verifies `toJson` / `fromJson` round-trips for `UserProgress`, `QuizAttempt`, and `AppSettings`.
   - `controller_test.dart`: verifies streak calculation, daily activity counters, bookmarking, lesson completion, missed-question tracking, and persistence via `SharedPreferences.setMockInitialValues({})`.
   - `widget_test.dart`: verifies 4-tab navigation, rule search/filter, completing a lesson, answering a quiz question, and switching Light/Dark theme.
3. **Final Release Verification (Step 5):**
   - `flutter analyze` and `flutter test`
   - `flutter build apk --release` → copy to `apk/punctiva-1.0.0.apk`
   - `flutter build appbundle --release` → copy to `apk/punctiva-1.0.0.aab`
   - Report sizes (do **not** commit `.apk`/`.aab` unless requested).

---

## 10. Screenshot Requirements

- Capture **one real screenshot per milestone (M1–M6)** into `assets/screenshots/NN-short-name.png` (`01` through `06`).
- Run the app in Chrome:
  ```powershell
  cd Source-Code
  flutter run -d chrome --web-port=8080
  ```
- Keep Chrome focused and maximized on the primary display, then capture using the PowerShell `CopyFromScreen` snippet from `PROMPT.md`:
  ```powershell
  Add-Type -AssemblyName System.Windows.Forms,System.Drawing
  $b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
  $bmp = New-Object System.Drawing.Bitmap $b.Width, $b.Height
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.CopyFromScreen($b.Location, [System.Drawing.Point]::Empty, $b.Size)
  $bmp.Save("assets\screenshots\NN-short-name.png")
  ```
- Reference the captured filename inside that milestone's `CHANGELOG.md` entry. If capture ever fails, record `"screenshot not captured"` honestly — never fabricate or reuse an older image.

---

## Risks & Open Questions

- **Package organization ID:** Defaulting to `com.example.punctiva` in Step 3 (`flutter create . --project-name punctiva --org com.example --platforms=android,web`) unless you prefer a custom org ID.
- **No connected Android device currently:** Development previews and screenshots will run in Chrome (`-d chrome --web-port=8080`); Android APK/AAB release builds will still be compiled and verified via the installed Android SDK 36 toolchain.
- **Large binaries:** `apk/punctiva-1.0.0.apk` and `.aab` will be generated in Step 5 and reported without committing them to Git.
