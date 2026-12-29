# Phase 4 SDLC Sheet — Budgets, Recurring Schedules, Loans & Savings Goals

- **Status:** Completed & Verified
- **Delivered In:** `Update 107`
- **Database Schema Version:** `v4` (migrated safely from `v3` via `onUpgrade`)

---

## 1. Planning & Requirements
- **Envelope Budgets:**
  - Monthly category assignments (`monthKey::categoryId`).
  - `available = carried + assigned - spent`.
  - Carry-forward positive balances; default overspending reduces next month's `unassigned` and resets category to `0`, with per-category `carryNegative` override.
  - Confirmed scope: `bank`, `cash`, `upiWallet` (unless `off_budget`) feed available cash; credit card spending deducts category envelope immediately while card bill payment is an uncategorized transfer.
  - Unassigned money reconciles strictly with income, assignments, and overspending.
- **Recurring Schedules:**
  - Frequencies: `once`, `daily`, `weekly`, `monthly`, `yearly`, `every_n`.
  - Deterministic occurrence key (`scheduleId::dueDateIso`) prevents duplicates across offline devices.
  - Month-end clamping (`anchorDay = 31` -> Feb 28/29 -> Mar 31).
  - Upcoming occurrences affect balances only after being marked paid.
- **Loans (Money Lent & Borrowed):**
  - `outstanding = principal - repaidPrincipal`.
  - Principal repayment is a Transfer (when linked account set), not income/expense; interest is Expense (borrowed) or Income (lent). Standalone `EMI` expenses remain supported.
- **Savings Goals:** Target, saved progress, optional target date.

## 2. Architecture & Design
- **Pure-Dart Engines (`lib/modules/finance/domain/phase4_engines.dart`):**
  - `EnvelopeBudgetEngine`, `RecurrenceEngine`, `LoanSummary`, `SavingsGoalRecord`
- **Drift Tables (`lib/modules/finance/data/finance_phase4_tables.dart`):**
  - `BudgetAllocations`, `RecurringSchedules`, `RecurringOccurrences`, `Loans`, `LoanRepayments`, `SavingsGoals`
- **Repository & UI:**
  - `lib/modules/finance/data/finance_phase4_repository.dart`
  - `lib/modules/finance/ui/budgets_screen.dart` & `planning_screen.dart`, wired into `navigation.dart` and `providers.dart`

## 3. Verification & Testing
| Check (`test/finance/finance_phase4_test.dart`) | Result |
|---|---|
| Envelope budget conservation (`unassigned + sum(available) == cash + income - spent`) across carry-forward, overspending reset, `carryNegative`, and credit card spend | **Passed** |
| Recurring schedules month-end leap-year clamping (`2024-01-31 -> 2024-02-29 -> 2024-03-31`), non-duplication, and balance update only on `markOccurrencePaid` | **Passed** |
| Loans principal transfer Net Worth invariance + interest Expense/Income + Savings Goal remaining calculation | **Passed** |
| Full test suite (`flutter test`) | **30 / 30 Passed** |
| Static analysis (`flutter analyze --no-fatal-infos`) | **0 errors, 0 warnings** |
