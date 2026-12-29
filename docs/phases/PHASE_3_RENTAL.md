# Phase 3 SDLC Sheet — Rental Module

- **Status:** Planned (Not Started)
- **Target Schema Version:** `v3`
- **Depends On:** Phase 1 & Phase 2

---

## 1. Planning & Requirements
- Entities: `properties`, `units`, `tenants`, `leases` (`rent_paise`, `due_day`, `start_date`, `end_date`, `deposit_agreed_paise`, `status`).
- Generate one rent charge per lease per month with deterministic unique key (`lease_id::yyyy_mm`) so two offline devices never create duplicates.
- Changing lease rent never rewrites past generated charges (snapshot amount on charge creation).
- Allocate rent payments FIFO to the oldest unpaid charge first; keep any excess as advance credit applied to future charges.
- Charge status: `upcoming`, `due`, `partial`, `paid`, `overdue`.
- Security deposit is a **liability**, not income. Move-out deductions record Finance **`Deposit Recovery`** income and reduce the deposit liability (confirmed rule).
- Each rent payment creates **exactly one** linked Finance transaction via `RentalFinanceGateway`. Editing or voiding either side updates the other atomically.
- Generate **PDF rent receipts** and **prefilled WhatsApp payment reminders**.
- Finance continues working completely when the Rental module toggle is switched off.
- Role rules (confirmed): `Member` can record rent payments; `Owner` manages properties, units, tenants, leases, and deposit deductions/refunds.

## 2. Architecture & Design (Planned)
- `lib/modules/rental/contracts/rental_finance_gateway.dart` — **Only** boundary between Rental and Finance.
- `lib/modules/rental/domain/` (pure Dart, no UI imports):
  - `RentChargeGenerator` (deterministic `lease_id::yyyy_mm` keys)
  - `FifoRentAllocator` (partial, exact, and advance carryover)
  - `DepositLedger` (collected, deduction, refund liability tracking)
  - `ReminderBuilder` (`wa.me` link with Indian-formatted arrears summary)
- `lib/modules/rental/data/`: Drift tables (`properties`, `units`, `tenants`, `leases`, `rent_charges`, `rent_payments`, `rent_allocations`, `deposit_entries`) registered with `SyncEngine`.
- `lib/modules/rental/ui/`: Rent Board, Properties/Units/Tenants/Leases CRUD, Deposit ledger, PDF receipt export.

## 3. Planned Verification Gates
- Unique charge key prevents duplicates across offline simulated devices.
- Editing lease rent leaves past charges unchanged.
- Partial, multi-month catch-up, and excess/advance payment FIFO allocations reconcile exactly.
- Security deposit collected does not affect Net Worth; deduction creates `Deposit Recovery` income and lowers liability.
- Editing or voiding a linked Finance transaction updates the Rental payment and vice versa.
- Finance operates cleanly with Rental module toggled off.

## 4. Open Risks / Prerequisites
- Choose FOSS PDF writer package compatible with `pdf_document` 16.6.0 (`pdf_document` itself can generate PDFs directly — Apache-2.0 — or evaluate `pdf` compatibility before adding dependencies).
- Confirm WhatsApp reminder URL scheme via FOSS `url_launcher`.
