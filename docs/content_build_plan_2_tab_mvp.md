# YourAccountingTutor iOS — Content & Build Plan (2-Tab MVP)

> **Goal:** Master Financial Accounting chapter by chapter by **building the app as you study**.  
> **Scope for Now:** Only **Tab 1 (Lessons)** and **Tab 2 (Flashcards)**. Leave **Practice** and **Progress** for a later milestone.

---

## 1. Golden Rules (Learning First, Not AI Shipping)

1. **You are the author; AI is only the formatter.** Never ask AI to write lessons or flashcards from scratch for a chapter you haven't read.
2. **One chapter at a time.** Finish reading, drafting, packaging, and testing one chapter before starting the next.
3. **Cut and paste to save typing.** Use the blank scratchpad template below—copy short rules, account names, and trap distinctions from your own notes instead of typing full prose or raw JSON by hand.
4. **High-signal cards only.** Aim for **15–25 flashcards per chapter** focused on things students actually mix up (normal balances, adjusting reversals, statement placement), not filler vocabulary.

---

## 2. The Chapter-by-Chapter Workflow (Repeat for Every Chapter)

### Step 1 — Read & Highlight
Read the chapter from your textbook or notes. As you read, jot down or copy:
- The **1–2 core rules** for each major section.
- **1 common pitfall / trap** (where it's easy to make a mistake).
- Any tricky **account classification** or **journal entry**.

### Step 2 — Fill the Blank Scratchpad (Copy & Paste)
Copy the template below into Apple Notes or a `.txt` file (e.g., `ch05_scratchpad.txt`) and fill in short fragments.

```text
CHAPTER: [number] | TITLE: [chapter title]

LESSON 1: [lesson title]
- Core rule (1 sentence):
- Pitfall / trap:
- Equation or Entry check (optional): [e.g., Assets +5000, Equity +5000 OR Dr. Cash / Cr. Common Stock]

LESSON 2: [lesson title]
- Core rule (1 sentence):
- Pitfall / trap:
- Equation or Entry check (optional):

--- FLASHCARDS ---
CARD 1 | TYPE: concept | Q: | A:
CARD 2 | TYPE: normal_balance | ACCOUNT: | TYPE: | NORMAL: | STATEMENT:
CARD 3 | TYPE: journal_entry | EVENT: | DR: | CR: | WHY:
CARD 4 | TYPE: formula | NAME: | FORMULA: | MEANING:
```

### Step 3 — Package into JSON (Guardrailed AI Prompt)
Once your scratchpad is filled, paste it into an AI chat using this **exact** prompt:

> *"Format my scratchpad strictly into valid JSON matching our chapter schema (`Lessons` and `Flashcards`). Fix minor typos, keep my wording, and **do not invent new facts, extra lessons, or extra flashcards**. Flag any entry where debits do not equal credits or any missing required field."*

Save the resulting JSON file to:
```text
YourAccountingTutor/Resources/Curriculum/track2_financial_accounting/chXX.json
```

### Step 4 — Verify & Study
1. Run `ContentIntegrityTests` in Xcode to verify:
   - Unique IDs across all lessons and flashcards.
   - Valid JSON decoding.
   - Every journal entry has balanced debits and credits (`debits == credits`).
2. Open the app on Simulator or your iPhone:
   - Read through the chapter once in **Lessons**.
   - Flip through the new deck in **Flashcards** using SM-2 ratings (`Again`, `Hard`, `Good`, `Easy`).
3. **Commit to Git** before moving to the next chapter (e.g., `git commit -m "Add Ch 5 lessons and flashcards"`).

---

## 3. Minimal Build Roadmap (2-Tab Scope)

### Milestone 0 — 2-Tab App Skeleton (1–2 Sessions)
- Build `RootTabView` with **2 tabs only**:
  - `Lessons` (`book.pages`)
  - `Flashcards` (`rectangle.on.rectangle.angled`)
- Apply **Classic Ledger** theme colors (Navy & Emerald from `mockups.html`).
- Wire `ContentLoader` (reads bundled JSON files) and `SpacedRepetitionEngine` (SM-2 scheduling).
- Add a basic `ContentIntegrityTests` suite.

### Milestone 1 — Chapter 5: Introduction & The Accounting Equation
- **Study & Scratchpad:** Forms of business, GAAP principles, `Assets = Liabilities + Stockholders' Equity`, overview of the 4 financial statements.
- **App Addition:** Basic `LessonReaderView` + `EquationImpact` strip + `Concept` flashcard flip.
- **Done when:** Ch. 5 loads cleanly and you can review your Ch. 5 deck in the app.

### Milestone 2 — Chapter 6: Analyzing Transactions (Debits, Credits & T-Accounts)
- **Study & Scratchpad:** Chart of Accounts, normal balances, double-entry rules, posting to T-accounts, Unadjusted Trial Balance.
- **App Addition:** `JournalEntryTableView` block + `Normal Balance` & `Journal Entry` flashcard templates.
- **Done when:** Every journal entry card in Ch. 6 passes the `debits == credits` check.

### Milestone 3 — Chapter 7: The Adjusting Process
- **Study & Scratchpad:** Accrual vs. cash basis, deferrals (Prepaid Expenses, Unearned Revenue), accruals (Accrued Revenue, Accrued Expense), depreciation basics.
- **App Addition:** Add a `Weak / Missed Cards` filter in **Flashcards** so missed adjusting entries resurface automatically.
- **Done when:** You can flip through adjusting-entry cards without peeking at the account types.

### Milestone 4 — Chapter 8: Completing the Accounting Cycle
- **Study & Scratchpad:** Preparing financial statements from the Adjusted Trial Balance, temporary vs. permanent accounts, closing entries, Post-Closing Trial Balance.
- **App Addition:** Checkpoint! Pause here and decide:
  - Continue adding Chapters 9–18 to **Lessons** and **Flashcards**, **OR**
  - Unlock **Tab 3 (Practice)** and **Tab 4 (Progress)** from `PROJECT_PLAN.md`.

---

## 4. Quick Checklist Per Chapter

- [ ] Read chapter from textbook / notes
- [ ] Fill out `chXX_scratchpad.txt` using cut-and-paste
- [ ] Package scratchpad into `chXX.json` (no AI-invented content)
- [ ] Pass `ContentIntegrityTests` in Xcode
- [ ] Review the chapter once in **Lessons** and complete 1 full pass in **Flashcards**
- [ ] Commit to Git