# Phase 5 SDLC Sheet — Reports, Roles UI, CSV Export, Localization & Installers

- **Status:** Planned (Not Started)
- **Target Schema Version:** `v4` / `v5`
- **Depends On:** Phase 4

---

## 1. Planning & Requirements
- **5 Reports:**
  1. Cash Flow (income vs. expense over period, transfers excluded)
  2. Category Spending breakdown (expanding splits accurately)
  3. Net Worth trend (assets vs. liabilities over time)
  4. Budget vs. Actual
  5. Rent Collection & Arrears (when Rental module enabled)
- **Full Roles Management UI:** Add/edit/deactivate `Owner`, `Member`, and `Viewer` accounts and propagate role updates cleanly over Sync.
- **CSV Export:** Export ledger/reports cleanly using `StatementParser.sanitizeCsvCell` (formula-injection safe) and existing duplicate-detecting importer.
- **Tamil Localization (`app_ta.arb`):** Complete extraction of all UI strings across Phases 1–5 into ARB files and add Tamil (`ta`) translation template/switcher.
- **Release Installers & Signing:**
  - Android APK release signing (via GitHub Actions Secrets — never committed to repo)
  - Windows desktop installer packaging (Inno Setup script or MSIX via GitHub Actions `windows-latest`)
  - Optional Linux AppImage/tarball & macOS `.dmg`

## 2. Architecture & Design (Planned)
- `lib/modules/finance/domain/report_engine.dart` (pure Dart)
- `lib/modules/finance/domain/csv_exporter.dart` (pure Dart, formula-injection neutralized)
- `lib/modules/finance/ui/reports_screen.dart` (dense tabular summaries + simple native charts if helpful, zero decorative animation)
- `lib/l10n/app_ta.arb` + locale switcher in `SettingsScreen`
- Installer config: `packaging/windows/home_book.iss` + `.github/workflows/build.yml` release-signing support

## 3. Planned Verification Gates
- Numerical accuracy tests verifying all 5 reports match raw ledger entries (integer paise).
- Full end-to-end integration tests covering `Owner`, `Member`, and `Viewer` locally and over simulated sync.
- CSV export → re-import round-trip produces 0 non-duplicate entries.
- Green GitHub Actions builds producing signed `home-book-android.apk` and Windows installer.
