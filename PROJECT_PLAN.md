# YourAccountingTutor iOS — Unified Project Plan & MVP Specification

> **Source of Truth:** This document merges `PROJECT_PLAN.md` and `youraccountingtutor_ios_mvp_build_specification.md`. Where the two conflicted, the newer **2-Tab MVP Build Specification** takes precedence for v1.0, while the full **3-Track Curriculum, Assignment System, Capstones, and Analytics** are preserved as the Post-MVP roadmap.
>
> **Instructions for AI Coding Tools (Cursor / Antigravity):** Build **strictly** what is specified in **Part A (v1.0 MVP)** first. Do **not** generate sample lessons, dummy flashcards, mock chapters, or placeholder curriculum data in the app bundle. The app must launch cleanly with **zero bundled content** and automatically discover chapter JSON files as the user adds them to `Resources/Curriculum/`.

---

## 1. Product Vision & Authoring Philosophy

**YourAccountingTutor** is a native iOS study companion designed to take learners from zero prior finance knowledge through **Personal Finance**, **Financial Accounting** (inspired by ***Financial Accounting*** by **Warren, Reeve, and Fess**), and **Corporate Finance**.

### Core Principles
- **Zero-Fluff MVP Launch:** Ship the clean app shell with an empty `Resources/Curriculum/` directory. Dropping any valid `*.json` chapter file into `Resources/Curriculum/` and rebuilding automatically populates **Lessons** and **Flashcards** with no Swift code changes.
- **User-Authored, High-Signal Content:** Follow the chapter-by-chapter workflow in [docs/content_build_plan_2_tab_mvp.md](docs/content_build_plan_2_tab_mvp.md)—concise core rules, common traps/pitfalls, balanced journal entries, and high-signal flashcards. All prose, examples, and problems are original (no copyrighted textbook text).
- **Offline-First & Zero Dependencies:** 100% SwiftUI + SwiftData (iOS 17.0+, Swift 5.10+), zero third-party packages.

---

# PART A — v1.0 MVP Build Specification (Authoritative)

## 2. MVP Scope & Bottom Tab Navigation (4 Tabs)

The root `TabView` displays all 4 bottom tabs styled with the **Classic Ledger** theme (Option A in `docs/mockups.html`). Only **Tab 1 (Lessons)** and **Tab 2 (Flashcards)** are active in v1.0; **Tab 3** and **Tab 4** show clean **"Coming Soon"** placeholders.

| Tab | SF Symbol | v1.0 MVP Behavior |
| :--- | :--- | :--- |
| **1. Lessons** | `book.pages` | Dynamically loads chapter `*.json` files from `Resources/Curriculum/`. Uses a **3-level drill-down**: **Chapters List → Lessons in Chapter → Bite-Sized Lesson Reader**. Shows `"Coming Soon"` empty state if no files exist. |
| **2. Flashcards** | `rectangle.on.rectangle.angled` | Dynamically loads flashcards from the same chapter `*.json` files into a **searchable, browsable reference index** of card titles. Sortable **By Chapter** or **A–Z**. Tapping a row opens that card's flip detail view. Shows `"Coming Soon"` empty state if empty. |
| **3. Practice** | `checklist` | Static `PracticeComingSoonView` (`ContentUnavailableView`). SM-2 quizzes, drills, graded assignments, and capstones arrive in Post-MVP. |
| **4. Progress** | `chart.bar.xaxis` | Static `ProgressComingSoonView` (`ContentUnavailableView`). Study streaks, mastery charts, and analytics arrive in Post-MVP. |

### Graceful Empty States
- If `Resources/Curriculum/` has no valid chapter files, **Lessons** and **Flashcards** each show a centered `ContentUnavailableView` titled **"Coming Soon"** with a clear subtitle (*"Lessons will appear here as chapters are added."* / *"Flashcards will appear here as chapters are added."*).
- If a chapter JSON file has `lessons` but an empty `flashcards` array (or vice versa), both tabs handle it without crashing.

---

## 3. MVP Design System (`Classic Ledger` — Option A)

Implemented in `Theme.swift`, supporting Light and Dark appearances:

| Token | Light Mode | Dark Mode | Usage |
| :--- | :--- | :--- | :--- |
| **Background** | `#F4F6FA` | `#0E1525` | Page canvas |
| **Card / Elevated** | `#FFFFFF` | `#182235` | Lesson cards, flashcards, list rows |
| **Card Alt** | `#EDF1F7` | `#212E46` | Subtle table headers & secondary fills |
| **Border** | `#DCE3EE` | `#2A3955` | Card strokes & dividers |
| **Text Primary** | `#101828` | `#F1F5F9` | Headings & body copy |
| **Text Muted** | `#526075` | `#94A3B8` | Subtitles, read times, metadata |
| **Primary Accent** | `#1B365D` | `#5B8DEF` | Navigation, active tabs, primary buttons |
| **Asset / Balanced** | `#0F8A55` | `#34D399` | Balanced badge, completed checkmarks, `+` impacts |
| **Liability / Warning** | `#D97706` | `#FBBF24` | Pitfall callouts, classification badges |
| **Equity / Formula** | `#4F46E5` | `#818CF8` | Equity values, formula highlights |

---

## 4. Exact Drop-In JSON Contract (`ChapterDocument`)

Every chapter is a **single self-contained JSON file** placed in `YourAccountingTutor/Resources/Curriculum/` (e.g., `ch05.json`, `ch06.json`). `ContentLoader` scans the bundle's `Curriculum` folder for all `*.json` files, decodes each into `ChapterDocument`, and sorts by `chapterNumber` ascending.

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

### Schema Rules
- `lessons[].estimatedMinutes` is optional (`Int?`), shown as `"X min read"`; chapter total read time sums its lessons dynamically.
- `flashcards[].title` is the primary row label used for display, search, and **A–Z** sorting.
- `flashcards[].type` supports `"concept"`, `"normalBalance"`, `"journalEntry"`, and `"formula"`.
- `subtitle`, `estimatedMinutes`, `equationImpact`, `journalEntry`, `pitfall`, `hint`, and `accountMeta` are all optional (`nil` if omitted).
- All `id` values must be globally unique strings across all chapter files.

---

## 5. MVP Feature Specifications

### Tab 1: Lessons (3-Level Drill-Down)
1. **Level 1 — Chapters List (`LessonsHomeView`):** Chapters sorted by `chapterNumber`, displaying chapter number badge, `title`, lesson count, total read time, completion count (`X / Y completed`), and a thin progress bar.
2. **Level 2 — Lessons in Chapter (`ChapterLessonsView`):** Back button to `All Chapters`, chapter summary card (`X/Y done`, total read time, progress bar), and ordered lesson list with number badge (or green checkmark when completed), `title`, read time, and chevron.
3. **Level 3 — Lesson Reader (`LessonReaderView`):** Back button to `Ch. X Lessons`, lesson number & read-time badge, `title`, `coreRule`, optional `EquationImpactView`, optional `JournalEntryTableView` (showing a green **"Balanced"** badge when total debits == total credits), optional `pitfall` callout card, and a **2-button footer**:
   - **Mark Complete / Completed** toggle (persisted in SwiftData `LessonProgress`)
   - **Next Lesson** (or **Finish Ch. X** on the final lesson, returning to `ChapterLessonsView`)

### Tab 2: Flashcards (Searchable Reference Index)
1. **Flashcards List (`FlashcardsHomeView`):**
   - Native `.searchable` bar filtering by `title`, `front`, `back`, or `accountType`.
   - Segmented sort toggle: **By Chapter** *(default, grouped by `Ch. X: [Title]`)* vs. **A–Z** *(flat alphabetical list by `card.title`)*.
   - Each row shows `card.title`, category/type badge, chapter tag (`Ch. X`), and chevron. Shows `ContentUnavailableView.search(text:)` when search has no matches.
2. **Card Detail View (`FlashcardDetailView`):**
   - Pushed from tapping any row; shows `title`, `type` badge, `front`, optional `hint` toggle, and **tap-to-flip 3D card** revealing `back` and `accountMeta` badges (`accountType`, `normalBalance`, `statement`).
   - No forced random-card queue in Tab 2 during MVP.

### Tab 3 & Tab 4 (MVP Placeholders)
- `PracticeComingSoonView` and `ProgressComingSoonView` using `ContentUnavailableView`.

---

## 6. MVP Persistence, Services & Project Layout

### SwiftData (`LessonProgress` Only)
- `lessonID: String` (`@Attribute(.unique)`)
- `isCompleted: Bool`
- `lastOpenedAt: Date`

### Core Services
- **`ContentLoader`:** Scans `Resources/Curriculum/` for `*.json`, decodes into `ChapterDocument`, sorts by `chapterNumber`, returns `[]` safely if empty, and logs decode errors in debug builds.
- **`AccountingValidator`:** Verifies `sum(debits) == sum(credits)` on every `journalEntry`.

### Directory Structure (v1.0 MVP)

```text
YourAccountingTutor-iOS/
├── PROJECT_PLAN.md
├── docs/
│   ├── mockups.html
│   ├── content_build_plan_2_tab_mvp.md
│   └── chapter_template.docx
└── YourAccountingTutor/
    ├── YourAccountingTutor.xcodeproj
    ├── App/
    │   ├── YourAccountingTutorApp.swift
    │   └── RootTabView.swift
    ├── DesignSystem/
    │   ├── Theme.swift
    │   └── Components/
    │       ├── EquationImpactView.swift
    │       └── JournalEntryTableView.swift
    ├── Models/
    │   ├── ContentModels.swift
    │   └── PersistenceModels.swift
    ├── Services/
    │   ├── ContentLoader.swift
    │   └── AccountingValidator.swift
    ├── Resources/
    │   ├── Assets.xcassets
    │   └── Curriculum/                  # Empty at launch! Drop ch05.json, ch06.json, etc.
    ├── Features/
    │   ├── Lessons/
    │   │   ├── LessonsHomeView.swift
    │   │   ├── ChapterLessonsView.swift
    │   │   └── LessonReaderView.swift
    │   ├── Flashcards/
    │   │   ├── FlashcardsHomeView.swift
    │   │   └── FlashcardDetailView.swift
    │   ├── Practice/
    │   │   └── PracticeComingSoonView.swift
    │   └── Progress/
    │       └── ProgressComingSoonView.swift
    └── Tests/
        └── YourAccountingTutorTests/
            ├── AccountingValidatorTests.swift
            └── ContentIntegrityTests.swift  # Passes with 0 files; validates any added *.json
```

### MVP Acceptance Criteria
1. App builds and runs cleanly on iOS 17+ Simulator with **zero files** in `Resources/Curriculum/`.
2. **Lessons** and **Flashcards** show `"Coming Soon"` empty states when `Curriculum/` is empty; **Practice** and **Progress** show `"Coming Soon"` placeholders.
3. Dropping a valid `ch05.json` into `Resources/Curriculum/` and rebuilding automatically populates **Lessons** (3-level drill-down, progress bars, read times, Mark Complete, Next Lesson) and **Flashcards** (searchable, sortable By Chapter / A–Z, tap-to-flip detail view).
4. Lesson completion persists across app relaunches via SwiftData.
5. `AccountingValidatorTests` and `ContentIntegrityTests` pass both with 0 files and with any added chapter files.

---

# PART B — Post-MVP Roadmap (Phases 2–4: Full 3-Track Mastery Platform)

Once the v1.0 2-tab shell and initial financial accounting chapters are validated in daily study, the app expands along three dimensions:

## 7. Full 3-Track Curriculum Roadmap (24 Modules + 3 Capstones)

*(Schema note: Future JSON files can add an optional `track` field to group modules across tracks.)*

### Track 1: Personal Finance & Money Foundations *(The Beginning)*
1. **Module 1 — Money, Income, Taxes & Personal Cash Flow:** Gross vs. net pay, FICA, progressive brackets (marginal vs. effective), 50/30/20 & zero-based budgeting, Personal Cash Flow Statement.
2. **Module 2 — Banking, Emergency Funds & Personal Net Worth:** Checking, HYSA, CDs, FDIC limits, 3–6 month emergency fund sizing, Personal Balance Sheet (`Assets − Liabilities = Net Worth`).
3. **Module 3 — Credit, Debt & Interest Mechanics:** Simple vs. compound interest, APR vs. APY, FICO utilization, loan amortization, Debt Avalanche vs. Snowball.
4. **Module 4 — Investing, Inflation & Risk Management:** Real vs. nominal returns, index ETFs, diversification, 401(k)/employer match, Traditional vs. Roth IRA, HSA, term life & disability insurance.

### Track 2: Financial Accounting & Corporate Reporting *(Warren, Reeve, & Fess Sequence)*
- **Unit A (Accounting Cycle):**
  - **Ch. 5:** Intro to Business Accounting, GAAP & Accounting Equation
  - **Ch. 6:** Analyzing Transactions (Debits, Credits, T-Accounts & Trial Balance)
  - **Ch. 7:** The Adjusting Process (Accruals, Deferrals, Contra-Assets)
  - **Ch. 8:** Completing the Accounting Cycle (Closing Entries, Classified Balance Sheet & Current Ratio)
- **Unit B (Merchandising & Inventories):**
  - **Ch. 9:** Merchandising Businesses (Perpetual vs. Periodic, 2/10 n/30, FOB, Multi-Step IS)
  - **Ch. 10:** Inventories (FIFO, LIFO, Weighted Average, LCNRV, Turnover & DIO)
- **Unit C (Controls & Long-Term Assets):**
  - **Ch. 11:** Internal Control, SOX & Cash (Bank Reconciliations, Petty Cash)
  - **Ch. 12:** Receivables (Allowance Method, Aging Schedules, Notes Receivable & DSO)
  - **Ch. 13:** Long-Term Assets (SL/DDB/Units Depreciation, Disposals, Goodwill & Intangibles)
- **Unit D (Liabilities, Equity, Cash Flows & Analysis):**
  - **Ch. 14:** Current Liabilities, Payroll & Contingencies (Quick Ratio)
  - **Ch. 15:** Corporations (Stock Issuance, APIC, Treasury Stock, Dividends, Splits & EPS)
  - **Ch. 16:** Long-Term Liabilities & Bonds (Par/Discount/Premium, Effective Interest, TIE)
  - **Ch. 17:** Statement of Cash Flows (Operating/Investing/Financing, Indirect Method, FCF)
  - **Ch. 18:** Financial Statement Analysis & 3-Step DuPont ROE

### Track 3: Corporate Finance & Valuation
19. **Module 19 — Time Value of Money:** PV/FV, annuities, perpetuities, Gordon Growth Model.
20. **Module 20 — Financial Forecasting & Free Cash Flow:** EBITDA, NOPAT, FCFF, FCFE, ROIC.
21. **Module 21 — Risk, Return & Cost of Capital:** Beta, CAPM, after-tax Cost of Debt, market-value WACC.
22. **Module 22 — Capital Budgeting:** NPV, IRR, MIRR, Payback, Profitability Index, sunk vs. opportunity costs.
23. **Module 23 — Capital Structure & Payout Policy:** Operating/financial leverage, MM tax shields, Trade-Off Theory, dividends vs. buybacks.
24. **Module 24 — Corporate Valuation & Working Capital:** Cash Conversion Cycle, 5-year DCF + Terminal Value, EV/EBITDA comps, M&A basics.

---

## 8. Post-MVP Feature Expansion (Unlocking Tabs 3 & 4)

### Phase 2 — Enhanced Lessons & SM-2 Flashcard Queues
- Add tappable **T-Account**, **Cash Flow Timeline**, **Formula Card**, **Statement Table**, and **Glossary** lesson blocks plus inline **Quick Checks**.
- Add **Spaced Repetition (`SpacedRepetitionEngine` SM-2)**, *Due Today* / *Weak / Missed* queues, and **Cram Mode** inside **Tab 3 (Practice)** while keeping **Tab 2 (Flashcards)** as the fast reference index.

### Phase 3 — Practice Tab: Quick Drills, 96 Assignments & 3 Capstones
- **Quick Drills:** Normal Balance Blitz, Accounting Equation Simulator, Interactive Finance Lab Calculator (TVM, Loan Amortization, CAPM/WACC).
- **4-Part Graded Assignment Suite per Module (85% Mastery Bar):**
  1. *Quantitative Mechanics Drill* (15–20 problems)
  2. *Interactive Builder Lab* (Journal Entry Builder, Equation Matrix, Numeric Worksheets with draft save/resume)
  3. *Real-World Applied Case Study*
  4. *Module Mastery Exam* (missed questions auto-flag related flashcards as Weak)
- **3 Track Capstones:**
  1. *Capstone 1 (Personal Finance):* 5-Year Personal Financial Blueprint
  2. *Capstone 2 (Financial Accounting):* Full Corporate Accounting Cycle (20 transactions → 3 statements + ratios)
  3. *Capstone 3 (Corporate Finance):* Corporate Valuation & Capital Allocation Memo (WACC, FCFF, 5-yr DCF, Comps, Expansion NPV)
- **`FinanceCalculatorEngine`:** Pure Swift math engine for progressive taxes, TVM, loan amortization, FIFO/LIFO/WA, depreciation, CAPM/WACC, NPV/IRR, FCFF, and DCF.

### Phase 4 — Progress Tab, Theme Options & Polish
- Activate **Tab 4 (Progress)** with study streaks (`StreakCalculator`), daily flashcard goal ring, Swift Charts track mastery breakdown, `Assignments Mastered` count, and one-tap weak-spot remediation.
- Add Settings: selectable theme presets (**Classic Ledger**, **Warm Paper & Ink**, **Modern Focus**), Light/Dark/System override, daily reminder notifications (`NotificationScheduler`), sequential module locking toggle, and iCloud CloudKit sync / iPad layout.
