# Phase 1 SDLC Sheet — Core, Database, Finance, Importer & Security

- **Status:** Completed & Verified
- **Delivered In:** `Update 102` (`db4fc45`), `Update 103` (`9283fa9`), `Update 104` (`a1d0e18`)
- **Database Schema Version:** `v1`

---

## 1. Planning & Requirements
- Pure Dart core with zero UI imports (`lib/core/`, `lib/modules/finance/domain/`).
- Integer paise money storage and Indian currency formatting (`₹1,23,456.00`).
- Account types: `bank`, `cash`, `upiWallet`, `creditCard`, `loan` (UPI apps linked to banks are payment methods, not separate accounts).
- Transaction types: `expense`, `income`, `transfer` (atomic single row with independent `status` and `toStatus`).
- Derived balances (`opening + signed non-deleted, non-void entries`) and Net Worth (`Assets - Liabilities`).
- Splits must sum exactly to the transaction total.
- Statuses: `none`, `cleared`, `reconciled`, `void`, plus statement reconciliation with visible adjustment entries.
- Soft delete with Trash & Restore.
- Fast entry: 16 Indian default categories, editable one-tap presets (`Tea`, `Coffee`, `Snack`, `Tea + Snack` as split), remembered last account/category per type, `Save & Add Another`, `Duplicate`.
- Historical statement importer supporting **CSV**, **Excel (`.xlsx`)**, and **PDF** (including password-protected bank PDFs), duplicate detection, full row editing, and option to preserve current balances.
- Security: encrypted SQLite DB (`SQLite3MultipleCiphers`), App Lock (PBKDF2 PIN + biometrics + brute-force backoff + background/idle auto-lock), encrypted `.hbbackup` backup/restore/verify, Android `FLAG_SECURE`.
- English first via `l10n.yaml` / `app_en.arb`, ready for Tamil (`app_ta.arb`).
- Dense, plain, native-feeling Material 3 UI with zero decorative animations.

## 2. Architecture & Design
- **Key Modules:**
  - `lib/core/money/money.dart` — `Money`, `IndianMoneyFormatter`
  - `lib/core/auth/role.dart` — `FamilyRole`, `FamilyMember`, `DomainAction`, `RoleGuard`
  - `lib/core/sync/hlc.dart` — `HlcTimestamp`, `HlcClock`, `ClockSkewException`
  - `lib/core/database/core_tables.dart`, `lib/core/database/app_database.dart` — Drift + `SQLite3MultipleCiphers` (`PRAGMA cipher` + `PRAGMA hexkey`)
  - `lib/core/security/app_lock_service.dart`, `backup_crypto.dart`, `backup_service.dart`, `flutter_secure_adapters.dart`
  - `lib/modules/finance/domain/models.dart`, `balance_engine.dart`, `transaction_validator.dart`, `seeds.dart`, `statement_parser.dart`
  - `lib/modules/finance/data/finance_tables.dart`, `finance_repository.dart`
  - `lib/modules/finance/ui/` — `overview_screen.dart`, `accounts_screen.dart`, `transactions_screen.dart`, `transaction_form_dialog.dart`, `statement_import_dialog.dart`, `trash_screen.dart`, `ui_helpers.dart`
  - `lib/app/` — `app.dart`, `navigation.dart`, `providers.dart`, `lock_screen.dart`, `settings_screen.dart`
- **Database Tables (`v1`):** `family_members`, `app_settings`, `accounts`, `categories`, `transactions`, `transaction_splits`, `quick_presets`.
- **Key Security Design Decision:** Only the single 256-bit DB encryption key (`home_book_db_key_hex_v1`) resides in the OS Keychain/Keystore (cached in memory per session); PIN hash, lockout counters, and auto-lock settings reside in `EncryptedDbSecretKeyStore` inside the already-encrypted SQLite DB to avoid macOS Keychain popup spam.

## 3. Implementation Summary
- Archived legacy Node.js prototype to `legacy_web_prototype/`.
- Installed Flutter `3.50.1` / Dart `3.14.0` (analytics disabled).
- Configured `sqlite3` 3.9.4 hook with `source: sqlite3mc` (replacing EOL `sqlcipher_flutter_libs`).
- Added FOSS importer packages: `csv` (MIT), `archive` + `xml` (MIT), `pdf_document` + `pdf_graphics` (Apache-2.0).
- Added `.github/workflows/build.yml` for free cloud Android APK + Windows builds and lowered `android/gradle.properties` to `-Xmx2G`.

## 4. Verification & Testing
| Test File | What It Proves | Result |
|---|---|---|
| `test/core/money_and_auth_test.dart` | Indian formatting, exact paise parsing, HLC skew check, `RoleGuard`, PBKDF2 PIN, `BackupCrypto`, `SQLite3MultipleCiphers` encryption & wrong-key rejection | Passed (7 tests) |
| `test/finance/finance_phase1_test.dart` | Seeded Indian categories/presets, transfer Net Worth invariance, split enforcement & `Tea + Snack` split reporting, soft delete/restore/void/duplicate/defaults, reconciliation adjustment, encrypted backup round-trip | Passed (6 tests) |
| `test/finance/statement_import_and_security_test.dart` | CSV BOM/Indian dates/duplicates/balance preservation, `.xlsx` zip workbook parsing, PDF text-statement parsing (incl. space-padded rows), CSV formula neutralization, 5-attempt PIN exponential lockout, backup integrity verify | Passed (6 tests) |
| `test/widget_test.dart` | End-to-end account creation, `Tea + Snack` preset Net Worth update, PIN lock/unlock screen | Passed (2 tests) |
| Static analysis | `flutter analyze --no-fatal-infos` | 0 errors, 0 warnings |
| Pure-Dart isolation | `grep` for `package:flutter` / `package:material_ui` in domain & core logic | 0 UI imports |
| Desktop build | `flutter build macos --debug` | Succeeded |

## 5. Deployment / Run Guide
- Run tests: `flutter test`
- Run locally on macOS: `flutter run -d macos`
- Cloud Android APK & Windows builds: GitHub Actions → `https://github.com/Koverthanan-git/MNGR/releases`

## 6. Issues Resolved & Retrospective
- **Drift naming collision:** Annotated Drift rows with `@DataClassName('*Row')`.
- **SQLite3MultipleCiphers PRAGMA:** Switched from SQLCipher's `cipher_version` + `key` to `PRAGMA cipher;` + `PRAGMA hexkey`.
- **Xcode 27 plugin mismatch:** Resolved via `sudo xcodebuild -runFirstLaunch`.
- **macOS Keychain `-34018` & `-128` spam:** Switched to `MacOsOptions(usesDataProtectionKeychain: false)`, added in-memory Keychain cache, moved PIN/lockout metadata into encrypted SQLite, and added Retry / `Move Old DB Aside & Start Fresh` bootstrap recovery.
- **Import dialog 2.4px overflow:** Added `isExpanded: true`, ellipsis truncation, and padded dropdowns.
- **macOS 8 GB RAM constraint:** Avoided Android Studio; added GitHub Actions cloud builds and capped Gradle heap to `-Xmx2G`.
