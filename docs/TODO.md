# TODO

Known issues, planned features, and technical debt for ForceQUIT.

## Known Issues

### Build / Source Structure
- `Package.swift` declares source path as `Sources/ForceQUIT` but the actual directory is `sources/` (lowercase). Swift build on case-sensitive file systems will fail. The `sources/ForceQUIT/main.swift` file exists as a workaround reference file with `@main` disabled.
- `sources/ForceQUIT/main.swift` has the `@main` annotation commented out to avoid duplicate entry point conflicts. This file is vestigial and should either be removed or promoted to a proper non-entry module.
- CI workflow references `swift-test-suite.sh` and `swift-build-universal.sh` in the root, but these scripts do not exist in the root -- they are in `scripts/`. The CI jobs will fail unless these are symlinked or the paths are corrected.

### Documentation
- `docs/INSTALLATION.md` references `https://github.com/username/force-quit/releases` -- should be `https://github.com/sanchez314c/force-quit/releases`.
- `docs/QUICK_START.md` references App Store download which does not exist yet.
- `docs/API.md` documents a `ProcessManager` class, `PerformanceMonitor`, and `ConfigurationManager` that are planned/aspirational -- the current `sources/main.swift` does not contain these. These are accurate specs for the intended architecture, not the current implementation.

## Planned Features

### High Priority
- Search/filter field to find apps by name when the list is long
- Process hierarchy visualization (show parent-child relationships)
- Batch select with checkboxes instead of "Force Quit All" nuking everything
- Proper `Sources/ForceQUIT/` directory cleanup -- reconcile source path with Package.swift

### Medium Priority
- CPU and memory columns per row (use `NSRunningApplication` where available, fall back to `proc_pid_rusage`)
- Window resize support (current fixed 450x600 is restrictive on larger displays)
- Keyboard shortcut for refresh (Cmd+R)
- Safe Restart: terminate then relaunch via `NSWorkspace.shared.open(url)` using the app's bundle URL

### Low Priority
- Auto-refresh on a configurable interval (e.g., every 5 seconds)
- Sort options: alphabetical (current), by launch time, by memory
- Light mode support (currently dark-mode-only)
- Preferences window: refresh interval, sort order, filter presets

## Technical Debt

### Source Organization
- The `sources/` vs `Sources/` inconsistency needs a definitive resolution. Either rename the directory and update Package.swift, or add a symlink.
- `sources/main.swift` contains all app logic in a single file (~255 lines). Should be split into at minimum: `App.swift`, `ContentView.swift`, `AppRow.swift`.

### Testing
- No tests exist in `Tests/ForceQUITTests/`. The test target is declared in Package.swift but empty. Need at minimum: process filtering logic tests, `forceQuitAll()` success/failure count tests.
- CI matrix runs four test types (unit, integration, performance, security) but all call scripts that don't exist yet.

### CI/CD
- `ci-cd.yml` has `SwiftLint Analysis` step with `if: false` -- enable this once SwiftLint is confirmed installed on macOS-14 runners.
- Signing and notarization jobs require secrets that are not yet configured in the repository settings.

### Code Quality
- `ContentView` handles state, business logic (process filtering, force quit), and UI all in one struct. Should extract process management into an `@ObservedObject` or `@StateObject` view model.
- Error handling is alert-only. Persistent errors (e.g., repeated `forceTerminate()` failures) should log to `os.log`.

## Research

- Investigate `NSRunningApplication.activationPolicy` edge cases: some electron apps and background agents show `activationPolicy == .regular` but should not appear in a force-quit tool.
- Evaluate `NSWorkspace.shared.notificationCenter` for live process change notifications instead of polling via Refresh button.
- Check whether `Process` (Foundation) or `NSRunningApplication.terminate()` (graceful) should be offered before escalating to `forceTerminate()`.
