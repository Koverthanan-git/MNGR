# Phase 5 SDLC Sheet — Reports, Roles UI, CSV Export, Localization & Installers

- **Status:** Completed & Verified
- **Delivered In:** `Update 108`
- **Database Schema Version:** `v4`

---

## 1. Planning & Requirements
- **5 Reports:** Cash Flow (excluding transfers), Category Spending (expanding splits), Net Worth Trend, Budget vs. Actual, and Rent Collection & Arrears.
- **Full Roles Management UI:** Owner can add members and promote/demote `Owner` / `Member` / `Viewer` roles (protecting against demoting the last active Owner).
- **CSV Export:** Formula-injection-safe export (`CsvExporter`) pairing cleanly with duplicate-detecting CSV import.
- **Tamil Localization (`app_ta.arb`):** Full Tamil ARB translation + live English/Tamil switcher in Settings.
- **Installers:** Windows Inno Setup script (`packaging/windows/home_book.iss`) and GitHub Actions cloud builds producing `home-book-android.apk`, `home-book-windows-x64.zip`, and `HomeBook-Setup-x64.exe`.

## 2. Architecture & Design
- **Pure-Dart Engines:**
  - `lib/modules/finance/domain/report_engine.dart` (`ReportEngine`)
  - `lib/modules/finance/domain/csv_exporter.dart` (`CsvExporter`)
- **UI & Localization:**
  - `lib/modules/finance/ui/reports_screen.dart` (`ReportsScreen`)
  - `lib/modules/finance/ui/transactions_screen.dart` (`Export CSV` button)
  - `lib/app/settings_screen.dart` (Member role selector + Language switcher)
  - `lib/app/navigation.dart` (Scrollable `NavigationRail` + mobile `Drawer`)
  - `lib/l10n/app_ta.arb` + generated `app_localizations_ta.dart`
- **Packaging:**
  - `packaging/windows/home_book.iss`
  - `.github/workflows/build.yml`

## 3. Verification & Testing
| Check (`test/finance/phase5_reports_csv_roles_test.dart` & full suite) | Result |
|---|---|
| Cash Flow (transfers excluded), Category Spending (splits expanded), Net Worth trend, Budget vs Actual accuracy | **Passed** |
| CSV export formula-injection neutralization & round-trip duplicate detection | **Passed** |
| Owner role promotion/demotion & `RoleGuard` enforcement | **Passed** |
| Full test suite (`flutter test`) | **33 / 33 Passed** |
| Static analysis (`flutter analyze --no-fatal-infos`) | **0 errors, 0 warnings** |
| macOS desktop build (`flutter build macos --debug`) | **Succeeded** |
