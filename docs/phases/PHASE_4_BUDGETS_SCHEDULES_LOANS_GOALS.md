# Phase 4 SDLC Sheet — Budgets, Recurring Schedules, Loans & Savings Goals

- **Status:** Planned (Not Started)
- **Target Schema Version:** `v4`
- **Depends On:** Phase 3

---

## 1. Planning & Requirements
### Envelope Budgets
- Assign available money to categories each month (`budget_allocations` keyed by `yyyy_mm::category_id`).
- Formula: `available = carried + assigned - spent`.
- Leftover money carries forward. Default overspending reduces next month's `unassigned` and resets the category to `0`; per-category option allows carrying the negative balance instead.
- Confirmed scope: `bank`, `cash`, and `upiWallet` are on-budget by default (optional `off_budget` flag); credit card spending deducts from the category envelope immediately (card bill payment is an uncategorized transfer).
- Unassigned money must strictly reconcile with income, assignments, and overspending.

### Recurring Schedules
- Frequencies: `once`, `daily`, `weekly`, `monthly`, `yearly`, `every_n`.
- Each occurrence has a unique deterministic key (`schedule_id::yyyy_mm_dd`) so two offline devices cannot duplicate it.
- Handle month-end clamping using original `anchor_day` (e.g., Jan 31 → Feb 28/29 → Mar 31).
- Upcoming items affect balances **only after being marked paid**.

### Loans (Money Lent & Borrowed)
- Track `lent` (asset) and `borrowed` (liability): `outstanding = principal - repayments`.
- Confirmed rule: principal repayments are Transfers (`Bank ↔ Loan/Lent`, not income/expense); interest is Expense (borrowed) or Income (lent). Standalone `EMI` category expenses remain allowed.

### Savings Goals
- Target amount, optional target date, optional linked account, and contribution progress tracking.

## 2. Architecture & Design (Planned)
- Pure-Dart engines in `lib/modules/finance/domain/`:
  - `EnvelopeBudgetEngine`
  - `RecurrenceEngine`
  - `LoanCalculator`
  - `GoalTracker`
- New Drift tables synced through `SyncEngine`: `budget_allocations`, `recurring_schedules`, `recurring_occurrences`, `loans`, `loan_repayments`, `savings_goals`.
- Dense UI screens: Budgets month sheet, Upcoming Schedules list, Loans ledger, Savings Goals cards.

## 3. Planned Verification Gates
- Unassigned money conservation invariant proven across multi-month income, assignments, carry-forward, default overspending reset, and negative-carry categories.
- Month-end & leap-year recurrence clamping verified (`Jan 31 → Feb 28/29 → Mar 31`).
- Duplicate occurrence prevention proven across simulated offline devices.
- Loan principal repayment leaves Net Worth unchanged while interest updates Net Worth and income/expense.
