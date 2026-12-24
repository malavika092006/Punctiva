# Punctiva

**Punctiva** is an offline-first punctuation learning and practice mobile app built with **Flutter**, **Dart**, and **Material 3**. It helps learners master essential English punctuation marks through concise lessons, side-by-side examples, interactive quizzes, and local progress tracking—with no login or internet connection required.

---

## Target Users

- **Students (School & College):** Preparing for English grammar tests, essays, and competitive exams.
- **Writers & Bloggers:** Looking for a quick reference to eliminate comma splices, misplaced apostrophes, and dash mistakes.
- **English Language Learners (ESL/EFL):** Building confidence with clear rules and real-world incorrect vs. correct sentence examples.
- **Professionals & Job Seekers:** Polishing emails, reports, and resumes on the go.

---

## Included Features

### Learn (12 Essential Punctuation Marks)
Covers `.` Period, `,` Comma, `;` Semicolon, `:` Colon, `?` Question Mark, `!` Exclamation Mark, `'` Apostrophe, `"` Quotation Marks, `—` Em Dash, `-` Hyphen, `()` Parentheses, and `...` Ellipsis.
- **Search & Category Filtering:** Filter by `All`, `End Marks`, `Pauses & Lists`, `Connectors`, `Quotes & Notes`, or `Saved` bookmarks.
- **Rich Lesson Detail:** Clear rule explanation, incorrect vs. correct sentence pairs, common mistakes checklist, completion toggle, bookmark toggle, and direct **Practice This Mark** shortcut.
- **Daily Punctuation Tip:** Rotating practical tip shown on the Home dashboard.

### Practice Hub & Interactive Quizzes
36 curated questions across two exercise formats (**Multiple Choice** & **Fix the Sentence**).
- **Quick Quiz:** Choose **5**, **10**, or **15** mixed questions.
- **Fix the Sentence:** Spot punctuation errors and choose the cleanly rewritten sentence.
- **Mistake Review:** Automatically collects missed questions so you can retry and clear them.
- **Category Challenge:** Practice targeted question sets by punctuation category.
- **Instant Feedback:** Color-coded answer states, plain-English explanations, optional haptic feedback, live score, and a full **Results & Review** screen.

### Progress & Analytics
- **Current & Best Streak:** Tracks consecutive active days locally.
- **Daily Goal Bar:** Customizable daily question target (`5`, `10`, `15`, or `20` questions/day).
- **7-Day Activity Chart:** Visual bar chart of questions answered over the past week.
- **Per-Mark Mastery:** Individual mastery percentage bars combining lesson completion and quiz accuracy, with tap-to-open lesson review.

### Theme, Accessibility & Offline Storage
- **Material 3 Light & Dark Themes:** Warm paper light mode and ink night dark mode, plus `System` mode.
- **Reading Size Control:** `Compact`, `Default`, and `Large` text scaling.
- **Haptic Feedback Toggle:** Optional subtle vibration on quiz answers.
- **100% Offline Local Storage:** All lessons and questions are bundled in the app. Progress, streaks, bookmarks, missed questions, and settings are persisted locally via `shared_preferences` (JSON).

---

## App Workflow

```mermaid
flowchart LR
    A["Open Punctiva"] --> B["Home Dashboard\n(Streak, Daily Goal, Tip)"]
    B --> C["Learn Tab\n(Search, Filter, Bookmark)"]
    C --> D["Lesson Detail\n(Rules, Examples, Mistakes)"]
    D --> E["Practice Session\n(Quiz / Fix-the-Sentence)"]
    B --> F["Practice Hub\n(Quick Quiz, Mistakes, Categories)"]
    F --> E
    E --> G["Quiz Results\n(Score Ring & Review)"]
    G --> H["Progress Tab\n(Streaks, 7-Day Chart, Mastery)"]
    H --> D
```

1. **Start on Home:** Review your daily goal, streak, overall mastery ring, and Today's Tip.
2. **Learn a Rule:** Open a mark from **Continue Learning** or the **Learn** tab, study the before/after examples, bookmark it for later, and mark it complete.
3. **Practice & Get Feedback:** Launch a **Quick Quiz**, **Fix-the-Sentence** drill, **Category Challenge**, or **Mistake Review**. Every answer shows an immediate explanation.
4. **Track & Improve:** Visit the **Progress** tab to inspect your 7-day activity chart and focus on lower-mastery punctuation marks.
5. **Customize:** Open **Settings** (top-right gear icon) to switch between Light/Dark/System themes, adjust reading size, set your daily goal, toggle haptics, or reset progress.

---

## Repository Structure

| Path | Description |
|---|---|
| `Source-Code/` | Flutter application (`lib/`, `test/`, `android/`, `web/`). Run all `flutter` commands here. |
| `apk/` | Destination for generated release builds (`punctiva-1.0.0.apk` / `.aab`). |
| `assets/` | Project assets and screenshots (`assets/screenshots/`). |
| `setup/` | Template tooling, commit-progression agent skill, and Windows keylogger scripts. |
| `IMPLEMENTATION_PLAN.md` | Full 10-section specification and M1–M6 milestone plan. |
| `CHANGELOG.md` | Automated commit progression log. |

---

## Development & Build Workflow

### Run locally
```powershell
cd Source-Code
flutter pub get
flutter run -d chrome --web-port=8080   # Web preview
flutter run                              # Connected Android device
```

### Verify code & tests
```powershell
cd Source-Code
flutter analyze
flutter test
```

### Build release APK & App Bundle
```powershell
cd Source-Code
flutter build apk --release
flutter build appbundle --release
Copy-Item build\app\outputs\flutter-apk\app-release.apk ..\apk\punctiva-1.0.0.apk -Force
Copy-Item build\app\outputs\bundle\release\app-release.aab ..\apk\punctiva-1.0.0.aab -Force
```

---

## Tech Stack

- **Framework:** Flutter (Material 3)
- **Language:** Dart
- **State Management:** `ChangeNotifier` + `ListenableBuilder`
- **Local Persistence:** `shared_preferences` (JSON)
- **Targets:** Android & Web
