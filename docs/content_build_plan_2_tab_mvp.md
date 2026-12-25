# YourAccountingTutor iOS — Content & Build Plan (2-Tab MVP)

> **Goal:** Master Financial Accounting chapter by chapter by **building the app as you study**.  
> **Scope for v1.0:** **Tab 1 (Lessons)** and **Tab 2 (Flashcards)** are active; **Tab 3 (Practice)** and **Tab 4 (Progress)** are static `"Coming Soon"` placeholders until Post-MVP.  
> **Aligned With:** [PROJECT_PLAN.md](../PROJECT_PLAN.md) (Part A — v1.0 MVP Specification).

---

## 1. Golden Rules (Learning First, Not AI Shipping)

1. **You are the author; AI is only the formatter.** Never ask AI to write lessons or flashcards from scratch for a chapter you haven't read.
2. **One chapter at a time.** Finish reading, drafting, packaging, and testing one chapter before starting the next.
3. **Cut and paste to save typing.** Use the blank scratchpad template below—copy short rules, account names, and trap distinctions from your own notes instead of typing full prose or raw JSON by hand.
4. **High-signal cards only.** Aim for **15–25 flashcards per chapter** focused on things students actually mix up (normal balances, adjusting reversals, statement placement), not filler vocabulary.
5. **Zero fluff in the app bundle.** `YourAccountingTutor/Resources/Curriculum/` starts empty—no dummy/sample chapters. Dropping a valid `chXX.json` file there and rebuilding populates **Lessons** and **Flashcards** automatically.

---

## 2. The Chapter-by-Chapter Workflow (Repeat for Every Chapter)

### Step 1 — Read & Highlight
Read the chapter from your textbook or notes. As you read, jot down or copy:
- The **1–2 core rules** for each major section.
- **1 common pitfall / trap** (where it's easy to make a mistake).
- Any tricky **account classification** or **journal entry**.

### Step 2 — Fill the Blank Scratchpad (Copy & Paste)
Copy the template below into Apple Notes or a `.txt` file (e.g., `ch05_scratchpad.txt`) and fill in short fragments matching the `ChapterDocument` schema in [PROJECT_PLAN.md](../PROJECT_PLAN.md).

```text
CHAPTER: [number] | ID: ch[XX] | TITLE: [chapter title]
SUBTITLE (optional): [short summary]

LESSON 1: [lesson title] | EST. MINUTES: [e.g., 4]
- Core rule (1–2 sentences):
- Pitfall / trap (optional):
- Equation impact (optional): [description | assets | liabilities | equity]
- Journal entry (optional): [Account: Dr/Cr amount | Account: Dr/Cr amount]

LESSON 2: [lesson title] | EST. MINUTES: [e.g., 5]
- Core rule (1–2 sentences):
- Pitfall / trap (optional):
- Equation impact (optional):
- Journal entry (optional):

--- FLASHCARDS ---
(Valid types: concept | normalBalance | journalEntry | formula)
CARD 1 | TITLE: | TYPE: concept | FRONT: | BACK: | HINT (opt):
CARD 2 | TITLE: | TYPE: normalBalance | FRONT: | BACK: | HINT (opt): | ACCOUNT TYPE: | NORMAL: | STATEMENT:
CARD 3 | TITLE: | TYPE: journalEntry | FRONT: | BACK: | HINT (opt):
CARD 4 | TITLE: | TYPE: formula | FRONT: | BACK: | HINT (opt):
```

### Step 3 — Package into JSON (Guardrailed AI Prompt)
Once your scratchpad is filled, paste it into an AI chat using this **exact** prompt:

> *"Format my scratchpad strictly into valid JSON matching the `ChapterDocument` schema in `PROJECT_PLAN.md` (`id`, `chapterNumber`, `title`, optional `subtitle`, `lessons[]`, and `flashcards[]`). Use camelCase flashcard types (`concept`, `normalBalance`, `journalEntry`, `formula`), give every flashcard a concise `title`, and keep all `id` values globally unique. Fix minor typos, keep my wording, and **do not invent new facts, extra lessons, or extra flashcards**. Flag any journal entry where debits do not equal credits or any missing required field."*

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
- **Study & Scratchpad:** Forms of business, GAAP principles, `Assets = Liabilities + Stockholders' Equity`, overview of the 4 financial statements.
- **Drop-In File:** `Resources/Curriculum/ch05.json`.
- **Done when:** Ch. 5 auto-loads in **Lessons** (with `EquationImpactView`, read times, Mark Complete, and Next Lesson) and its flashcards appear in **Flashcards** (**By Chapter** and **A–Z**).

### Milestone 2 — Chapter 6: Analyzing Transactions (Debits, Credits & T-Accounts)
- **Study & Scratchpad:** Chart of Accounts, normal balances, double-entry rules, posting to T-accounts, Unadjusted Trial Balance.
- **Drop-In File:** `Resources/Curriculum/ch06.json`.
- **Done when:** Every journal entry renders in `JournalEntryTableView` with a green **"Balanced"** badge and passes `ContentIntegrityTests`.

### Milestone 3 — Chapter 7: The Adjusting Process
- **Study & Scratchpad:** Accrual vs. cash basis, deferrals (Prepaid Expenses, Unearned Revenue), accruals (Accrued Revenue, Accrued Expense), depreciation basics.
- **Drop-In File:** `Resources/Curriculum/ch07.json`.
- **Done when:** All adjusting-entry lessons and `normalBalance` / `journalEntry` flashcards load cleanly, search works across Ch. 5–7, and completion persists across relaunches.

### Milestone 4 — Chapter 8: Completing the Accounting Cycle (Checkpoint)
- **Study & Scratchpad:** Preparing financial statements from the Adjusted Trial Balance, temporary vs. permanent accounts, closing entries, Post-Closing Trial Balance.
- **Drop-In File:** `Resources/Curriculum/ch08.json`.
- **Checkpoint:** Pause here and decide:
  - Continue adding Chapters 9–18 (and Tracks 1 & 3) as drop-in JSON files, **OR**
  - Begin **Part B (Post-MVP)** in [PROJECT_PLAN.md](../PROJECT_PLAN.md): unlock **SM-2 spaced repetition**, **Tab 3 (Practice drills, assignments & capstones)**, and **Tab 4 (Progress analytics & themes)**.

---

## 4. Quick Checklist Per Chapter

- [ ] Read chapter from textbook / notes
- [ ] Fill out `chXX_scratchpad.txt` using cut-and-paste
- [ ] Package scratchpad into `YourAccountingTutor/Resources/Curriculum/chXX.json` (no AI-invented content)
- [ ] Pass `AccountingValidatorTests` and `ContentIntegrityTests` in Xcode
- [ ] Review the chapter in **Lessons** (mark complete) and flip through each card in **Flashcards**
- [ ] Commit to Git
