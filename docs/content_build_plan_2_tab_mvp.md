# YourAccountingTutor iOS — Content & Build Plan (2-Tab MVP)

> **Goal:** Master Financial Accounting chapter by chapter by **building the app as you study**.  
> **Scope for v1.0:** **Tab 1 (Lessons)** and **Tab 2 (Flashcards)** are active; **Tab 3 (Practice)** and **Tab 4 (Progress)** are static `"Coming Soon"` placeholders until Post-MVP.  
> **Aligned With:** [PROJECT_PLAN.md](../PROJECT_PLAN.md) (Part A — v1.0 MVP Specification).

---

## 1. Golden Rules (Learning First, Not AI Shipping)

1. **You are the author; AI is only the formatter.** Never ask AI to write lessons or flashcards from scratch for a chapter you haven't read.
2. **One chapter at a time.** Finish reading, drafting, packaging, and testing one chapter before starting the next.
3. **Duplicate a Google Doc template to save typing.** Keep one master Google Doc template and click **File → Make a copy** for each chapter—drop short rules, account names, and trap distinctions from your own notes into structured headings and nested bullets instead of typing full prose or raw JSON by hand.
4. **High-signal cards only.** Aim for **15–25 flashcards per chapter** focused on things students actually mix up (normal balances, adjusting reversals, statement placement), not filler vocabulary.
5. **Zero fluff in the app bundle.** `YourAccountingTutor/Resources/Curriculum/` starts empty—no dummy/sample chapters. Dropping a valid `chXX.json` file there and rebuilding populates **Lessons** and **Flashcards** automatically.

---

## 2. The Chapter-by-Chapter Workflow (Repeat for Every Chapter)

### Step 1 — Read & Highlight
Read the chapter from your textbook or notes. As you read, jot down or copy:
- The **1–2 core rules** for each major section.
- **1 common pitfall / trap** (where it's easy to make a mistake).
- Any tricky **account classification** or **journal entry**.

### Step 2 — Fill the Google Doc Chapter Template
Import the ready-to-use template file [chapter_template.docx](chapter_template.docx) into Google Drive once:
1. Upload `docs/chapter_template.docx` to Google Drive.
2. Open it with **Google Docs** and choose **File → Save as Google Docs** (rename to e.g. `YourAccountingTutor — Chapter Template`).
3. For each new chapter, click **File → Make a copy** (e.g., `Ch 05 — Introduction & The Accounting Equation`) and replace the italic placeholders in the sub-bullets to match the `ChapterDocument` schema in [PROJECT_PLAN.md](../PROJECT_PLAN.md).

It imports with native Google Docs heading styles (**Heading 1**, **Heading 2**, **Heading 3**) and multi-level bullet lists (**Tab** to indent a sub-bullet, **Shift+Tab** to outdent):

**Structure rules:**
- **Heading 1** — Chapter title
- **Heading 2** — Top-level sections (`Chapter Details`, `Lessons`, `Flashcards`)
- **Heading 3** — Each individual lesson title (numbered automatically by document order) and each individual flashcard title
- **Bullets & sub-bullets** — Field label on the parent bullet, value on the indented sub-bullet (delete any optional bullet you don't need; add extra `Debit` or `Credit` sub-bullets for compound journal entries)

*(Bonus: Using Heading 1–3 automatically builds a clickable **Document Outline** in Google Docs' left sidebar so you can jump straight to any lesson or flashcard.)*

```text
[Heading 1] Chapter Title

[Heading 2] Chapter Details
• Chapter Number
  ◦ [e.g., 5]
• Chapter ID
  ◦ [e.g., ch05]
• Subtitle (optional)
  ◦ [Short summary of the chapter]

[Heading 2] Lessons

[Heading 3] Lesson 1 Title
• Estimated Minutes (optional)
  ◦ [e.g., 4]
• Core Rule
  ◦ [1–2 sentence core rule in plain English]
• Pitfall or Trap (optional)
  ◦ [Common mistake or misconception]
• Equation Impact (optional)
  ◦ Description
    ▪ [Scenario label]
  ◦ Assets
    ▪ [e.g., +$5,000]
  ◦ Liabilities
    ▪ [e.g., $0]
  ◦ Equity
    ▪ [e.g., +$5,000]
• Journal Entry (optional)
  ◦ Debit
    ▪ [Account Name, e.g., Cash]
    ▪ [Amount, e.g., 5000]
  ◦ Credit
    ▪ [Account Name, e.g., Common Stock]
    ▪ [Amount, e.g., 5000]

[Heading 3] Lesson 2 Title
• Estimated Minutes (optional)
  ◦ [e.g., 5]
• Core Rule
  ◦ [1–2 sentence core rule in plain English]
• Pitfall or Trap (optional)
  ◦ [Common mistake or misconception]
• Equation Impact (optional)
  ◦ [Delete this bullet if not needed]
• Journal Entry (optional)
  ◦ [Delete this bullet if not needed]

[Heading 2] Flashcards

[Heading 3] Flashcard 1 Title
• Type
  ◦ concept
• Front
  ◦ [Question, prompt, or term]
• Back
  ◦ [Clear answer or explanation]
• Hint (optional)
  ◦ [Quick memory cue]

[Heading 3] Flashcard 2 Title
• Type
  ◦ normalBalance
• Front
  ◦ [Account description or prompt]
• Back
  ◦ [Explanation of normal balance and behavior]
• Hint (optional)
  ◦ [Quick memory cue]
• Account Metadata (optional)
  ◦ Account Type
    ▪ [Asset, Liability, Equity, Revenue, Expense, or Contra]
  ◦ Normal Balance
    ▪ [Debit or Credit]
  ◦ Statement
    ▪ [Balance Sheet, Income Statement, or Statement of Cash Flows]

[Heading 3] Flashcard 3 Title
• Type
  ◦ journalEntry
• Front
  ◦ [Transaction prompt]
• Back
  ◦ [Debit and Credit explanation]
• Hint (optional)
  ◦ [Quick memory cue]

[Heading 3] Flashcard 4 Title
• Type
  ◦ formula
• Front
  ◦ [Formula name or question]
• Back
  ◦ [Formula and brief interpretation]
• Hint (optional)
  ◦ [Quick memory cue]
```

*(Valid flashcard `Type` values are `concept`, `normalBalance`, `journalEntry`, and `formula`.)*

### Step 3 — Package into JSON (Guardrailed AI Prompt)
Once your chapter Google Doc is filled, export it via **File → Download → Markdown (`.md`)** (which preserves every heading level and nested bullet cleanly) or copy and paste it directly into an AI chat using this **exact** prompt:

> *"Format my chapter Google Doc strictly into valid JSON matching the `ChapterDocument` schema in `PROJECT_PLAN.md` (`id`, `chapterNumber`, `title`, optional `subtitle`, `lessons[]`, and `flashcards[]`). Use the Heading 1 title as the chapter `title`, each Heading 3 under `Lessons` (in order) as a lesson (`order`: 1, 2, …), and each Heading 3 under `Flashcards` as a flashcard `title`. Use camelCase flashcard types (`concept`, `normalBalance`, `journalEntry`, `formula`), and generate globally unique `id` values (e.g., `ch05_l01`, `ch05_c01`). Fix minor typos, keep my wording, and **do not invent new facts, extra lessons, or extra flashcards**. Flag any journal entry where debits do not equal credits or any missing required field."*

Save the resulting JSON file to:
```text
YourAccountingTutor/Resources/Curriculum/chXX.json
```

### Step 4 — Verify & Study
1. Run `ContentIntegrityTests` in Xcode (`⌘U`) to verify:
   - Valid JSON decoding into `ChapterDocument`.
   - Globally unique chapter, lesson, and flashcard IDs.
   - Non-empty flashcard `title` values.
   - Every `journalEntry` has balanced debits and credits (`debits == credits`).
2. Open the app on Simulator or your iPhone:
   - Read through the chapter in **Lessons** (3-level drill-down: Chapters List → Lessons → Lesson Reader) and tap **Mark Complete**.
   - Browse the new cards in **Flashcards** (sortable **By Chapter** or **A–Z**, searchable) and tap each card to flip and review its `back` and `accountMeta`.
   - *(Note: Random-card queues, SM-2 spaced repetition, and weak-card filters are reserved for Post-MVP inside **Tab 3: Practice**.)*
3. **Commit to Git** before moving to the next chapter (e.g., `git commit -m "Add Ch 5 lessons and flashcards"`).

---

## 3. Minimal Build Roadmap (v1.0 MVP Shell)

### Milestone 0 — 4-Tab Shell (2 Active, 2 Coming Soon)
- Build `RootTabView` with all **4 bottom tabs** styled in **Classic Ledger (Option A)**:
  - `Lessons` (`book.pages`) — 3-level drill-down (`LessonsHomeView` → `ChapterLessonsView` → `LessonReaderView`)
  - `Flashcards` (`rectangle.on.rectangle.angled`) — searchable reference index (`FlashcardsHomeView` → `FlashcardDetailView`)
  - `Practice` (`checklist`) — static `PracticeComingSoonView` placeholder
  - `Progress` (`chart.bar.xaxis`) — static `ProgressComingSoonView` placeholder
- Leave `YourAccountingTutor/Resources/Curriculum/` **empty** at launch so empty states show `"Coming Soon"`.
- Wire `ContentLoader` (dynamic `*.json` discovery), `AccountingValidator` (`debits == credits`), and SwiftData `LessonProgress` (`lessonID`, `isCompleted`, `lastOpenedAt`).
- Add `AccountingValidatorTests` and `ContentIntegrityTests` (both pass with 0 files).

### Milestone 1 — Chapter 5: Introduction & The Accounting Equation
- **Study & Google Doc:** Forms of business, GAAP principles, `Assets = Liabilities + Stockholders' Equity`, overview of the 4 financial statements.
- **Drop-In File:** `Resources/Curriculum/ch05.json`.
- **Done when:** Ch. 5 auto-loads in **Lessons** (with `EquationImpactView`, read times, Mark Complete, and Next Lesson) and its flashcards appear in **Flashcards** (**By Chapter** and **A–Z**).

### Milestone 2 — Chapter 6: Analyzing Transactions (Debits, Credits & T-Accounts)
- **Study & Google Doc:** Chart of Accounts, normal balances, double-entry rules, posting to T-accounts, Unadjusted Trial Balance.
- **Drop-In File:** `Resources/Curriculum/ch06.json`.
- **Done when:** Every journal entry renders in `JournalEntryTableView` with a green **"Balanced"** badge and passes `ContentIntegrityTests`.

### Milestone 3 — Chapter 7: The Adjusting Process
- **Study & Google Doc:** Accrual vs. cash basis, deferrals (Prepaid Expenses, Unearned Revenue), accruals (Accrued Revenue, Accrued Expense), depreciation basics.
- **Drop-In File:** `Resources/Curriculum/ch07.json`.
- **Done when:** All adjusting-entry lessons and `normalBalance` / `journalEntry` flashcards load cleanly, search works across Ch. 5–7, and completion persists across relaunches.

### Milestone 4 — Chapter 8: Completing the Accounting Cycle (Checkpoint)
- **Study & Google Doc:** Preparing financial statements from the Adjusted Trial Balance, temporary vs. permanent accounts, closing entries, Post-Closing Trial Balance.
- **Drop-In File:** `Resources/Curriculum/ch08.json`.
- **Checkpoint:** Pause here and decide:
  - Continue adding Chapters 9–18 (and Tracks 1 & 3) as drop-in JSON files, **OR**
  - Begin **Part B (Post-MVP)** in [PROJECT_PLAN.md](../PROJECT_PLAN.md): unlock **SM-2 spaced repetition**, **Tab 3 (Practice drills, assignments & capstones)**, and **Tab 4 (Progress analytics & themes)**.

---

## 4. Quick Checklist Per Chapter

- [ ] Read chapter from textbook / notes
- [ ] Make a copy of the Google Doc chapter template and fill out the sections using headings and nested bullets
- [ ] Export (`.md`) or paste the Google Doc and package it into `YourAccountingTutor/Resources/Curriculum/chXX.json` (no AI-invented content)
- [ ] Pass `AccountingValidatorTests` and `ContentIntegrityTests` in Xcode
- [ ] Review the chapter in **Lessons** (mark complete) and flip through each card in **Flashcards**
- [ ] Commit to Git
