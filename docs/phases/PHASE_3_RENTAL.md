# Phase 3 SDLC Sheet — Rental Module

- **Status:** Completed & Verified
- **Delivered In:** `Update 106`
- **Database Schema Version:** `v3` (migrated safely from `v2` via `onUpgrade`)

---

## 1. Planning & Requirements
- Entities: `properties`, `units`, `tenants`, `leases` (`rentPaise`, `dueDay`, `startDateIso`, `endDateIso`, `depositAgreedPaise`, `status`).
- Generate one rent charge per lease per month with deterministic unique key (`leaseId::yyyy-mm`) so two offline devices never create duplicates.
- Changing lease rent never rewrites past generated charges (snapshot amount on charge creation).
- Allocate rent payments FIFO to the oldest unpaid charge first; keep any excess as advance credit applied to future charges.
- Charge status: `upcoming`, `due`, `partial`, `paid`, `overdue`.
- Security deposit is a **liability**, not income. Move-out deductions record Finance **`Deposit Recovery`** income and reduce the deposit liability (confirmed rule).
- Each rent payment creates **exactly one** linked Finance transaction via `RentalFinanceGateway`. Editing or voiding either side updates the other atomically.
- Generate **PDF rent receipts** and **prefilled WhatsApp payment reminders**.
- Finance continues working completely when the Rental module toggle is switched off.

## 2. Architecture & Design
- **Public Service Boundary:** `lib/modules/rental/contracts/rental_finance_gateway.dart` (`RentalFinanceGateway`) implemented by `lib/modules/finance/data/rental_finance_gateway_impl.dart`. Zero direct cross-module imports.
- **Pure-Dart Rental Domain (`lib/modules/rental/domain/` — zero UI imports):**
  - `rental_models.dart` — `PropertyRecord`, `UnitRecord`, `TenantRecord`, `LeaseRecord`, `RentChargeRecord`, `RentPaymentRecord`, `RentAllocationRecord`, `DepositEntryRecord`, `LeaseSummaryView`
  - `rental_engine.dart` — `RentalEngine` (`buildMonthlyChargeIfMissing`, `allocateFifo`, `deriveChargeStatus`, `computeDepositHeldPaise`, `buildWhatsAppReminderUri`)
  - `rental_pdf_receipt.dart` — `RentalPdfReceipt.generate(...)` pure-Dart A4 PDF receipt writer
- **Data & UI:**
  - `lib/modules/rental/data/rental_tables.dart` & `rental_repository.dart`
  - `lib/modules/rental/ui/rental_screen.dart` (toggleable in Settings via `rental_enabled`, wired in `navigation.dart` & `providers.dart`)

## 3. Verification & Testing
| Check | Result |
|---|---|
| `test/rental/rental_phase3_test.dart` (charge key uniqueness, rent change immutability, partial & advance FIFO allocation, 1-to-1 Finance link & void sync, deposit liability vs `Deposit Recovery`, Finance with Rental OFF, PDF & WhatsApp) | **Passed (2 tests)** |
| Full test suite (`flutter test`) | **27 / 27 Passed** |
| Module boundary (`grep` cross-imports between `finance` and `rental`) | **0 violations** |
| Static analysis (`flutter analyze --no-fatal-infos`) | **0 errors, 0 warnings** |
