# YourAccountingTutor iOS — Implementation Spec (2-Tab MVP Shell)

> **Instructions for AI Coding Tools (Cursor / Antigravity):** Build **strictly** what is specified below. Do **not** generate sample lessons, dummy flashcards, mock chapters, or placeholder curriculum data. The app must launch cleanly with **zero bundled content** and automatically discover and display chapter JSON files as the user adds them to `Resources/Curriculum/`.

---

## 1. MVP Scope & Behavior

### Bottom Tab Bar (4 Tabs)
The root `TabView` contains all 4 tabs, matching the Classic Ledger theme (Option A in `mockups.html`):

| Tab | SF Symbol | MVP Behavior |
| :--- | :--- | :--- |
| **1. Lessons** | `book.pages` | Dynamically loads chapter JSON files from `Resources/Curriculum/`. If no files exist, displays a clean **"Coming Soon"** empty state. As chapter JSON files are added, chapters and lessons appear automatically. |
| **2. Flashcards** | `rectangle.on.rectangle.angled` | Dynamically loads flashcards from the same chapter JSON files. If no flashcards exist, displays a clean **"Coming Soon"** empty state. As chapter JSON files are added, chapter decks appear automatically with full SM-2 spaced repetition. |
| **3. Practice** | `checklist` | Static placeholder view displaying **"Coming Soon"**. No interactive logic or data models needed yet. |
| **4. Progress** | `chart.bar.xaxis` | Static placeholder view displaying **"Coming Soon"**. No dashboard, charts, or analytics logic needed yet. |

### Zero-Fluff Content Rule
- **No sample/seed data:** Do not ship hardcoded chapters, fake lessons, mock flashcards, or dummy user stats in the app bundle or in previews used by runtime code.
- **Dynamic discovery:** Dropping a valid `*.json` file into `Resources/Curriculum/` and rebuilding must immediately populate both the **Lessons** tab and **Flashcards** tab without changing any Swift code.
- **Graceful empty states:**
  - If `Resources/Curriculum/` has no valid chapter files: both **Lessons** and **Flashcards** show a centered empty state (`ContentUnavailableView`) titled **"Coming Soon"** with a brief subtitle (e.g., *"Lessons will appear here as chapters are added."* / *"Flashcards will appear here as chapters are added."*).
  - If a chapter JSON file has `lessons` but an empty `flashcards` array (or vice versa), that tab handles it gracefully without crashing.

---

## 2. Tech Stack & Project Setup

- **Platform:** iOS 17.0+ (Swift 5.10+)
- **UI Framework:** 100% SwiftUI (`NavigationStack`, `TabView`, `ContentUnavailableView`)
- **State & Persistence:** `@Observable` + `SwiftData` (for user progress only: completed lessons and SM-2 flashcard review state)
- **Dependencies:** Zero third-party dependencies.
- **Theme:** **Classic Ledger (Option A)** from `mockups.html`, supporting both Light and Dark mode via `Theme.swift`:
  - **Light:** Background `#F4F6FA`, Card `#FFFFFF`, Card Alt `#EDF1F7`, Border `#DCE3EE`, Text `#101828`, Muted `#526075`, Primary `#1B365D`, Asset/Balanced `#0F8A55`, Liability/Warning `#D97706`, Equity `#4F46E5`.
  - **Dark:** Background `#0E1525`, Card `#182235`, Card Alt `#212E46`, Border `#2A3955`, Text `#F1F5F9`, Muted `#94A3B8`, Primary `#5B8DEF`, Asset/Balanced `#34D399`, Liability/Warning `#FBBF24`, Equity `#818CF8`.

---

## 3. Exact JSON Contract (Drop-In Chapter Files)

Every chapter is a **single self-contained JSON file** placed in `YourAccountingTutor/Resources/Curriculum/` (e.g., `ch05.json`, `ch06.json`). `ContentLoader` scans the app bundle for all `*.json` files inside that folder (or matching the bundle subdirectory), decodes them into `ChapterDocument`, and sorts them by `chapterNumber` ascending.

### `ChapterDocument` JSON Schema
```json
{
  "id": "ch05",
  "chapterNumber": 5,
  "title": "Chapter Title",
  "subtitle": "Optional short summary",
  "lessons": [
    {
      "id": "ch05_l01",
      "order": 1,
      "title": "Lesson Title",
      "coreRule": "1–2 sentence core rule in plain English.",
      "pitfall": "Optional common mistake or trap.",
      "equationImpact": {
        "description": "Optional scenario label",
        "assets": "+$5,000",
        "liabilities": "$0",
        "equity": "+$5,000"
      },
      "journalEntry": {
        "lines": [
          { "account": "Cash", "debit": 5000, "credit": 0 },
          { "account": "Common Stock", "debit": 0, "credit": 5000 }
        ]
      }
    }
  ],
  "flashcards": [
    {
      "id": "ch05_c01",
      "type": "concept",
      "front": "Question or term",
      "back": "Answer or explanation",
      "hint": "Optional hint",
      "accountMeta": {
        "accountType": "Liability",
        "normalBalance": "Credit",
        "statement": "Balance Sheet"
      }
    }
  ]
}
```

### Field Notes
- `flashcards[].type` supports: `"concept"`, `"normalBalance"`, `"journalEntry"`, `"formula"`.
- `equationImpact`, `journalEntry`, `pitfall`, `hint`, and `accountMeta` are all **optional** (`nil` if omitted).
- All `id` values must be globally unique strings across all chapter files.

---

## 4. Feature Specifications

### Tab 1: Lessons
- **Chapter List (`LessonsHomeView`):**
  - Displays loaded chapters sorted by `chapterNumber`.
  - Each row shows: chapter number badge, chapter title, subtitle, and completion count (`X / Y lessons`).
  - If no chapters are loaded: shows `ContentUnavailableView("Coming Soon", systemImage: "book.pages", description: Text("Lessons will appear here as chapters are added."))`.
- **Chapter Detail / Lesson List (`ChapterLessonsView`):**
  - Lists all lessons in the chapter sorted by `order`, with a checkmark for completed lessons (persisted via SwiftData `LessonProgress`).
- **Lesson Reader (`LessonReaderView`):**
  - Displays `title`, `coreRule`, optional `pitfall` callout card (styled with `liability` / warning accent), optional `EquationImpactView`, and optional `JournalEntryTableView` (shows a green "Balanced" badge if total debits == total credits).
  - Includes a **"Mark Lesson Complete"** button that persists `LessonProgress` in SwiftData.

### Tab 2: Flashcards
- **Decks Home (`FlashcardsHomeView`):**
  - Displays one deck row per loaded chapter that has at least 1 flashcard.
  - Each row shows: chapter number, chapter title, total card count, and **due today** count (computed via `SpacedRepetitionEngine` and SwiftData `FlashcardState`).
  - If no flashcards are loaded across all chapters: shows `ContentUnavailableView("Coming Soon", systemImage: "rectangle.on.rectangle.angled", description: Text("Flashcards will appear here as chapters are added."))`.
- **Study View (`FlashcardStudyView`):**
  - Displays a 3D flip card (`front` → tap to flip → `back`, plus optional `hint` and `accountMeta` badges for `normalBalance` cards).
  - Progress indicator (`X / N`) at the top.
  - After flipping, displays 4 SM-2 rating buttons: **Again**, **Hard**, **Good**, **Easy**.
  - Persists updated `FlashcardState` in SwiftData immediately on each rating.
  - Shows a clean session-complete summary when the deck queue is finished.

### Tab 3: Practice
- `PracticeComingSoonView`: Centered `ContentUnavailableView("Coming Soon", systemImage: "checklist", description: Text("Interactive drills and practice labs will be added in a future update."))`.

### Tab 4: Progress
- `ProgressComingSoonView`: Centered `ContentUnavailableView("Coming Soon", systemImage: "chart.bar.xaxis", description: Text("Study streaks and mastery analytics will be added in a future update."))`.

---

## 5. Persistence & Core Services

### SwiftData Models (User Progress Only)
- **`LessonProgress`:**
  - `lessonID: String` (`@Attribute(.unique)`)
  - `isCompleted: Bool`
  - `lastOpenedAt: Date`
- **`FlashcardState`:**
  - `cardID: String` (`@Attribute(.unique)`)
  - `repetitions: Int`
  - `intervalDays: Int`
  - `easeFactor: Double` (default `2.5`, minimum floor `1.3`)
  - `nextReviewDate: Date`
  - `lastReviewedAt: Date?`
  - `lapseCount: Int`

### Core Services
- **`ContentLoader`:**
  - Scans bundle `Curriculum` folder for all `*.json` files.
  - Decodes each file into `ChapterDocument`, sorts by `chapterNumber`.
  - If the folder is missing or empty, returns `[]` without throwing or crashing.
  - Logs decoding errors clearly in debug builds (never crashes silently).
- **`SpacedRepetitionEngine`:**
  - Pure Swift SM-2 scheduler taking `(current: FlashcardState?, rating: ReviewRating, now: Date)` and returning updated values (`repetitions`, `intervalDays`, `easeFactor`, `nextReviewDate`, `lapseCount`).
- **`AccountingValidator`:**
  - Pure Swift helper verifying `journalEntry.lines.reduce(0) { $0 + $1.debit } == journalEntry.lines.reduce(0) { $0 + $1.credit }`.

---

## 6. Project Directory Structure

```text
YourAccountingTutor-iOS/
├── PROJECT_PLAN.md
├── CONTENT_BUILD_PLAN.md
└── YourAccountingTutor/
    ├── App/
    │   ├── YourAccountingTutorApp.swift   # Sets up SwiftData ModelContainer
    │   └── RootTabView.swift              # 4-tab TabView
    ├── DesignSystem/
    │   ├── Theme.swift                    # Classic Ledger Light/Dark tokens
    │   └── Components/
    │       ├── EquationImpactView.swift
    │       └── JournalEntryTableView.swift
    ├── Models/
    │   ├── ContentModels.swift            # Codable structs matching JSON schema
    │   └── PersistenceModels.swift        # SwiftData @Model classes
    ├── Services/
    │   ├── ContentLoader.swift            # Dynamic JSON discovery from Curriculum/
    │   ├── SpacedRepetitionEngine.swift   # Pure Swift SM-2 logic
    │   └── AccountingValidator.swift      # Debit == Credit validation
    ├── Resources/
    │   └── Curriculum/                    # Empty at launch! Add ch05.json, ch06.json, etc.
    ├── Features/
    │   ├── Lessons/
    │   │   ├── LessonsHomeView.swift
    │   │   ├── ChapterLessonsView.swift
    │   │   └── LessonReaderView.swift
    │   ├── Flashcards/
    │   │   ├── FlashcardsHomeView.swift
    │   │   └── FlashcardStudyView.swift
    │   ├── Practice/
    │   │   └── PracticeComingSoonView.swift
    │   └── Progress/
    │       └── ProgressComingSoonView.swift
    └── Tests/
        └── YourAccountingTutorTests/
            ├── SpacedRepetitionTests.swift
            ├── AccountingValidatorTests.swift
            └── ContentIntegrityTests.swift # Passes with 0 files; validates any added *.json
```

---

## 7. Automated Tests

1. **`SpacedRepetitionTests`:** Verify `Again` resets repetitions and increments lapseCount; `Easy` increases interval; `easeFactor` never drops below `1.3`.
2. **`AccountingValidatorTests`:** Verify balanced and unbalanced journal entries.
3. **`ContentIntegrityTests`:**
   - Loads all `*.json` files via `ContentLoader`.
   - Passes when 0 files are present.
   - For every file present: verifies valid decoding, globally unique chapter/lesson/flashcard IDs, and balanced debits/credits on every `journalEntry`.

---

## 8. Acceptance Criteria (Done When)

1. App builds and runs cleanly on iOS 17+ Simulator with **zero files** in `Resources/Curriculum/`.
2. **Lessons** and **Flashcards** display clean **"Coming Soon"** empty states when `Curriculum/` is empty.
3. **Practice** and **Progress** display clean **"Coming Soon"** placeholder views.
4. Dropping a valid `ch05.json` file into `Resources/Curriculum/` and rebuilding makes Chapter 5 automatically appear in **Lessons** and its flashcards appear in **Flashcards**—with no code changes.
5. Completing a lesson and rating flashcards persist across app relaunches.
6. All unit tests in `YourAccountingTutorTests` pass.