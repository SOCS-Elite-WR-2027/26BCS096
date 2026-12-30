# Changelog

---

## [19b0664] - 2026-12-30 13:46:46 IST

- **Progression**: `81dbc88` --> `27350e8` --> `19b0664`
- **Old Commit Hash**: `81dbc88`
- **New Commit Hash**: `19b0664`
- **Timestamp (IST)**: `2026-12-30 13:46:46 IST`
- **Commit Message**: `Establish responsive design system`

### Progression Summary
Added centralized design tokens in `app_tokens.dart` covering outdoor-readable colors, spacing, radii, borders, and mobile/tablet/desktop breakpoints.
Expanded `app_theme.dart` with Material 3 typography, 48px min-height button styles, high-contrast input borders, and divider styling meeting WCAG AA contrast.
Created reusable `ResponsiveContentContainer`, `SurveyCard`, `SurveyFormField`, `SurveyDataTable`, and `SurveyDialog.confirm` components in `design_system.dart`.
Updated `AppShell` (extended desktop rail), all screens, and widget tests to verify mobile, tablet, desktop, and reusable component layouts.

### Keylogger Report
No keylogger log recorded for this session in `setup/keylogger/Windows/logs/`.
Only the `.gitkeep` placeholder file is present in the logs directory at commit time.
No keystroke activity could be compared against the committed design system changes.
Run `setup/keylogger/Windows/check.ps1` to confirm logging status before future sessions.

---

## [81dbc88] - 2026-12-30 13:35:37 IST

- **Progression**: `31b562b` --> `20eb674` --> `81dbc88`
- **Old Commit Hash**: `31b562b`
- **New Commit Hash**: `81dbc88`
- **Timestamp (IST)**: `2026-12-30 13:35:37 IST`
- **Commit Message**: `Add application navigation`

### Progression Summary
Unified SurveyorSight navigation around six consistent modules and routes: Dashboard, Projects, GPS Points, Map, Measurements, and Reports.
Added the responsive `AppShell` with a persistent `NavigationRail` on wide screens (`>= 720px`) and a `Drawer` plus horizontal chip strip on compact screens.
Created dedicated module screens for Projects, GPS Points, Map, Measurements, and Reports, and updated Dashboard, HomeScreen, and `main.dart` named routes.
Expanded widget tests to verify Home module links, wide-screen `NavigationRail` switching, compact-screen `Drawer` navigation, and active-state indicators.

### Keylogger Report
No keylogger log recorded for this session in `setup/keylogger/Windows/logs/`.
Only the `.gitkeep` placeholder file is present in the logs directory at commit time.
No keystroke activity could be compared against the committed navigation changes.
Run `setup/keylogger/Windows/check.ps1` to confirm logging status before future sessions.

---

## [31b562b] - 2026-12-30 12:27:18 IST

- **Progression**: `98c88be` --> `31b562b`
- **Old Commit Hash**: `98c88be`
- **New Commit Hash**: `31b562b`
- **Timestamp (IST)**: `2026-12-30 12:27:18 IST`
- **Commit Message**: `Create SurveyorSight home page`

### Progression Summary
Built the welcoming SurveyorSight home page with a slate-teal hero banner, land-surveying description, and high-visibility Get Started button.
Added shared module definitions and a destination Dashboard screen with overview tiles and an interactive module switcher.
Created a responsive Main Modules navigation grid covering Dashboard, Field Surveys, Benchmarks, Maps & Plots, and Reports.
Updated app routing, field-tool theme styling, and widget tests covering branding and navigation flows.

### Keylogger Report
No keylogger log recorded for this session in `setup/keylogger/Windows/logs/`.
Only the `.gitkeep` placeholder file is present in the logs directory at commit time.
No keystroke activity could be compared against the committed source changes.
Run `setup/keylogger/Windows/check.ps1` to confirm logging status before future sessions.

---

## [98c88be] - 2026-12-30 12:20:10 IST

- **Progression**: `175ae88` --> `98c88be`
- **Old Commit Hash**: `175ae88`
- **New Commit Hash**: `98c88be`
- **Timestamp (IST)**: `2026-12-30 12:20:10 IST`
- **Commit Message**: `Initial SurveyorSight project setup`

### Progression Summary
Copied the shared Common-Template structure into `26BCS096/` while keeping `Common-Template/` untouched.
Initialized the Flutter project scaffold in `Source-Code/` with package name `surveyor_sight` and visible branding `SurveyorSight`.
Added `.gitignore`, `setup/keylogger/Windows/logs/.gitkeep`, theme/shell starter files, smoke test, and platform branding files.
Updated `README.md` with SurveyorSight documentation while preserving the student identity line.

### Keylogger Report
No keylogger log recorded for this session in `setup/keylogger/Windows/logs/`.
Only the `.gitkeep` placeholder file is present in the logs directory at commit time.
No keystroke activity could be compared against the committed baseline setup files.
Run `setup/keylogger/Windows/check.ps1` to confirm logging status before future sessions.

---
