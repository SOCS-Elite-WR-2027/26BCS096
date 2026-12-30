# SurveyorSight

Student repository - Sanmati G J - 26BCS096

Flutter mobile application scaffolded from the `Common-Template` repository.

## Project Structure

| Path | Purpose |
| :--- | :--- |
| `Source-Code/` | Flutter application (**SurveyorSight**, Dart package `surveyor_sight`). All `flutter` commands run here. |
| `apk/` | Release APKs copied here after `flutter build apk --release`. |
| `assets/screenshots/` | App screenshots for documentation and changelog entries. |
| `setup/` | Template scaffolding, OpenCode/agent skill (`commit-progression-changelog-builder`), and Windows keylogger helpers. |
| `opencode.json` | OpenCode configuration pointing to `./setup/.agents/skills`, `setup/AGENTS.md`, and `/commit`. |

## Application Entry Point & Branding

- **Display Name:** `SurveyorSight`
- **Package Name:** `surveyor_sight`
- **Entry Point:** `Source-Code/lib/main.dart` (`SurveyorSightApp`)
- **Theme:** `Source-Code/lib/theme/app_theme.dart` (`AppTheme`)
- **Home Shell:** `Source-Code/lib/screens/home_screen.dart` (`HomeScreen`)
- **Platform Branding:** Configured in `android/app/src/main/AndroidManifest.xml`, `ios/Runner/Info.plist`, `web/index.html`, and `web/manifest.json`.

## Running & Building

Once the Flutter SDK is installed and available on `PATH`, run from `Source-Code/`:

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run
flutter build apk --release
```

> **Note:** This initial scaffold contains the core Flutter configuration, app shell, theme, smoke test, and platform branding files. Run `flutter create . --project-name surveyor_sight` only if you need Flutter to generate the remaining native Gradle/Xcode runner files (back up `lib/`, `test/`, and `pubspec.yaml` first or inspect `git diff` afterward).
