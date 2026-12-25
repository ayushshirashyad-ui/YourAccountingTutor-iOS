# YourAccountingTutor iOS — Detailed Project Plan

## 1. Executive Summary & Vision

**YourAccountingTutor** is a native iOS study companion designed to help undergraduate students and self-learners master introductory financial accounting. Inspired by the pedagogical structure and clarity of ***Financial Accounting*** by **Warren, Reeve, and Fess**, the app breaks down traditionally intimidating accounting mechanics—debits, credits, the accounting equation, adjusting entries, and financial statements—into structured, bite-sized lessons paired with active-recall flashcards.

### Core Design Principles
- **Offline-First & Fast:** All lessons, examples, and flashcard decks are bundled locally so students can study anywhere without an internet connection.
- **Concept + Active Recall:** Every lesson teaches the *why* and *how* step by step, while the Flashcards tab reinforces terminology, normal balances, account classifications, and journal entries through spaced repetition.
- **Accounting-Native Visuals:** Instead of walls of text, concepts are taught using interactive T-accounts, balanced journal entry tables, and live `Assets = Liabilities + Stockholders' Equity` equation indicators.
- **Original Content Policy:** The curriculum sequence and topic taxonomy are *inspired by* Warren, Reeve, and Fess, while **100% of lesson prose, company scenarios, numerical examples, flashcards, and quiz questions will be originally authored** to respect copyright.

---

## 2. Information Architecture & Bottom Tab Navigation

The app uses a native SwiftUI `TabView` with a persistent bottom tab bar.

### Proposed Tab Structure (4 Tabs)

| Tab | Icon (SF Symbol) | Primary Purpose | MVP Scope |
| :--- | :--- | :--- | :--- |
| **1. Lessons** | `book.pages` | Organized curriculum grouped into Units and Chapters, with structured readings, worked examples, T-account visuals, and quick checks. | **Full MVP** (Unit 1: Chapters 1–4) |
| **2. Flashcards** | `rectangle.on.rectangle.angled` | Spaced-repetition decks mapped by chapter and skill type (Definitions, Normal Balances, Journal Entries, Ratios). | **Full MVP** (SM-2 engine + Unit 1 decks) |
| **3. Practice** | `checkmark.square` | Interactive accounting drills: Accounting Equation Builder, Debit/Credit Quick-Fire, Journal Entry Builder, and Chapter Quizzes. | **Lightweight in MVP** (Equation & Normal Balance drills); expanded in Phase 4 |
| **4. Progress** | `chart.bar.xaxis` | Study streak, daily goal tracking, chapter mastery breakdown, weak-topic shortcuts, and app settings. | **Full MVP** |

> **Review Decision #1:** Should **Practice** be its own 3rd bottom tab from Day 1, or should MVP start with **3 tabs (`Lessons`, `Flashcards`, `Progress`)** and embed quick practice checks inside Lessons until the dedicated Practice drills are built out? (Recommended: Keep **3 tabs** for a super-focused v1.0 MVP or **4 tabs** if you want standalone drills immediately visible.)

---

## 3. Curriculum Roadmap (Inspired by Warren, Reeve, & Fess)

The **Lessons** tab organizes content into logical **Units** and **Chapters** mirroring the standard corporate-first introductory financial accounting sequence.

### Phase 1 / MVP Content Scope: Unit 1 — Foundations & The Accounting Cycle

Unit 1 represents the core foundation of the entire course. Mastering Chapters 1–4 gives students the mechanics needed for every subsequent topic.

1. **Chapter 1: Introduction to Accounting & Business**
   - Role of accounting in business & types of businesses (service, merchandising, manufacturing)
   - GAAP, Business Entity, Cost, and Objectivity concepts
   - The Accounting Equation (`Assets = Liabilities + Stockholders' Equity`)
   - Analyzing business transactions and their effect on the equation
   - Core Financial Statements (Income Statement, Statement of Stockholders' Equity, Balance Sheet, Statement of Cash Flows) & how they link together
2. **Chapter 2: Analyzing Transactions**
   - Accounts, Chart of Accounts, and T-Accounts
   - Double-entry accounting: Debits, Credits, and Normal Balances (`DEAD CLIC` / `ADE LER` memory aids)
   - Journalizing transactions (General Journal format)
   - Posting to the General Ledger and preparing an Unadjusted Trial Balance
   - Detecting common trial balance errors (transposition, slide)
3. **Chapter 3: The Adjusting Process**
   - Accrual basis vs. Cash basis accounting
   - Revenue Recognition & Matching (Expense Recognition) principles
   - Deferrals: Prepaid Expenses & Unearned Revenues
   - Accruals: Accrued Revenues & Accrued Expenses
   - Fixed Asset Depreciation basics (Accumulated Depreciation contra-asset)
   - Preparing the Adjusted Trial Balance
4. **Chapter 4: Completing the Accounting Cycle**
   - Flow of data from Adjusted Trial Balance to Financial Statements
   - Permanent (Real) vs. Temporary (Nominal) accounts
   - Closing Entries (Closing Revenues, Expenses, Income Summary / Dividends)
   - Post-Closing Trial Balance & Classified Balance Sheet (Current vs. Non-Current)

### Post-MVP Content Expansion (Units 2–4)

- **Unit 2: Accounting Systems & Merchandising Operations**
  - **Chapter 5:** Accounting for Merchandising Businesses (Perpetual vs. Periodic inventory, FOB terms, purchase/sales discounts & returns, Multi-Step Income Statement)
  - **Chapter 6:** Inventories (Cost flow assumptions: FIFO, LIFO, Weighted Average; Lower of Cost or NRV; inventory errors)
- **Unit 3: Controls, Cash, Receivables & Long-Term Assets**
  - **Chapter 7:** Internal Control & Cash (Internal control principles, Bank Reconciliations, Petty Cash)
  - **Chapter 8:** Receivables (Allowance Method vs. Direct Write-Off, Aging of Receivables, Notes Receivable & Interest)
  - **Chapter 9:** Long-Term Assets: Fixed & Intangible (Acquisition cost, Straight-Line, Units-of-Activity & Double-Declining-Balance depreciation, Asset Disposals, Goodwill & Amortization)
- **Unit 4: Liabilities, Stockholders' Equity, Cash Flows & Analysis**
  - **Chapter 10:** Current Liabilities & Payroll (Short-term notes, unearned revenue, contingencies, basic payroll liabilities)
  - **Chapter 11:** Corporations: Stock & Dividends (Common/Preferred stock issuance, Treasury stock, Cash/Stock dividends, Stock splits)
  - **Chapter 12:** Long-Term Liabilities: Bonds Payable (Issuing at Par, Discount, Premium; Interest amortization)
  - **Chapter 13:** Statement of Cash Flows (Operating, Investing, Financing activities; Indirect method focus with Direct method overview)
  - **Chapter 14:** Financial Statement Analysis (Horizontal & Vertical analysis; Liquidity, Solvency, and Profitability ratios)

---

## 4. Detailed Feature Specifications

### 4.1 Tab 1: Lessons (Organized Curriculum)

#### Curriculum Home View
- **Continue Learning Card:** Top banner linking directly to the last incomplete lesson.
- **Unit & Chapter Accordion/List:**
  - Each Unit displays a completion progress bar (e.g., `2 / 4 Chapters`).
  - Each Chapter expands or drills down to **3–5 bite-sized Lessons** (target reading/interaction time: 4–7 minutes per lesson).
  - Status badges per lesson: *Not Started*, *In Progress*, *Completed*, plus a Bookmark toggle.
- **Search & Filter:** Filter by All / Bookmarked / Incomplete, or search by accounting term.

#### Lesson Reader View
Lessons are rendered from structured content blocks rather than plain markdown blobs so they stay clean, interactive, and consistent:
1. **Learning Objectives Box:** 2–3 clear bullet points of what the student will master.
2. **Concept Blocks:** Concise prose with tappable glossary terms (tapping a highlighted term like *Contra-Asset* shows a quick popover definition).
3. **Callout Cards:**
   - *GAAP / Rule Highlight* (Blue)
   - *Equation / Formula* (Indigo)
   - *Common Exam Pitfall* (Amber)
4. **Accounting Visual Blocks:**
   - **Equation Impact Strip:** Shows `Assets (+5,000) = Liabilities (0) + Equity (+5,000)` side-by-side.
   - **Journal Entry Block:** Standard two-column Debit/Credit table with indentation for credit accounts and explanatory memo.
   - **T-Account Block:** Visual left (Debit) and right (Credit) columns with ending balance calculation.
5. **Interactive Mini-Check:** A 1-to-2 question knowledge check at the bottom of each lesson (e.g., multiple choice or "Which side increases this account?"). Answering unlocks the **Mark Lesson Complete** button and offers a shortcut: *"Practice this chapter's flashcards"*.

---

### 4.2 Tab 2: Flashcards (Active Recall & Spaced Repetition)

#### Deck Organization
- **Smart Study Queues (Top Section):**
  - *Due Today* (aggregates all overdue/scheduled cards across unlocked chapters)
  - *Weak / Missed Cards* (cards recently rated `Again` or `Hard`)
  - *Debit & Credit Speed Drill* (filtered view for normal-balance cards)
- **Chapter Decks (Grouped by Unit):**
  - One deck per chapter (approx. 30–40 cards per chapter in Unit 1, ~140 cards for MVP), showing `New`, `Learning`, and `Due` counts.
  - Option to study a single deck in **Spaced Repetition Mode** (scheduled) or **Cram / Review All Mode** (unscheduled, ideal before an exam).

#### Specialized Accounting Card Templates
Instead of generic front/back text only, cards support structured metadata so the UI renders clean accounting layouts:
1. **Concept / Terminology Card**
   - *Front:* Term or scenario prompt (e.g., *"What does the Matching Principle require?"*)
   - *Back:* Clear definition + 1-sentence concrete example.
2. **Account Classification & Normal Balance Card**
   - *Front:* Account name (e.g., *"Accumulated Depreciation"*)
   - *Back:* Category (`Contra-Asset`), Financial Statement (`Balance Sheet`), Normal Balance (`Credit`).
3. **Transaction → Journal Entry Card**
   - *Front:* Business event (e.g., *"Paid $1,200 cash for a 12-month insurance policy."*)
   - *Back:* Formatted Debit/Credit entry (`Dr. Prepaid Insurance $1,200 / Cr. Cash $1,200`) + brief rationale.
4. **Formula / Ratio Card**
   - *Front:* Ratio name & category (e.g., *"Current Ratio (Liquidity)"*)
   - *Back:* Formula + interpretation rule of thumb.

#### Study Session UX
- Smooth 3D card flip animation on tap (with optional subtle haptic feedback).
- Keyboard/gesture ergonomics: Tap to flip; swipe or tap 4 confidence buttons after flipping:
  - **Again** (re-queue in current session, reset interval)
  - **Hard** (short interval)
  - **Good** (standard SM-2 multiplier)
  - **Easy** (extended interval)
- Progress bar at top (`12 / 20 cards`) + session summary screen showing accuracy, time spent, and newly mastered cards.

---

### 4.3 Tab 3: Practice (Interactive Drills & Quizzes)

*(Lightweight in MVP, expanded in Phase 4)*
- **Normal Balance Blitz:** 60-second or 10-question round classifying accounts as `Asset`, `Liability`, `Equity`, `Revenue`, or `Expense`, and picking `Debit` or `Credit` to increase.
- **Accounting Equation Simulator:** Given a business transaction, tap `+` or `-` on `Assets`, `Liabilities`, and `Equity` and verify the equation stays balanced.
- **Journal Entry Builder (Phase 4):** Interactive multi-line entry builder where students pick Debit account(s), Credit account(s), and dollar amounts; validates that `Total Debits == Total Credits` and explains specific line mistakes.
- **Chapter Mastery Quiz:** 10-question end-of-chapter assessment with immediate step-by-step explanations.

---

### 4.4 Tab 4: Progress & Settings

- **Overview Hero:** Current study streak (days), Daily Goal ring (e.g., `15 / 20 flashcards today`), and Total Lessons Completed.
- **Chapter Mastery Breakdown:** Visual list/chart showing combined Lesson completion % and Flashcard retention % per chapter, highlighting the weakest chapter with a one-tap *"Review Now"* CTA.
- **Settings:**
  - Daily Flashcard Goal (10 / 20 / 30 / 50 cards)
  - Daily Study Reminder (Local notification time picker)
  - Haptic Feedback toggle
  - Appearance override (System / Light / Dark)
  - Reset Study Progress (with confirmation alert)

---

## 5. Technical Architecture (iOS / SwiftUI)

### 5.1 Tech Stack & Requirements
- **Minimum Deployment Target:** iOS 17.0 (enables `@Observable`, `SwiftData`, `Swift Charts`, modern `NavigationStack`, and `TipKit`).
- **Language & Frameworks:** Swift 5.10+, 100% SwiftUI, SwiftData, UserNotifications, Swift Charts.
- **External Dependencies:** Zero third-party dependencies required for MVP (keeps build times fast, avoids CocoaPods/SPM bloat, and guarantees long-term maintainability).

### 5.2 Architectural Pattern
- **MVVM + Services/Repositories** with Swift `@Observable` view models:
  - **Content Layer (Read-Only):** Loads bundled, versioned JSON curriculum and flashcard decks into strongly-typed `Codable` domain models.
  - **Persistence Layer (Read-Write):** `SwiftData` models store user state independently of content text, keyed by stable string IDs (e.g., `ch01_l02`, `fc_ch02_014`). This guarantees that editing a typo in a bundled JSON file in a future app update never wipes out a student's progress.
  - **Domain Services:**
    - `SpacedRepetitionEngine`: Pure Swift implementation of the SM-2 algorithm (`easeFactor`, `intervalDays`, `repetitions`, `nextReviewDate`), completely unit-testable.
    - `ContentLoader`: Parses and caches bundled JSON modules asynchronously.
    - `AccountingValidator`: Validates journal entries (`debits == credits`) and equation checks.

### 5.3 Data Models

#### Bundled Static Content (`Codable`, Read-Only)
- `Unit`: `id`, `order`, `title`, `subtitle`, `chapterIDs`
- `Chapter`: `id`, `unitID`, `number`, `title`, `summary`, `estimatedMinutes`, `lessons: [Lesson]`
- `Lesson`: `id`, `title`, `learningObjectives`, `blocks: [LessonBlock]`, `quickCheck: [QuizQuestion]`
- `LessonBlock` (enum): `.paragraph`, `.callout`, `.equationImpact`, `.journalEntry`, `.tAccount`, `.keyTerms`
- `Flashcard`: `id`, `chapterID`, `cardType` (`concept`, `classification`, `journalEntry`, `formula`), `front`, `back`, `hint`, `metadata` (normal balance, account type, journal lines)

#### User Progress (`@Model` in SwiftData)
- `LessonProgress`: `lessonID` (unique), `isCompleted`, `isBookmarked`, `lastOpenedAt`, `quickCheckScore`
- `FlashcardState`: `cardID` (unique), `repetitions`, `intervalDays`, `easeFactor`, `nextReviewDate`, `lastReviewedAt`, `lapseCount`
- `StudySessionLog`: `date`, `cardsReviewed`, `correctCount`, `lessonsCompleted`, `durationSeconds`
- `QuizAttempt`: `id`, `chapterID`, `date`, `score`, `totalQuestions`

### 5.4 Proposed Project Directory Structure

```text
YourAccountingTutor-iOS/
├── PROJECT_PLAN.md
├── LICENSE
└── YourAccountingTutor/
    ├── App/
    │   ├── YourAccountingTutorApp.swift
    │   └── RootTabView.swift
    ├── DesignSystem/
    │   ├── Theme.swift                  # Colors, typography, spacing tokens
    │   └── Components/
    │       ├── AccountingEquationView.swift
    │       ├── JournalEntryTableView.swift
    │       ├── TAccountView.swift
    │       └── ProgressRingView.swift
    ├── Models/
    │   ├── Content/                     # Codable structs for JSON curriculum & cards
    │   └── Persistence/                 # SwiftData @Model classes
    ├── Services/
    │   ├── ContentLoader.swift
    │   ├── SpacedRepetitionEngine.swift # SM-2 scheduling logic
    │   ├── StreakCalculator.swift
    │   └── NotificationScheduler.swift
    ├── Resources/
    │   └── Curriculum/
    │       ├── curriculum_index.json
    │       ├── ch01_lessons.json
    │       ├── ch01_flashcards.json
    │       └── ...
    ├── Features/
    │   ├── Lessons/
    │   │   ├── CurriculumListView.swift
    │   │   ├── ChapterDetailView.swift
    │   │   ├── LessonReaderView.swift
    │   │   └── LessonsViewModel.swift
    │   ├── Flashcards/
    │   │   ├── DecksHomeView.swift
    │   │   ├── FlashcardStudyView.swift
    │   │   ├── FlashcardContentView.swift
    │   │   └── FlashcardsViewModel.swift
    │   ├── Practice/
    │   │   ├── PracticeHubView.swift
    │   │   ├── NormalBalanceDrillView.swift
    │   │   ├── EquationSimulatorView.swift
    │   │   └── JournalEntryBuilderView.swift
    │   └── Progress/
    │       ├── ProgressDashboardView.swift
    │       └── SettingsView.swift
    └── Tests/
        ├── YourAccountingTutorTests/
        │   ├── SpacedRepetitionTests.swift
        │   ├── ContentIntegrityTests.swift
        │   └── AccountingValidatorTests.swift
        └── YourAccountingTutorUITests/
            └── CoreNavigationUITests.swift
```

---

## 6. Visual Design & UX Guidelines

- **Color Palette (Finance & Study Aesthetic):**
  - *Primary Accent:* Deep Navy / Slate Blue (trust, clarity)
  - *Assets / Positive / Correct / Balanced:* Emerald Green
  - *Liabilities / Warnings / Needs Review:* Warm Amber / Coral
  - *Equity / Accents:* Indigo
  - *Surfaces:* Clean off-white (`#F8F9FB`) in Light Mode, deep charcoal (`#111418`) in Dark Mode with crisp elevated card backgrounds.
- **Typography:** Native SF Pro with `monospacedDigit()` on all dollar amounts, T-accounts, and journal tables so columns align cleanly.
- **Accessibility:**
  - Full Dynamic Type support across lesson blocks and flashcards.
  - High-contrast text and colorblind-safe indicators (always pair green/red with icons/labels like `+` / `-` or `Dr.` / `Cr.`).
  - VoiceOver labels for T-accounts and journal entries.

---

## 7. Phased Execution Roadmap

### Phase 0: Foundation & Content Architecture
- Initialize Xcode project (`YourAccountingTutor`), configure SwiftData container, and set up unit test target.
- Finalize JSON schemas for `Lesson`, `LessonBlock`, `Flashcard`, and `QuizQuestion`.
- Build `Theme.swift` and core accounting UI components (`JournalEntryTableView`, `TAccountView`, `AccountingEquationView`).
- **Exit Criteria:** App compiles cleanly; sample JSON parses into models; accounting UI components preview accurately in Light & Dark modes.

### Phase 1: Organized Lessons Tab (MVP)
- Build `RootTabView` with bottom navigation tabs.
- Implement `CurriculumListView`, `ChapterDetailView`, and `LessonReaderView` (including tappable glossary terms and inline Quick Checks).
- Author original content for **Unit 1 (Chapters 1–4)**: ~16–20 structured lessons with worked examples and T-accounts.
- Wire `LessonProgress` persistence in SwiftData.
- **Exit Criteria:** A student can browse Units/Chapters, read all Chapter 1–4 lessons, complete quick checks, and see persistent completion progress.

### Phase 2: Flashcards Tab & Spaced Repetition (MVP)
- Implement `SpacedRepetitionEngine` (SM-2) with comprehensive unit tests.
- Build `DecksHomeView` (Due Today, Weak Cards, Chapter Decks) and `FlashcardStudyView` (3D flip animation, 4-rating controls, cram mode, summary screen).
- Build specialized card views for Concept, Classification/Normal Balance, Journal Entry, and Formula cards.
- Author **~140 original flashcards** mapped to Chapters 1–4.
- **Exit Criteria:** Students can study due cards or cram a chapter deck, ratings update `nextReviewDate` accurately in SwiftData, and session stats persist.

### Phase 3: Practice Basics, Progress Tab & v1.0 Polish (MVP Release Candidate)
- Implement `NormalBalanceDrillView` and `EquationSimulatorView`.
- Implement `ProgressDashboardView` (streak calculation, daily goal ring, chapter mastery breakdown) and `SettingsView` (daily reminder notifications, goal configuration, reset option).
- Run `ContentIntegrityTests` (verifies unique IDs, valid chapter references, and balanced journal entries across every JSON file).
- Accessibility pass (Dynamic Type, VoiceOver, Dark Mode) and UI tests.
- **Exit Criteria:** Ready for TestFlight beta testing with students.

### Phase 4: Post-MVP Expansion (v1.1 – v1.3)
- **v1.1:** Interactive `JournalEntryBuilderView` + Chapter Mastery Quizzes + Unit 2 content (Chapters 5–6: Merchandising & Inventories).
- **v1.2:** Unit 3 content (Chapters 7–9: Cash/Internal Controls, Receivables, Long-Term Assets).
- **v1.3:** Unit 4 content (Chapters 10–14: Liabilities, Equity, Bonds, Cash Flows, Financial Analysis) + optional iCloud CloudKit sync & iPad split-view layout.

---

## 8. Testing & Content Quality Assurance

1. **Automated Content Integrity Suite (`ContentIntegrityTests`):**
   - Verifies every bundled JSON file decodes without errors.
   - Verifies no duplicate `lessonID`, `cardID`, or `questionID`.
   - Verifies every `JournalEntry` block and journal-entry flashcard balances (`sum(debits) == sum(credits)`).
   - Verifies every lesson has at least one learning objective and one quick check.
2. **Logic Unit Tests:**
   - SM-2 interval, ease-factor bounds (minimum `1.3`), and lapse reset behavior.
   - Streak calculation across midnight boundaries and missed days.
3. **UI Tests:**
   - Switching between bottom tabs preserves navigation state.
   - Completing a lesson updates the chapter progress indicator.
   - Completing a flashcard review decrements the `Due Today` counter.

---

## 9. Open Decisions for Review

Before starting implementation, please review and confirm:
1. **Bottom Tabs in MVP:** Do you prefer **3 tabs (`Lessons`, `Flashcards`, `Progress`)** with quick drills inside Lessons for v1.0, or **4 tabs (`Lessons`, `Flashcards`, `Practice`, `Progress`)** right from the start?
2. **Minimum iOS Version:** Is **iOS 17.0+** good (gives us SwiftData, `@Observable`, and Swift Charts cleanly), or do you need iOS 16 support?
3. **MVP Chapter Scope:** Are **Chapters 1–4 (the full Accounting Cycle)** the right starting scope for v1.0 before expanding to Merchandising, Inventory, Assets, and Cash Flows?
4. **App Name & Branding:** Confirm `YourAccountingTutor` as the display name (or let me know if you want a shorter home-screen name like `AcctTutor` or `LedgerLab`).
