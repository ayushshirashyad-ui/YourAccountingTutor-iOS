# YourAccountingTutor iOS — Implementation Spec (2-Tab MVP Shell)

> **Instructions for AI Coding Tools (Cursor / Antigravity):** Build **strictly** what is specified below. Do **not** generate sample lessons, dummy flashcards, mock chapters, or placeholder curriculum data in the app bundle. The app must launch cleanly with **zero bundled content** and automatically discover and display chapter JSON files as the user adds them to `Resources/Curriculum/`.

---

## 1. MVP Scope & Behavior

### Bottom Tab Bar (4 Tabs)
The root `TabView` contains all 4 tabs, using the **Classic Ledger** theme (Option A in `mockups.html`):

| Tab | SF Symbol | MVP Behavior |
| :--- | :--- | :--- |
| **1. Lessons** | `book.pages` | Dynamically loads chapter JSON files from `Resources/Curriculum/`. Uses a **3-level drill-down**: **Chapters List → Lessons in Chapter → Bite-Sized Lesson Reader**. If no files exist, displays a clean **"Coming Soon"** empty state. |
| **2. Flashcards** | `rectangle.on.rectangle.angled` | Dynamically loads flashcards from the same chapter JSON files into a **searchable, browsable index of card titles** (e.g., *"Unearned Revenue"*, *"Current Liabilities"*). Supports sorting **By Chapter** or **A–Z**. Tapping a title opens that card's detail/flip view. If no flashcards exist, displays a clean **"Coming Soon"** empty state. |
| **3. Practice** | `checklist` | Static placeholder view displaying **"Coming Soon"**. Random card drills, SM-2 quizzes, and interactive labs belong here in a future update. |
| **4. Progress** | `chart.bar.xaxis` | Static placeholder view displaying **"Coming Soon"**. No dashboard, charts, or analytics logic needed yet. |

### Zero-Fluff Content Rule
- **No sample/seed data in app bundle:** Do not ship hardcoded chapters, fake lessons, mock flashcards, or dummy user stats in the Xcode project.
- **Dynamic discovery:** Dropping a valid `*.json` file into `Resources/Curriculum/` and rebuilding must immediately populate both the **Lessons** tab and **Flashcards** tab without changing any Swift code.
- **Graceful empty states:**
  - If `Resources/Curriculum/` has no valid chapter files: both **Lessons** and **Flashcards** show a centered `ContentUnavailableView` titled **"Coming Soon"** with a brief subtitle (e.g., *"Lessons will appear here as chapters are added."* / *"Flashcards will appear here as chapters are added."*).
  - If a chapter JSON file has `lessons` but an empty `flashcards` array (or vice versa), that tab handles it gracefully without crashing.

---

## 2. Tech Stack & Project Setup

- **Platform:** iOS 17.0+ (Swift 5.10+)
- **UI Framework:** 100% SwiftUI (`NavigationStack`, `TabView`, `ContentUnavailableView`, `.searchable`)
- **State & Persistence:** `@Observable` + `SwiftData` (for user progress only: completed lessons)
- **Dependencies:** Zero third-party dependencies.
- **Theme:** **Classic Ledger (Option A)** from `mockups.html`, supporting both Light and Dark mode via `Theme.swift`:
  - **Light:** Background `#F4F6FA`, Card `#FFFFFF`, Card Alt `#EDF1F7`, Border `#DCE3EE`, Text `#101828`, Muted `#526075`, Primary `#1B365D`, Asset/Balanced `#0F8A55`, Liability/Warning `#D97706`, Equity `#4F46E5`.
  - **Dark:** Background `#0E1525`, Card `#182235`, Card Alt `#212E46`, Border `#2A3955`, Text `#F1F5F9`, Muted `#94A3B8`, Primary `#5B8DEF`, Asset/Balanced `#34D399`, Liability/Warning `#FBBF24`, Equity `#818CF8`.

---

## 3. Exact JSON Contract (Drop-In Chapter Files)

Every chapter is a **single self-contained JSON file** placed in `YourAccountingTutor/Resources/Curriculum/` (e.g., `ch05.json`, `ch06.json`). `ContentLoader` scans the app bundle for all `*.json` files inside that folder, decodes them into `ChapterDocument`, and sorts them by `chapterNumber` ascending.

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
      "estimatedMinutes": 4,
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
      "title": "Unearned Revenue",
      "type": "normalBalance",
      "front": "Cash received from a customer before services are performed.",
      "back": "Until you earn it, you owe the service or a refund. Increases with a Credit.",
      "hint": "Think: obligation owed to the customer.",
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
- `lessons[].estimatedMinutes` is optional (`Int?`) and displayed as a short read-time badge (e.g., `"4 min read"`). Chapter total time is computed dynamically by summing lesson `estimatedMinutes`.
- `flashcards[].title` is the **primary row title** shown in the Flashcards list and used for alphabetical sorting and search (e.g., `"Current Liabilities"`, `"Unearned Revenue"`).
- `flashcards[].type` supports: `"concept"`, `"normalBalance"`, `"journalEntry"`, `"formula"`.
- `subtitle`, `estimatedMinutes`, `equationImpact`, `journalEntry`, `pitfall`, `hint`, and `accountMeta` are all **optional** (`nil` if omitted).
- All `id` values must be globally unique strings across all chapter files.

---

## 4. Feature Specifications

### Tab 1: Lessons (3-Level Drill-Down)
- **Level 1 — Chapters List (`LessonsHomeView`):**
  - Displays loaded chapters sorted by `chapterNumber`.
  - Each row shows: chapter number badge, chapter `title`, lesson count, total estimated read time, completion count (`X / Y completed`), and a thin progress bar.
  - If no chapters are loaded: shows `ContentUnavailableView("Coming Soon", systemImage: "book.pages", description: Text("Lessons will appear here as chapters are added."))`.
- **Level 2 — Lessons in Chapter (`ChapterLessonsView`):**
  - Back button to `All Chapters`.
  - Chapter summary card showing chapter number, title, `X/Y done`, total read time, and progress bar.
  - Ordered list of bite-sized lessons (`order`) showing a lesson number badge (or green checkmark if completed), lesson `title`, read time (`X min read`), and chevron.
- **Level 3 — Lesson Reader (`LessonReaderView`):**
  - Back button to `Ch. X Lessons` and a compact badge showing lesson number & read time.
  - Displays `title`, `coreRule`, optional `EquationImpactView`, optional `JournalEntryTableView` (with green **"Balanced"** badge when total debits == total credits), and optional `pitfall` callout card (styled with `liability` / warning accent).
  - **2-button action footer:**
    1. **"Mark Complete" / "Completed"** toggle (persisted via SwiftData `LessonProgress`).
    2. **"Next Lesson"** (advances to the next lesson in the chapter, or **"Finish Ch. X"** returning to `ChapterLessonsView` if on the last lesson).

### Tab 2: Flashcards (Searchable Reference Index)
- **Flashcards List (`FlashcardsHomeView`):**
  - **Search bar:** Native SwiftUI `.searchable` filtering flashcards by `title`, `front`, `back`, or `accountType`.
  - **Sort Toggle (Segmented Control):**
    - **By Chapter** *(default)*: Grouped into sections labeled `Ch. X: [Chapter Title]`, sorted by `chapterNumber`.
    - **A–Z**: Flat list sorted alphabetically by `card.title`.
  - Each row displays: `card.title`, a compact category/type badge (e.g., `Liability`, `Concept`, `Formula`), chapter tag (`Ch. X`), and a chevron.
  - If no flashcards are loaded across all chapters: shows `ContentUnavailableView("Coming Soon", systemImage: "rectangle.on.rectangle.angled", description: Text("Flashcards will appear here as chapters are added."))`.
  - If a search query returns no matches: shows `ContentUnavailableView.search(text: searchText)`.
- **Card Detail View (`FlashcardDetailView`):**
  - Pushed when the student taps a title row (with a back button to return to the list).
  - Displays the selected card's `title`, `type` badge, `front` prompt, optional `hint` toggle, and **tap-to-flip 3D card** revealing `back` and `accountMeta` badges (`accountType`, `normalBalance`, `statement`).
  - No forced "Next random card" queue—randomized drills and SM-2 quizzing are reserved for **Tab 3 (Practice)** later.

### Tab 3: Practice
- `PracticeComingSoonView`: Centered `ContentUnavailableView("Coming Soon", systemImage: "checklist", description: Text("Random flashcard quizzes, drills, and practice labs will be added in a future update."))`.

### Tab 4: Progress
- `ProgressComingSoonView`: Centered `ContentUnavailableView("Coming Soon", systemImage: "chart.bar.xaxis", description: Text("Study streaks and mastery analytics will be added in a future update."))`.

---

## 5. Persistence & Core Services

### SwiftData Models (User Progress Only)
- **`LessonProgress`:**
  - `lessonID: String` (`@Attribute(.unique)`)
  - `isCompleted: Bool`
  - `lastOpenedAt: Date`

### Core Services
- **`ContentLoader`:**
  - Scans bundle `Curriculum` folder for all `*.json` files.
  - Decodes each file into `ChapterDocument`, sorts by `chapterNumber`.
  - If the folder is missing or empty, returns `[]` without throwing or crashing.
  - Logs decoding errors clearly in debug builds (never crashes silently).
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
    │   └── PersistenceModels.swift        # SwiftData LessonProgress
    ├── Services/
    │   ├── ContentLoader.swift            # Dynamic JSON discovery from Curriculum/
    │   └── AccountingValidator.swift      # Debit == Credit validation
    ├── Resources/
    │   └── Curriculum/                    # Empty at launch! Add ch05.json, ch06.json, etc.
    ├── Features/
    │   ├── Lessons/
    │   │   ├── LessonsHomeView.swift      # Level 1: Chapters list + progress bars
    │   │   ├── ChapterLessonsView.swift   # Level 2: Bite-sized lessons in chapter
    │   │   └── LessonReaderView.swift     # Level 3: Reader + Mark Complete / Next Lesson
    │   ├── Flashcards/
    │   │   ├── FlashcardsHomeView.swift   # Searchable list + A–Z / By Chapter toggle
    │   │   └── FlashcardDetailView.swift  # Single card detail & flip view
    │   ├── Practice/
    │   │   └── PracticeComingSoonView.swift
    │   └── Progress/
    │       └── ProgressComingSoonView.swift
    └── Tests/
        └── YourAccountingTutorTests/
            ├── AccountingValidatorTests.swift
            └── ContentIntegrityTests.swift # Passes with 0 files; validates any added *.json
```

---

## 7. Automated Tests

1. **`AccountingValidatorTests`:** Verify balanced and unbalanced journal entries.
2. **`ContentIntegrityTests`:**
   - Loads all `*.json` files via `ContentLoader`.
   - Passes when 0 files are present.
   - For every file present: verifies valid decoding, globally unique chapter/lesson/flashcard IDs, non-empty flashcard `title`, and balanced debits/credits on every `journalEntry`.

---

## 8. Acceptance Criteria (Done When)

1. App builds and runs cleanly on iOS 17+ Simulator with **zero files** in `Resources/Curriculum/`.
2. **Lessons** and **Flashcards** display clean **"Coming Soon"** empty states when `Curriculum/` is empty.
3. **Practice** and **Progress** display clean **"Coming Soon"** placeholder views.
4. Dropping a valid `ch05.json` file into `Resources/Curriculum/` and rebuilding makes Chapter 5 automatically appear in **Lessons** (3-level drill-down with progress bars, read times, Mark Complete, and Next Lesson) and its flashcards appear in the searchable **Flashcards** list (sortable **By Chapter** and **A–Z**).
5. Tapping a flashcard title opens `FlashcardDetailView` for that exact card with tap-to-flip details and a back button to return to the list.
6. Completing a lesson persists across app relaunches.
7. All unit tests in `YourAccountingTutorTests` pass.