# CLAUDE.md

Context for AI assistants working on the ForceQUIT repository.

## What This Project Is

ForceQUIT is a macOS utility that replaces the built-in force quit dialog with a dark-mode SwiftUI app. It shows running user-facing applications with their icons and bundle identifiers, lets you kill one at a time or all at once, and refreshes the list after each action.

It is a single-file SwiftUI app. There is no backend, no server, no database.

## Tech Stack

- **Language**: Swift 5.9+
- **Frameworks**: SwiftUI, AppKit, Foundation (all native, no external dependencies)
- **Build**: Swift Package Manager (`Package.swift`)
- **Platform**: macOS 12.0+ (Monterey and later)
- **Architecture**: Universal binary, Intel x86_64 + Apple Silicon arm64

## Source Structure

```
sources/
  main.swift              -- The entire app: ForceQUITApp (@main), ContentView, AppRow
  ForceQUIT/main.swift    -- Disabled alternate entry point, @main commented out
  Info.plist              -- Bundle metadata: com.forcequit.app, version 2.0.0
Package.swift             -- SPM config, target path Sources/ForceQUIT, macOS .v12
Makefile                  -- Convenience targets: build, test, lint, quality-check
```

**Note**: Package.swift declares `path: "Sources/ForceQUIT"` (uppercase S) but the actual directory is `sources/` (lowercase). This is an open inconsistency tracked in `docs/TODO.md`.

## Key Functions

- `ContentView.refreshApps()` -- reads `NSWorkspace.shared.runningApplications`, filters by `activationPolicy == .regular`, excludes self and hidden apps, sorts alphabetically, 0.3s async debounce
- `ContentView.forceQuitApp(_:)` -- calls `app.forceTerminate()`, alerts on success/failure, refreshes list
- `ContentView.forceQuitAll()` -- iterates all listed apps, calls `forceTerminate()` on each, summary alert
- `AppRow` -- SwiftUI view, takes `NSRunningApplication` and a closure for the force quit action

## Common Commands

```bash
# Run from source (macOS only)
./run-source-macos.sh

# Build release binary
swift build -c release

# Run tests
swift test

# Lint
make lint

# Full release build (universal + DMG)
./scripts/compile-build-dist.sh --arch universal --config release --dmg

# See all Makefile targets
make help
```

## Important Notes for AI Assistants

1. The actual app code is in `sources/main.swift` (lowercase). The Package.swift target path `Sources/ForceQUIT` points to a different location. Do not confuse these.

2. `sources/ForceQUIT/main.swift` has `@main` disabled. It is a vestigial file. Do not add `@main` back to it without removing it from `sources/main.swift`.

3. There are no production-ready `ProcessManager`, `PerformanceMonitor`, or `ConfigurationManager` classes yet. `docs/API.md` documents the intended future architecture, not what exists today.

4. All process operations go through `NSRunningApplication.forceTerminate()`. This returns `Bool` -- check the return value, it is not a guarantee of termination.

5. The app filters out system processes via `activationPolicy == .regular`. Do not remove this filter -- it protects against accidentally showing kernel tasks.

6. Scripts in `scripts/` have been organized into `scripts/deploy/` and `scripts/utils/` subdirectories. The Makefile and CI workflow reference some scripts that may need path corrections.

7. This project has no external Swift package dependencies. Do not add any without explicit instruction.
