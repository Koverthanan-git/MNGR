# Home Book — Master SDLC Tracking Sheet

> Offline-first, encrypted, local-network-synced family finance and rental management app built in Flutter + Dart (Drift/SQLite3MultipleCiphers, Riverpod, pure-Dart domain layer, 100% FOSS).

## 1. Phase Overview Matrix

| Phase | Name | Status | Update / Commit | Schema Version | Tests Verified | Detailed Sheet |
|---|---|---|---|---|---|---|
| **1** | Core, Database, Accounts, Transactions, Presets, Backup, Importer & Security | **Completed & Verified** | `Update 102` (`db4fc45`), `Update 103` (`9283fa9`), `Update 104` (`a1d0e18`) | `v1` | 21 / 21 passing | [PHASE_1_CORE_FINANCE.md](phases/PHASE_1_CORE_FINANCE.md) |
| **2** | Local-Network Sync (P2P Encrypted, mDNS, QR Pairing, HLC Merge) | **Completed & Verified** | `Update 105` | `v2` | 25 / 25 passing (total) | [PHASE_2_LOCAL_SYNC.md](phases/PHASE_2_LOCAL_SYNC.md) |
| **3** | Rental Module (Properties, Leases, FIFO Rent, Deposits, PDF, WhatsApp) | **Completed & Verified** | `Update 106` | `v3` | 27 / 27 passing (total) | [PHASE_3_RENTAL.md](phases/PHASE_3_RENTAL.md) |
| **4** | Envelope Budgets, Recurring Schedules, Loans & Savings Goals | **Completed & Verified** | `Update 107` | `v4` | 30 / 30 passing (total) | [PHASE_4_BUDGETS_SCHEDULES_LOANS_GOALS.md](phases/PHASE_4_BUDGETS_SCHEDULES_LOANS_GOALS.md) |
| **5** | Reports, Roles UI, CSV Export, Localization & Release Installers | **Completed & Verified** | `Update 108` | `v4` | 33 / 33 passing (total) | [PHASE_5_REPORTS_ROLES_CSV_INSTALLERS.md](phases/PHASE_5_REPORTS_ROLES_CSV_INSTALLERS.md) |

## 2. SDLC Stage Gates (Applied to Every Phase)

| Stage | Activity | Exit Gate |
|---|---|---|
| **1. Planning & Requirements** | Map functional specs, money rules, and FOSS dependencies | Unclear money/role rules confirmed by user (never guessed) |
| **2. Architecture & Design** | Pure-Dart domain layer, module boundaries, Drift schema & migration | Zero Flutter UI imports in `lib/core/` (domain/sync) and `lib/modules/*/domain/` |
| **3. Implementation** | Code from scratch, dense native Material 3 UI, l10n strings | Clean `flutter analyze --no-fatal-infos` (0 errors, 0 warnings) |
| **4. Verification & Testing** | Automated unit, DB/crypto, integration, and widget tests | 100% passing `flutter test` + desktop build check |
| **5. Security & Privacy Review** | Encryption, role checks, input limits, zero telemetry/cloud | Verified no plaintext leaks, no unvetted crypto, no hardcoded secrets |
| **6. Release & Maintenance** | Versioned GitHub commit (`Update 10x`) + GitHub Actions CI | `home-book-android.apk` & `home-book-windows-x64.zip` published on Releases |

## 3. Repository & Release History

| Update | Commit | Summary |
|---|---|---|
| `Update 101` | `5da15cc` | Base initial Node.js web prototype (later archived to `legacy_web_prototype/`) |
| `Update 102` | `db4fc45` | Phase 1 Flutter app: core, encrypted DB, accounts, ledger, presets, backup, macOS Keychain entitlement fix |
| `Update 103` | `9283fa9` | CSV/Excel `.xlsx`/PDF statement importer, security hardening (PIN backoff, auto-lock, Android `FLAG_SECURE`, backup verify), Keychain popup fix & reset recovery |
| `Update 104` | `a1d0e18` | GitHub Actions workflow (`.github/workflows/build.yml`) for Android APK & Windows builds, Gradle heap capped to `-Xmx2G` for 8 GB Mac |
| `Update 105` | `260b3e9` | Phase 2 local-network P2P encrypted sync, mDNS discovery, QR pairing, Needs Review conflicts, and complete SDLC documentation sheets |
| `Update 106` | `5fc8a08` | Phase 3 Rental module (properties/units/tenants/leases, deterministic monthly charges, FIFO rent + advance allocation, deposit liability, 1-to-1 Finance gateway, PDF receipts, WhatsApp reminders) |
| `Update 107` | `28381c2` | Phase 4 Envelope Budgets (unassigned conservation, overspending reset vs carry-negative), Recurring Schedules (month-end clamping, deterministic keys), Loans (lent/borrowed principal vs interest), and Savings Goals |
| `Update 108` | *(current)* | Phase 5 Reports (5 reports), Full Roles Management UI, Formula-Safe CSV Export, Tamil Localization (`app_ta.arb`), Scrollable Navigation, and Windows Inno Setup Installer |

## 4. Confirmed Cross-Cutting Money & Role Rules

1. **Integer paise only:** `Money(int paise)` — floating-point math is prohibited. Indian format (`₹1,23,456.00`).
2. **Account sign convention:** Assets (`bank`, `cash`, `upiWallet`) positive when owned; liabilities (`creditCard`, `loan`) negative when owed internally (displayed as positive "owed" in UI), guaranteeing `Net Worth = Assets - Liabilities` and invariance on every transfer.
3. **Security deposits (Phase 3):** Liability, not income; move-out deductions record Finance `Deposit Recovery` income and reduce liability.
4. **Loans vs. EMI (Phase 4):** Principal repayment is a Transfer (`Bank ↔ Loan`); interest is Expense/Income; standalone `EMI` category expenses remain allowed.
5. **Budgets (Phase 4):** `bank`, `cash`, `upiWallet` on-budget by default (optional `off_budget` flag); credit card spending deducts from category envelope immediately.
6. **Roles:** `Owner` (full control), `Member` (add/edit/soft-delete own transactions on shared accounts + record rent payments), `Viewer` (read-only). Enforced locally and on receiving sync devices.
