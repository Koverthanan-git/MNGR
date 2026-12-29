# Home Book — Architecture & Implementation Plan

> **Goal:** Build **Home Book**, an offline-first, local-network-synced family finance and rental management application in Flutter + Dart, targeting **Android** and **Windows** first, then **Linux** and **macOS** (with iOS compatibility preserved).

---

## 1. Guiding Principles & Dependencies

- **From-scratch implementation:** All business logic, schemas, UI, and assets written from scratch (no copied code, names, or artwork from reference apps).
- **100% Free & Open Source (FOSS):** No paid APIs, cloud accounts, ads, or telemetry.
- **Pure Dart Domain Layer:** All accounting, budgeting, scheduling, loan, rental allocation, role enforcement, and CRDT/HLC sync merge rules live in pure Dart with **zero Flutter UI imports**, enabling fast deterministic `dart test` execution.
- **Strict Module Isolation:**
  - `core/` is shared infrastructure (money math, formatting, database, encryption, sync engine, authorization).
  - `modules/finance/` owns finance tables, logic, and screens. It runs completely with Rental disabled.
  - `modules/rental/` owns rental tables, logic, and screens. It communicates with Finance **only** through an explicit `RentalFinanceGateway` interface (never importing Finance internals or writing directly to Finance tables).
  - `app/` wires dependency injection, navigation, feature toggles, settings, localization, and app lock.

### Planned FOSS Dependencies
| Purpose | Package | License |
|---|---|---|
| Local DB & ORM | `drift`, `drift_dev`, `sqlite3` | MIT |
| Encrypted SQLite | `sqlcipher_flutter_libs` (SQLCipher) | BSD-3-Clause |
| State management | `flutter_riverpod` | MIT |
| Crypto (Sync & Backups) | `cryptography` (X25519, Ed25519, ChaCha20-Poly1305, PBKDF2/Argon2) | Apache-2.0 |
| Local discovery | `bonsoir` (mDNS/DNS-SD) + raw `dart:io` TCP sockets | MIT / BSD |
| QR Pairing | `qr_flutter`, `mobile_scanner` (desktop fallback: manual code paste) | BSD-3-Clause |
| App lock & Key storage | `local_auth`, `flutter_secure_storage` | BSD-3-Clause |
| PDF receipts & CSV | `pdf`, `csv`, `file_picker`, `share_plus` / `url_launcher` | Apache-2.0 / BSD / MIT |
| Localization | `flutter_localizations`, `intl` | BSD-3-Clause |

---

## 2. Folder Structure

```text
home_book/
├── lib/
│   ├── main.dart
│   ├── l10n/                          # app_en.arb (ready for app_ta.arb Tamil)
│   ├── core/
│   │   ├── money/                     # Money (int paise), IndianFormatter (₹1,23,456.00)
│   │   ├── auth/                      # FamilyMember, Role (owner/member/viewer), RoleGuard
│   │   ├── database/                  # Drift AppDatabase, SQLCipher opener, migrations, Trash
│   │   ├── security/                  # AppLock, EncryptedBackupService (.hbbackup)
│   │   └── sync/                      # HLC clock, OpLog, VectorClock, CryptoTransport, mDNS, Merger, Validator
│   ├── modules/
│   │   ├── finance/
│   │   │   ├── domain/                # Pure Dart: BalanceCalculator, Transfer/Split rules, EnvelopeBudgetEngine,
│   │   │   │                          # RecurrenceEngine, LoanCalculator, GoalTracker, CsvCodec, ReportEngine
│   │   │   ├── data/                  # Drift tables & DAOs for finance, RentalFinanceGatewayImpl
│   │   │   └── ui/                    # Accounts, Ledger, QuickEntry, Budgets, Schedules, Loans, Goals, Reports
│   │   └── rental/
│   │       ├── contracts/             # RentalFinanceGateway interface (only link to Finance)
│   │       ├── domain/                # Pure Dart: RentChargeGenerator, FifoAllocator, DepositLedger, ReminderBuilder
│   │       ├── data/                  # Drift tables & DAOs for properties, units, tenants, leases, charges, payments
│   │       └── ui/                    # Properties/Units, Tenants/Leases, RentBoard, ReceiptPDF, WhatsApp launch
│   └── app/
│       ├── app.dart                   # MaterialApp (dense, no decorative animation), l10n setup
│       ├── navigation.dart            # NavigationRail (desktop) / NavigationBar (mobile)
│       ├── settings_screen.dart       # Family members/roles, module toggles, presets, backups, sync status
│       └── lock_screen.dart           # PIN / Biometric gate
├── test/
│   ├── core/                          # Money math, Indian format, RoleGuard, HLC 3-device offline sync tests
│   ├── finance/                       # Net worth transfer invariants, split sums, envelope reconciliation, schedules, loans
│   └── rental/                        # Charge uniqueness, FIFO allocation, partial/advance, deposit liability, Finance link
└── tool/                              # Optional scripts (run in cicat conda env if Python/build helpers are used)
```

---

## 3. Database Schema (SQLite via Drift)

Every synced row carries common sync/audit fields:
- `id` (TEXT PK, UUIDv4 or deterministic composite key where uniqueness across devices is required)
- `created_by_member_id` (TEXT), `updated_by_member_id` (TEXT)
- `is_deleted` (BOOLEAN, default `false` — soft delete for Trash & Restore)
- `updated_at_hlc` (TEXT — `wallMs:counter:deviceId`)

All monetary values are `INTEGER` columns named `*_paise` (1 INR = 100 paise). **No `REAL`/`DOUBLE` columns for money.**

### 3.1 Core Tables (`core/`)
| Table | Key Columns | Purpose |
|---|---|---|
| `device_identity` | `device_id`, `device_name`, `ed25519_private_key_enc`, `ed25519_public_key`, `member_id` | Local device identity (never synced directly) |
| `family_members` | `id`, `name`, `role` (`owner` \| `member` \| `viewer`), `is_active` | Family users and permissions |
| `paired_devices` | `device_id`, `member_id`, `device_name`, `public_key`, `last_ip`, `last_port`, `last_synced_at` | Trusted peers paired via QR code |
| `sync_oplog` | `seq` (PK auto), `origin_device_id`, `origin_seq`, `hlc`, `sender_member_id`, `change_group_id`, `table_name`, `row_id`, `field_name`, `value_json` | Append-only field-level change log |
| `sync_watermarks` | `origin_device_id` (PK), `highest_origin_seq` | Vector clock: tracks last contiguous/received seq per device |
| `sync_conflicts` | `id`, `change_group_id`, `rule_code`, `description`, `payload_json`, `resolved` | "Needs Review" queue for post-merge rule violations |
| `app_settings` | `key` (PK), `value` | Module toggles (`rental_enabled`), last used account/category per txn type, lock config |

### 3.2 Finance Tables (`modules/finance/`)
| Table | Key Columns | Purpose |
|---|---|---|
| `accounts` | `id`, `name`, `type` (`bank` \| `cash` \| `upi_wallet` \| `credit_card` \| `loan`), `opening_balance_paise`, `is_off_budget`, `is_archived` | Balances derived dynamically: `opening + signed non-deleted, non-void txns` |
| `categories` | `id`, `name`, `kind` (`expense` \| `income`), `is_system`, `carry_negative_default`, `sort_order` | Seeded with Indian defaults (`Grocery`, `Vegetables`, `Milk`, `Tea/Coffee`, `Snacks`, etc.) |
| `transactions` | `id`, `type` (`expense` \| `income` \| `transfer`), `account_id`, `to_account_id` (transfers), `category_id` (null when split/transfer), `amount_paise`, `date_iso`, `payee`, `payment_method` (`cash` \| `upi` \| `card` \| `bank_transfer` \| `cheque`), `note`, `status` (`none` \| `cleared` \| `reconciled` \| `void`), `to_status` (transfers), `is_reconcile_adjustment`, `linked_module`, `linked_entity_id`, `recurring_occurrence_id` | Atomic core ledger; transfers affect both accounts in one row |
| `transaction_splits` | `id`, `transaction_id`, `category_id`, `amount_paise`, `note` | Multiple categories per payment; domain & sync validate `sum == txn.amount_paise` |
| `quick_presets` | `id`, `label`, `account_id`, `total_paise`, `lines_json` (category + amount pairs), `sort_order` | Editable one-tap presets (`Tea`, `Coffee`, `Snack`, `Tea + Snack` as split) |
| `budget_allocations` | `id` (`yyyy_mm::category_id`), `month_key`, `category_id`, `assigned_paise`, `carry_negative` | Envelope budget assignments & overspending rule per category/month |
| `recurring_schedules` | `id`, `title`, `type`, `account_id`, `to_account_id`, `category_id`, `amount_paise`, `frequency` (`once` \| `daily` \| `weekly` \| `monthly` \| `yearly` \| `every_n`), `interval_n`, `anchor_day`, `start_date`, `end_date`, `is_active` | Template for recurring bills/income |
| `recurring_occurrences` | `id` (`schedule_id::yyyy_mm_dd` UNIQUE), `schedule_id`, `due_date`, `status` (`pending` \| `paid` \| `skipped`), `transaction_id` | Deterministic key prevents duplicates across offline devices |
| `loans` | `id`, `direction` (`lent` \| `borrowed`), `counterparty`, `principal_paise`, `interest_rate_bps`, `linked_account_id`, `start_date`, `due_date`, `notes` | Tracks money lent/borrowed separately from routine income/expense |
| `loan_repayments` | `id`, `loan_id`, `date_iso`, `principal_paise`, `interest_paise`, `account_id`, `principal_txn_id`, `interest_txn_id` | Principal reduces outstanding; interest creates income/expense txn |
| `savings_goals` | `id`, `name`, `target_paise`, `saved_paise` / `linked_account_id`, `target_date`, `note` | Target & progress tracking |

### 3.3 Rental Tables (`modules/rental/`)
| Table | Key Columns | Purpose |
|---|---|---|
| `properties` | `id`, `name`, `address`, `notes` | Buildings/houses/shops |
| `units` | `id`, `property_id`, `label`, `notes` | Individual flats/shops/rooms |
| `tenants` | `id`, `name`, `phone`, `notes` | Tenant contact info (used for WhatsApp reminders) |
| `leases` | `id`, `unit_id`, `tenant_id`, `rent_paise`, `due_day`, `start_date`, `end_date`, `deposit_agreed_paise`, `status` (`active` \| `ended`) | Lease agreement |
| `rent_charges` | `id` (`lease_id::yyyy_mm` UNIQUE), `lease_id`, `month_key`, `due_date`, `amount_paise`, `status` (`upcoming` \| `due` \| `partial` \| `paid` \| `overdue`) | Immutable rent snapshot per month; changing lease rent never alters past charges |
| `rent_payments` | `id`, `lease_id`, `tenant_id`, `amount_paise`, `date_iso`, `account_id`, `payment_method`, `note`, `linked_finance_txn_id`, `is_void` | Links 1-to-1 to a Finance transaction via `RentalFinanceGateway` |
| `rent_allocations` | `id`, `payment_id`, `charge_id`, `allocated_paise` | FIFO mapping of payments (and advances) to oldest unpaid charges |
| `deposit_entries` | `id`, `lease_id`, `entry_type` (`collected` \| `deduction` \| `refund`), `amount_paise`, `date_iso`, `account_id`, `linked_finance_txn_id`, `note` | Security deposit liability ledger (not rental income) |

---

## 4. Screens & UX Structure

Plain, dense, keyboard/touch-friendly Material UI (`VisualDensity.compact`, high-contrast readable tables/lists, **zero decorative animations**). Responsive layout: bottom `NavigationBar` on phones, `NavigationRail` on Windows/Linux/macOS.

1. **App Lock Gate:** PIN pad / OS biometric prompt before revealing ledger.
2. **Home / Overview:** Derived balances by account type, Net Worth (`Assets − Liabilities`), quick-tap preset bar (`Tea`, `Coffee`, `Snack`, `Tea + Snack`), sync badge (`Last synced` + `Pending changes`), Needs Review alert banner if conflicts exist.
3. **Accounts & Reconciliation:** Account list + ledger drill-down, "Reconcile" flow comparing cleared balance with statement balance and posting explicit adjustment if needed.
4. **Transactions & Fast Entry:** Dense filterable transaction register (search, account, category, status, Trash view with restore). Entry sheet with Expense/Income/Transfer toggle, remembered last account/category per type, Split editor enforcing exact sum, "Save & Add Another", and "Duplicate".
5. **Budgets (Envelope):** Month selector, `Unassigned (Available to Budget)` reconciliation header, category table (`Carried | Assigned | Spent | Available | Carry-Negative toggle`).
6. **Schedules, Loans & Goals:** Upcoming due occurrences (one-tap "Mark Paid"), Money Lent/Borrowed ledger with principal vs interest repayment modal, Savings Goals progress bars.
7. **Rental (when enabled):**
   - **Rent Board:** Month selector, arrears & status list (`Upcoming`, `Due`, `Partial`, `Paid`, `Overdue`), advance balance badge, one-tap "Record Payment" and "WhatsApp Reminder".
   - **Properties / Units / Tenants / Leases:** CRUD views + Lease detail showing generated charges, payment allocations, and Security Deposit ledger (`Collected`, `Deduction`, `Refund`).
   - **Receipt Export:** Generate & share/save PDF rent receipt.
8. **Reports:** Cash Flow, Category Spending breakdown, Net Worth trend, Budget vs Actual, Rent Collection & Arrears.
9. **Sync, Roles & Settings:** QR pairing / manual IP sync, peer list, conflict ("Needs Review") resolver, Family Members & Role management (Owner only), Presets editor, CSV Import (with duplicate check) & Export, Encrypted Backup & Restore (`.hbbackup`), Language selector (`English` / `Tamil`-ready), Rental module switch.

---

## 5. Delivery Phases

Each phase will be implemented, verified with `dart test` / `flutter test`, demonstrated with exact run commands, and paused for your review before starting the next phase.

### Phase 1: Core, Database, Accounts, Transactions, Presets, Backup
- **Setup:** Check/install Flutter toolchain (and configure `cicat` conda env if helper tooling is needed); replace/archive the old Node prototype in `legacy_web_prototype/` or clean branch structure (per confirmation).
- **Deliverables:** `Money` & Indian formatter, `RoleGuard` foundation, Drift + SQLCipher database, soft delete + Trash/Restore, Account & derived Balance/Net Worth engine, Transactions (expense/income/transfer/splits/reconcile/void), Indian default categories, editable Quick Presets (`Tea + Snack` split), remembered defaults, "Save & Add Another" & "Duplicate", App Lock (PIN/biometric), Encrypted Backup & Restore (`.hbbackup`), dense core UI screens.
- **Tests:** `Money` precision & Indian format, transfers leaving net worth unchanged, split sum enforcement, reconciliation adjustment logic, soft delete/restore, backup round-trip encryption.

### Phase 2: Local-Network Sync (Windows & Android)
- **Deliverables:** HLC clock + skew rejection (>5 min warning), append-only `sync_oplog` + `sync_watermarks`, `cryptography` encrypted & authenticated TCP transport (X25519 + ChaCha20-Poly1305 + Ed25519 signatures), mDNS discovery (`bonsoir`) + manual IP fallback, QR pairing, transactional `change_group_id` merging, post-merge rule validator & "Needs Review" conflict screen, last-sync & pending-changes indicators.
- **Tests:** 3-device offline editing simulation converging to identical state under arbitrary/duplicate/out-of-order sync delivery; clock skew rejection; post-merge split/transfer validation; role rejection on receiving device.

### Phase 3: Rental Module
- **Deliverables:** `RentalFinanceGateway` interface + Finance implementation, Properties/Units/Tenants/Leases, deterministic monthly `rent_charges` generation (`lease_id::yyyy_mm`), FIFO payment allocation + advance carryover, Security Deposit liability ledger, atomic linked Finance transaction creation/editing/voiding, PDF receipt generator, prefilled WhatsApp reminder launcher, toggleable Rental tab.
- **Tests:** Charge key uniqueness across offline devices, changing lease rent preserving past charges, partial + excess/advance FIFO allocations, deposit liability vs income exclusion, linked Finance txn sync on edit/void, Finance functioning cleanly with Rental switched off.

### Phase 4: Budgets, Recurring Schedules, Loans & Goals
- **Deliverables:** Envelope Budget engine (`carried + assigned - spent`), overspending reset vs per-category negative carry, strict Unassigned money reconciliation, Recurring schedules (`once`, `daily`, `weekly`, `monthly`, `yearly`, `every_n`) with month-end clamping & deterministic occurrence keys, Loans (lent/borrowed principal vs interest), Savings Goals.
- **Tests:** Unassigned money conservation across income/assignments/overspending/negative-carry; recurring non-duplication across simulated devices + month-end dates (Jan 31 -> Feb 28/29 -> Mar 31); loan outstanding balance & interest-only income/expense treatment.

### Phase 5: Reports, Roles UI, CSV, Installers (APK & Windows)
- **Deliverables:** 5 Reports (Cash Flow, Category Spending, Net Worth, Budget vs Actual, Rent Collection & Arrears), full Owner/Member/Viewer management UI + cross-device permission tests, CSV Export & Duplicate-detecting CSV Import, Tamil (`app_ta.arb`) localization readiness check, Android APK release build config & Windows desktop build/installer packaging scripts.
- **Tests:** End-to-end integration tests across all modules, role enforcement (Owner/Member/Viewer locally and via sync), CSV duplicate detection, report numerical accuracy.

---

## 6. Confirmed Money Rules & Scope Decisions

1. **Security deposit deductions (Rental):** Deductions from a tenant's security deposit at move-out record a Finance **income** transaction (`Deposit Recovery`) and reduce the refundable deposit liability.
2. **Loan accounts & Money Lent/Borrowed:** Formal loans (`loan` account) and informal Money Borrowed treat principal repayments as a **Transfer** (`Bank ↔ Loan`) and interest as an **Expense**; Money Lent treats principal returns as a **Transfer** and interest as **Income**. Standalone `EMI` expenses remain allowed when no loan account is linked.
3. **Envelope budgets & credit cards:** `bank`, `cash`, and `upi_wallet` are on-budget by default (with an optional `off_budget` flag per account). Credit card spending deducts from the category envelope immediately; paying the credit card bill is an uncategorized transfer.
4. **Member role permissions:** A `Member` can add/edit/soft-delete their own transactions on shared family accounts and record rent payments; the `Owner` manages accounts, bank reconciliations, budgets, properties/leases, and family member roles.
5. **Prototype archive & Windows target:** Move the existing Node.js prototype (`server.js`, `public/`) into `legacy_web_prototype/` and place the Flutter app at the repository root. Build and test locally on macOS/Android (and prepare Windows desktop build & installer scripts for Windows compilation).
