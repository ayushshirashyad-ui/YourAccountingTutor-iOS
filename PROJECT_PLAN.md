# YourAccountingTutor iOS — Detailed Project Plan

## 1. Executive Summary & Vision

**YourAccountingTutor** is a native iOS learning companion designed to take students from **complete beginners to finance and accounting experts**. The curriculum starts at the very beginning—everyday **Personal Finance** (income, budgeting, net worth, credit, taxes, and compounding)—before bridging naturally into **Corporate Financial Accounting** (inspired by the pedagogical structure of ***Financial Accounting*** by **Warren, Reeve, and Fess**) and advancing into **Corporate Finance** (time value of money, capital budgeting, WACC, valuation, and capital structure).

Rather than passive reading alone, the app combines **organized step-by-step lessons**, **spaced-repetition flashcards**, and **rigorous multi-step assignments and capstones** so students develop true quantitative fluency and real-world financial judgment.

### Core Design Principles
- **Start From Zero, Scale to Mastery:** Assumes no prior finance or accounting knowledge. Personal net worth and cash flow introduce the exact mental models needed for corporate balance sheets, double-entry accounting, and discounted cash flow valuation.
- **Learn → Recall → Apply → Master:** Every module pairs structured readings with active-recall flashcards, hands-on interactive labs, case studies, and mastery-gated assignments.
- **Finance- & Accounting-Native Visuals:** Interactive `Assets = Liabilities + Equity` equation strips, T-accounts, balanced journal entry tables, amortization schedules, and DCF cash-flow timelines.
- **Offline-First & Fast:** All lessons, flashcard decks, assignments, and financial calculators run locally on-device with zero network dependency.
- **Original Content Policy:** The financial accounting track is *inspired by* the topic progression and pedagogical clarity of Warren, Reeve, and Fess, while **100% of prose, company scenarios, numbers, flashcards, and assignments are originally authored** to respect copyright.

---

## 2. Information Architecture & Bottom Tab Navigation

The app uses a native SwiftUI `TabView` with a persistent 4-tab bottom bar, plus a **Track Selector** (`Personal Finance`, `Financial Accounting`, `Corporate Finance`) inside the `Lessons`, `Flashcards`, and `Practice` tabs.

### Bottom Tab Structure (4 Tabs)

| Tab | Icon (SF Symbol) | Primary Purpose | MVP Scope |
| :--- | :--- | :--- | :--- |
| **1. Lessons** | `book.pages` | Organized 3-Track curriculum grouped into Units/Chapters, with structured readings, worked examples, financial visuals, and inline quick checks. | **Full MVP** (Track 1: Modules 1–4 + Track 2 Unit A: Ch. 5–8) |
| **2. Flashcards** | `rectangle.on.rectangle.angled` | SM-2 spaced-repetition decks mapped by track and chapter (Concept, Normal Balance, Journal Entry, and Finance Formula cards). | **Full MVP** (SM-2 engine + Track 1 & Track 2 Unit A decks) |
| **3. Practice** | `checklist` | Quick Drills, Graded Chapter Assignments (Problem Sets, Interactive Builders, Case Studies), Mastery Exams, and Track Capstones. | **Core in MVP** (Drills, Chapter Assignments & Mastery Exams); Capstones in Phase 4 |
| **4. Progress** | `chart.bar.xaxis` | Track-by-track mastery dashboard, assignment grades, study streak, daily goals, weak-topic shortcuts, and settings. | **Full MVP** |

---

## 3. Complete 3-Track Curriculum Roadmap (24 Modules + 3 Capstones)

The curriculum is designed as one continuous learning journey from basic money literacy to corporate valuation.

---

### Track 1: Personal Finance & Money Foundations *(The Beginning)*
*Builds intuitive fluency with cash flow, net worth, interest rates, taxes, and risk before introducing corporate double-entry mechanics.*

- **Module 1: Money, Income, Taxes & Personal Cash Flow**
  - How money flows: Gross income vs. net pay, paycheck deductions, progressive tax brackets (effective vs. marginal tax rates)
  - Needs vs. wants, fixed vs. variable expenses, budgeting frameworks (50/30/20, zero-based budgeting)
  - Building a Personal Cash Flow Statement (Inflows − Outflows = Net Savings / Surplus)
- **Module 2: Banking, Emergency Funds & Personal Net Worth**
  - Checking, High-Yield Savings Accounts (HYSA), CDs, and liquidity management
  - Emergency fund sizing (3–6 months of core expenses)
  - The Personal Balance Sheet: Personal Assets − Personal Liabilities = **Net Worth** *(directly introduces the logic of the Accounting Equation)*
- **Module 3: Credit, Debt & Interest Mechanics**
  - Simple vs. compound interest; APR vs. APY
  - Credit scores, credit utilization, and cost of borrowing
  - Loans & amortization: Credit cards, auto loans, student loans, mortgages
  - Payoff strategies: Debt Avalanche (highest APR) vs. Debt Snowball (smallest balance)
- **Module 4: Investing, Inflation & Risk Management**
  - Inflation, real vs. nominal returns, and purchasing power
  - Asset classes: Equities, bonds, index funds/ETFs, diversification
  - Tax-advantaged accounts: 401(k), employer match, Traditional vs. Roth IRA, HSA
  - Risk management: Health, disability, term life, and property insurance

---

### Track 2: Financial Accounting & Corporate Reporting *(Inspired by Warren, Reeve, & Fess)*
*Transitions from personal net worth and cash flow to GAAP-compliant corporate accounting, double-entry bookkeeping, and the three financial statements.*

#### Unit A: Foundations & The Corporate Accounting Cycle *(Included in MVP)*
- **Chapter 5: Introduction to Business Accounting & The Accounting Equation**
  - Forms of business (sole proprietorship, partnership, corporation) & users of accounting data
  - GAAP principles: Business Entity, Cost, Objectivity, Going Concern
  - `Assets = Liabilities + Stockholders' Equity` and analyzing business transactions
  - Overview of the 4 Financial Statements (Income Statement, Statement of Stockholders' Equity, Balance Sheet, Cash Flows)
- **Chapter 6: Analyzing Transactions (Debits, Credits & T-Accounts)**
  - Chart of Accounts & General Ledger T-Accounts
  - Double-entry rules, Debits/Credits, and Normal Balances (`ADE LER` / `DEAD CLIC`)
  - Journalizing entries, posting to the ledger, and preparing an Unadjusted Trial Balance
  - Diagnosing trial balance errors (transposition, slide, missing side)
- **Chapter 7: The Adjusting Process**
  - Accrual vs. Cash basis accounting
  - Revenue Recognition & Matching (Expense Recognition) principles
  - Deferrals (Prepaid Expenses, Unearned Revenue) & Accruals (Accrued Revenue, Accrued Expense)
  - Depreciation basics & Accumulated Depreciation (contra-asset); Adjusted Trial Balance
- **Chapter 8: Completing the Accounting Cycle**
  - Preparing full Financial Statements from an Adjusted Trial Balance
  - Temporary (Nominal) vs. Permanent (Real) accounts
  - Closing entries (Revenues, Expenses, Dividends) & Post-Closing Trial Balance
  - Classified Balance Sheet (Current vs. Non-Current Assets & Liabilities)

#### Unit B: Merchandising & Inventories *(Post-MVP Expansion)*
- **Chapter 9: Merchandising Businesses** (Perpetual vs. periodic inventory, FOB shipping/destination, purchase/sales returns & discounts, Multi-Step Income Statement)
- **Chapter 10: Inventories** (FIFO, LIFO, Weighted Average cost flow assumptions, Lower of Cost or NRV, impact of inventory errors on COGS and Net Income)

#### Unit C: Controls, Cash, Receivables & Long-Term Assets *(Post-MVP Expansion)*
- **Chapter 11: Internal Control & Cash** (SOX principles, segregation of duties, Bank Reconciliations, petty cash)
- **Chapter 12: Receivables** (Accounts Receivable, Allowance Method vs. Direct Write-Off, Aging Schedule, Notes Receivable & interest)
- **Chapter 13: Long-Term Assets: Fixed & Intangible** (Capitalization vs. expense, Straight-Line, Units-of-Activity, Double-Declining-Balance depreciation, asset disposals, Goodwill & amortization)

#### Unit D: Liabilities, Equity, Cash Flows & Statement Analysis *(Post-MVP Expansion)*
- **Chapter 14: Current Liabilities & Payroll** (Short-term notes, unearned revenue, sales tax payable, payroll taxes, contingent liabilities)
- **Chapter 15: Corporations: Stock & Dividends** (Common & Preferred stock issuance, Treasury stock, Cash/Stock dividends, stock splits, Retained Earnings)
- **Chapter 16: Long-Term Liabilities & Bonds** (Issuing bonds at par, discount, and premium; Effective Interest vs. Straight-Line amortization; debt retirement)
- **Chapter 17: Statement of Cash Flows** (Operating, Investing, Financing activities; Indirect method reconciliation from Net Income + Direct method overview)
- **Chapter 18: Financial Statement Analysis** (Horizontal & vertical analysis; Liquidity, Solvency, Profitability, and Market ratios; DuPont analysis)

---

### Track 3: Corporate Finance & Valuation *(Strategic Decision-Making)*
*Uses the financial statements from Track 2 to answer how corporations invest capital, fund operations, manage risk, and create shareholder value.*

- **Module 19: Time Value of Money (TVM) in Corporate Finance**
  - Present Value (PV), Future Value (FV), compounding frequency
  - Annuities, annuities due, perpetuities, and growing perpetuities
  - Solving for discount rates and cash-flow timelines
- **Module 20: Financial Forecasting & Free Cash Flow**
  - Moving from Accounting Net Income to Cash Flow: EBIT, EBITDA, NOPAT
  - Working capital changes ($\Delta \text{NWC}$) and Capital Expenditures (CapEx)
  - Free Cash Flow to the Firm (FCFF) and Free Cash Flow to Equity (FCFE)
- **Module 21: Risk, Return & Cost of Capital**
  - Expected return, variance, diversification, and systematic vs. unsystematic risk
  - Beta and the Capital Asset Pricing Model (CAPM) for Cost of Equity ($K_e$)
  - After-tax Cost of Debt ($K_d(1-T)$) and Weighted Average Cost of Capital (**WACC**)
- **Module 22: Capital Budgeting & Investment Appraisal**
  - Net Present Value (**NPV**) and Internal Rate of Return (**IRR**)
  - Payback Period, Discounted Payback, Profitability Index, and MIRR
  - Incremental cash flows, sunk costs, opportunity costs, and capital rationing
- **Module 23: Capital Structure, Leverage & Payout Policy**
  - Operating leverage vs. financial leverage
  - Debt vs. Equity tradeoffs: interest tax shields vs. financial distress costs (Modigliani-Miller intuition)
  - Capital return decisions: cash dividends vs. share repurchases
- **Module 24: Corporate Valuation & Working Capital Management**
  - Cash Conversion Cycle (DIO, DSO, DPO) and short-term liquidity optimization
  - Discounted Cash Flow (**DCF**) valuation (explicit forecast + Terminal Value via Gordon Growth & Exit Multiple)
  - Relative valuation multiples (`EV/EBITDA`, `EV/Revenue`, `P/E`) and M&A accretion/dilution basics

---

## 4. Expert-Mastery Assignment System

To ensure students move beyond passive recognition to **expert-level execution**, every single module/chapter (all 24 modules) includes a **4-part graded Assignment Suite**, culminating in **3 Track Capstone Projects**.

### 4.1 Per-Module Assignment Structure (96 Graded Assignments Total)

Each of the 24 modules/chapters unlocks **4 required assignment components** (students must achieve **≥ 85%** overall module assignment mastery to earn the module's *Expert* seal):

1. **Assignment A — Quantitative Mechanics Drill (15–20 problems per module; ~420+ problems total)**
   - Focused, step-verified calculation or classification tasks with randomized/varied numerical parameters where applicable.
   - *Examples:* Marginal vs. effective tax computation (Mod 1), APR-to-monthly debt amortization (Mod 3), Normal Balance classification (Ch 6), FIFO/LIFO COGS calculation (Ch 10), WACC & CAPM calculation (Mod 21), NPV & IRR evaluation (Mod 22).
2. **Assignment B — Interactive Builder Lab (1–2 multi-step simulations per module; ~32 labs total)**
   - Hands-on workspace inside the app where students construct financial artifacts step by step and receive real-time structural validation:
     - *Personal Finance Labs:* Monthly Zero-Based Budget Builder, Net Worth Statement Builder, Debt Avalanche vs. Snowball Simulator, 30-Year Compounding & Roth vs. Traditional Tax Lab.
     - *Accounting Labs:* Transaction Equation Matrix, General Journal Entry Builder (`Total Debits == Total Credits` validator), T-Account Posting Ledger, Adjusting Entries Worksheet, Bank Reconciliation Table, Inventory Cost Layer Table, Indirect Cash Flow Statement Builder.
     - *Corporate Finance Labs:* FCFF Calculation Worksheet, WACC Sensitivity Builder, Capital Budgeting NPV/IRR Comparator, 5-Year DCF Valuation Table.
3. **Assignment C — Real-World Applied Case Study (1 multi-part scenario per module; 24 cases total)**
   - Realistic, multi-question narrative problem requiring judgment, trade-off analysis, and diagnostics.
   - *Examples:*
     - *Personal Finance:* "Maya earns \$68,000, carries \$9,500 at 24% APR, and has a 4% employer 401(k) match—sequence her optimal cash allocation over 12 months."
     - *Financial Accounting:* "Northstar Supply shows \$120k Net Income but negative operating cash flow—identify the accrual, receivables, and inventory drivers."
     - *Corporate Finance:* "Compare replacing an aging manufacturing line (high upfront CapEx, lower operating cost) vs. outsourcing using incremental cash flows, WACC, and NPV."
4. **Assignment D — Module Mastery Exam (10–15 mixed questions per module; 24 exams total)**
   - Timed or untimed closed-hint assessment mixing conceptual traps, calculations, and journal/statement interpretation.
   - Passing threshold: **85%**. Any missed question displays a complete step-by-step worked solution and automatically tags the corresponding flashcard(s) into the student's *Weak / Missed* review queue.

### 4.2 Three Track Capstone Projects (Comprehensive Expert Milestones)

Completing all modules in a Track unlocks a multi-stage **Capstone Project**:

| Capstone | Scope & Deliverable | Mastery Criteria |
| :--- | :--- | :--- |
| **Capstone 1: Personal Financial Blueprint** *(End of Track 1)* | Build a cohesive 5-year plan for a realistic household profile: compute after-tax take-home pay, balance a monthly cash flow budget, create a debt payoff schedule, size an emergency fund, allocate retirement accounts, and project Year 1 & Year 5 Net Worth. | Cash flow balances to zero deficit; debt payoff order minimizes total interest; Net Worth reconciliation passes automated validation. |
| **Capstone 2: Full Corporate Accounting Cycle** *(End of Track 2)* | Process **20 realistic business transactions** for a fictional merchandising/service corporation: record journal entries, post to T-accounts, verify Unadjusted Trial Balance, prepare **6 adjusting entries**, build Income Statement, Statement of Stockholders' Equity, Classified Balance Sheet, Statement of Cash Flows, closing entries, and compute 6 key financial ratios. | All debits equal credits across every stage; Balance Sheet balances (`A = L + SE`); Net Income flows accurately to Retained Earnings; ratio diagnostics ≥ 85%. |
| **Capstone 3: Corporate Valuation & Capital Allocation Memo** *(End of Track 3)* | Given 3 years of historical financial statements for a target company, calculate historical ratios, project 5 years of Free Cash Flow (FCFF), compute WACC via CAPM and after-tax cost of debt, run a DCF valuation (with Terminal Value sensitivity), compare against peer `EV/EBITDA` multiples, and evaluate a proposed expansion project via NPV/IRR. | WACC, FCFF, Terminal Value, and Enterprise-to-Equity Value bridge fall within exact tolerance; investment recommendation aligns with NPV/valuation math. |

---

## 5. Detailed Feature Specifications

### 5.1 Tab 1: Lessons (3-Track Organized Curriculum)
- **Track Switcher:** Segmented control or horizontal pill selector at the top: `Personal Finance` | `Accounting` | `Corporate Finance`.
- **Continue Learning Banner:** Direct shortcut to the active module and lesson.
- **Structured Lesson Reader:**
  - Learning Objectives header
  - Concise prose with tappable inline glossary terms
  - Callout cards (*Rule / GAAP*, *Formula / TVM*, *Common Pitfall*)
  - Accounting & Finance Visual Blocks: Equation Impact Strip, General Journal Table, T-Account Diagram, Cash-Flow Timeline, Amortization/DCF Mini-Table
  - 1–2 question **Inline Quick Check** at the bottom before marking a lesson complete.

### 5.2 Tab 2: Flashcards (Active Recall & Spaced Repetition)
- **Smart Queues:** *Due Today*, *Weak / Missed Cards*, *Formulas & Ratios*, *Debits & Credits Blitz*.
- **Track & Chapter Decks:** ~30–40 cards per module (~140+ per unit; ~750+ cards across the full 24-module curriculum) with **Spaced Repetition Mode** (SM-2) and **Cram Mode**.
- **Five Specialized Card Templates:**
  1. *Concept / Principle Card* (term + 1-sentence practical example)
  2. *Account Classification & Normal Balance Card* (Account → Type, Statement, Normal Balance)
  3. *Transaction → Journal Entry Card* (Business event → balanced `Dr. / Cr.` entry + rationale)
  4. *Personal Finance Scenario Card* (Situation → optimal financial rule/action)
  5. *Finance & Accounting Formula Card* (Metric/Ratio → formula + interpretation benchmark, e.g., WACC, NPV, Current Ratio, ROE)

### 5.3 Tab 3: Practice (Drills, Assignments & Capstones)
- **Quick Drills (Unweighted Practice):** Normal Balance Blitz, Accounting Equation Simulator, TVM / Compounding Quick-Calc.
- **Module Assignments Hub:** Displays each module's 4-part checklist (`Drill`, `Builder Lab`, `Case Study`, `Mastery Exam`) with scores, attempt history, and the `85% Mastery` badge status.
- **Capstone Projects Section:** Multi-step guided workspaces with save-and-resume support.

### 5.4 Tab 4: Progress & Settings
- **Overview Hero:** Study streak, Daily Flashcard Goal ring, Lessons Completed, and **Assignments Mastered (`X / 96`)**.
- **Track & Chapter Mastery Breakdown:** Visual breakdown combining Lesson completion, Flashcard retention, and Assignment scores—highlighting the weakest module with a one-tap *"Fix Weak Spot"* action.
- **Settings:** Daily flashcard goal, local reminder notifications, haptic feedback toggle, Light/Dark/System theme override, and progress reset.

---

## 6. Technical Architecture (iOS / SwiftUI)

### 6.1 Tech Stack & Requirements
- **Minimum Deployment Target:** iOS 17.0+ (`@Observable`, `SwiftData`, `Swift Charts`, `NavigationStack`, `TipKit`).
- **Language & Frameworks:** Swift 5.10+, 100% SwiftUI, SwiftData, Swift Charts, UserNotifications.
- **Dependencies:** Zero third-party dependencies for MVP.

### 6.2 Architectural Pattern & Core Engines
- **MVVM + Domain Services** using `@Observable` view models:
  - `ContentLoader`: Loads read-only bundled JSON tracks, modules, lessons, flashcards, and assignments keyed by stable string IDs (e.g., `pf_m01_l02`, `fa_ch06_lab01`, `cf_m22_case01`).
  - `SpacedRepetitionEngine`: Pure Swift SM-2 scheduler (`easeFactor`, `intervalDays`, `repetitions`, `nextReviewDate`, `lapseCount`).
  - `AccountingValidator`: Validates journal entries (`sum(debits) == sum(credits)`), T-account balances, trial balance equality, and 3-statement linkages.
  - `FinanceCalculatorEngine`: Deterministic pure-Swift financial math engine for PV, FV, NPV, IRR (Newton-Raphson/bisection), loan amortization schedules, effective tax brackets, FIFO/LIFO inventory layers, depreciation schedules, and WACC—used both to verify student inputs and generate worked explanations.

### 6.3 Data Models

#### Bundled Static Content (`Codable`, Read-Only)
- `Track`: `id` (`personalFinance`, `financialAccounting`, `corporateFinance`), `order`, `title`, `subtitle`
- `Module` / `Chapter`: `id`, `trackID`, `unitTitle`, `number`, `title`, `estimatedMinutes`, `lessons: [Lesson]`, `assignmentIDs: [String]`
- `Lesson`: `id`, `title`, `learningObjectives`, `blocks: [LessonBlock]`, `quickCheck: [QuizQuestion]`
- `LessonBlock` (enum): `.paragraph`, `.callout`, `.equationImpact`, `.journalEntry`, `.tAccount`, `.cashFlowTimeline`, `.formulaCard`, `.keyTerms`
- `Flashcard`: `id`, `moduleID`, `cardType`, `front`, `back`, `hint`, `metadata`
- `Assignment`: `id`, `moduleID`, `kind` (`drill`, `builderLab`, `caseStudy`, `masteryExam`, `capstone`), `title`, `passingScore` (default `0.85`), `steps: [AssignmentStep]`

#### User Progress (`@Model` in SwiftData)
- `LessonProgress`: `lessonID` (unique), `isCompleted`, `isBookmarked`, `lastOpenedAt`, `quickCheckScore`
- `FlashcardState`: `cardID` (unique), `repetitions`, `intervalDays`, `easeFactor`, `nextReviewDate`, `lastReviewedAt`, `lapseCount`
- `AssignmentAttempt`: `id`, `assignmentID`, `startedAt`, `completedAt`, `score`, `isPassed`, `savedDraftJSON` (allows saving multi-step labs & capstones mid-way)
- `StudySessionLog`: `date`, `cardsReviewed`, `correctCount`, `lessonsCompleted`, `assignmentsCompleted`, `durationSeconds`

### 6.4 Proposed Project Directory Structure

```text
YourAccountingTutor-iOS/
├── PROJECT_PLAN.md
├── LICENSE
└── YourAccountingTutor/
    ├── App/
    │   ├── YourAccountingTutorApp.swift
    │   └── RootTabView.swift
    ├── DesignSystem/
    │   ├── Theme.swift
    │   └── Components/
    │       ├── AccountingEquationView.swift
    │       ├── JournalEntryTableView.swift
    │       ├── TAccountView.swift
    │       ├── CashFlowTimelineView.swift
    │       └── ProgressRingView.swift
    ├── Models/
    │   ├── Content/                     # Track, Module, Lesson, Flashcard, Assignment
    │   └── Persistence/                 # SwiftData @Model classes
    ├── Services/
    │   ├── ContentLoader.swift
    │   ├── SpacedRepetitionEngine.swift
    │   ├── AccountingValidator.swift
    │   ├── FinanceCalculatorEngine.swift
    │   ├── StreakCalculator.swift
    │   └── NotificationScheduler.swift
    ├── Resources/
    │   └── Curriculum/
    │       ├── curriculum_index.json
    │       ├── track1_personal_finance/
    │       ├── track2_financial_accounting/
    │       └── track3_corporate_finance/
    ├── Features/
    │   ├── Lessons/
    │   ├── Flashcards/
    │   ├── Practice/
    │   │   ├── PracticeHubView.swift
    │   │   ├── QuickDrills/
    │   │   ├── Assignments/
    │   │   │   ├── QuantitativeDrillView.swift
    │   │   │   ├── BuilderLabView.swift
    │   │   │   ├── CaseStudyView.swift
    │   │   │   └── MasteryExamView.swift
    │   │   └── Capstones/
    │   └── Progress/
    └── Tests/
        ├── YourAccountingTutorTests/
        │   ├── SpacedRepetitionTests.swift
        │   ├── AccountingValidatorTests.swift
        │   ├── FinanceCalculatorTests.swift
        │   └── ContentIntegrityTests.swift
        └── YourAccountingTutorUITests/
```

---

## 7. Phased Execution Roadmap

### Phase 0: Foundation, Math Engines & Content Schemas
- Initialize Xcode project (`YourAccountingTutor`), configure SwiftData models, and build `Theme.swift` + shared financial UI components.
- Implement and unit-test `SpacedRepetitionEngine`, `AccountingValidator`, and `FinanceCalculatorEngine` (TVM, NPV, IRR, amortization, tax brackets).
- Finalize JSON schemas for Lessons, Flashcards, Assignments, and Capstones.

### Phase 1: Lessons Tab — Starting From the Beginning (MVP)
- Build `RootTabView` (4 bottom tabs) and Track Switcher.
- Implement `Lessons` views (`CurriculumListView`, `LessonReaderView`, glossary popovers, inline quick checks).
- Author original lessons starting from the very beginning:
  - **Track 1 (Personal Finance: Modules 1–4)** — ~16 lessons
  - **Track 2 Unit A (Accounting Cycle: Chapters 5–8)** — ~18 lessons

### Phase 2: Flashcards Tab & Spaced Repetition (MVP)
- Build `DecksHomeView` (Smart Queues + Track/Module decks) and `FlashcardStudyView` (3D flip, SM-2 ratings, cram mode, session summary).
- Implement all 5 accounting & finance card renderers.
- Author **~260 original flashcards** covering Track 1 (Modules 1–4) and Track 2 Unit A (Chapters 5–8).

### Phase 3: Practice & Assignments Engine + Progress Tab (MVP Release Candidate)
- Build the Assignment Suite views (`QuantitativeDrillView`, `BuilderLabView`, `CaseStudyView`, `MasteryExamView`) with **85% mastery gating** and draft-saving.
- Author **32 full assignments** (4 per module × 8 MVP modules) covering Track 1 and Track 2 Unit A, plus Quick Drills.
- Build `ProgressDashboardView` (streak, assignment grades, weak-spot diagnostics) and `SettingsView`.
- Run `ContentIntegrityTests` (verifies balanced journal entries, valid tolerances on finance math answers, unique IDs, and zero broken links) + accessibility & Dark Mode QA.

### Phase 4: Full Corporate Accounting, Corporate Finance & Capstones (v1.1 – v1.3)
- **v1.1 (Complete Financial Accounting):** Author Track 2 Units B–D (Chapters 9–18: Merchandising, Inventory, Cash/Controls, Receivables, Fixed Assets, Bonds, Equity, Cash Flows, Ratios) + 40 assignments + ~320 flashcards + **Capstone 1 (Personal Financial Blueprint)** & **Capstone 2 (Full Corporate Accounting Cycle)**.
- **v1.2 (Corporate Finance & Valuation):** Author Track 3 (Modules 19–24: TVM, Free Cash Flow, CAPM/WACC, Capital Budgeting NPV/IRR, Capital Structure, DCF & Multiples Valuation) + 24 assignments + ~180 flashcards + **Capstone 3 (Corporate Valuation & Capital Allocation Memo)**.
- **v1.3 (Polish & Scale):** Optional iCloud CloudKit sync, iPad split-view workspace for multi-statement labs and capstones, and downloadable PDF/CSV study transcripts.

---

## 8. Testing & Quality Assurance

1. **Automated Content Integrity Suite (`ContentIntegrityTests`):**
   - Decodes every track, lesson, flashcard, assignment, and capstone JSON file.
   - Verifies unique IDs across all 24 modules, ~750+ flashcards, and 96+ assignments.
   - Verifies every journal entry (`sum(debits) == sum(credits)`) and cross-checks assignment answer keys against `FinanceCalculatorEngine` (NPV, IRR, WACC, amortization, FIFO/LIFO, depreciation).
2. **Engine Unit Tests:**
   - SM-2 interval math, lapse resets, and ease-factor floor (`1.3`).
   - `FinanceCalculatorEngine` edge cases (0% interest, negative cash flows in IRR, partial-year depreciation).
   - `AccountingValidator` trial balance and 3-statement balance checks.
3. **UI Tests:**
   - Switching tracks and bottom tabs while preserving navigation state.
   - Saving an in-progress Builder Lab assignment and resuming it after relaunch.
   - Completing a Mastery Exam and verifying missed-card propagation to Flashcards.

---

## 9. Open Decisions for Review

1. **Visual Theme Choice:** From the UI mockups in `mockups.html`, do you want **Option A (Classic Ledger — Navy & Emerald)**, **Option B (Warm Paper & Ink — Forest & Terracotta)**, or **Option C (Modern Focus — Cobalt & Mint)**?
2. **Assignment Mastery Threshold:** Is **85%** the right passing bar for Chapter Mastery Exams and Assignments to earn the *Expert* badge, or would you prefer **80%** or **90%**?
3. **Module Unlocking Behavior:** Should students be free to jump to any Track/Module immediately (e.g., a college student jumping straight to Financial Accounting Chapter 5), or should modules unlock sequentially by default with an optional *"Unlock All Tracks"* toggle in Settings? *(Recommended: Keep all Tracks accessible with a "Recommended Path: Start Here" badge on Track 1 Module 1.)*
4. **Minimum iOS Version:** Confirm **iOS 17.0+** and app name **YourAccountingTutor** (or let me know if you'd like to broaden the display name to reflect Personal + Corporate Finance, such as `YourFinanceTutor` or `Ledger & Capital`).
