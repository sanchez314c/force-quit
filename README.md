# ForceQUIT

> A macOS force quit utility with a dark, modern UI. Kill apps fast. Restart them safely.

![Version](https://img.shields.io/badge/version-2.0.0-blue.svg)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Swift](https://img.shields.io/badge/Swift-5.9+-FA7343?logo=swift)](https://swift.org/)
[![Platform](https://img.shields.io/badge/Platform-macOS%2012.0%2B-lightgrey)](https://github.com/sanchez314c/force-quit/releases)

<p align="center">
  <img src="resources/screenshots/main-app-window.png" alt="ForceQUIT" width="480">
</p>

ForceQUIT replaces the built-in macOS force quit dialog with something that actually looks good and does more. It shows all running apps with their icons, lets you kill them one at a time or all at once, and stays out of your way while doing it. Built entirely with SwiftUI on native macOS frameworks -- no external dependencies.

## Features

- **Dark mode UI** -- gradient background, rounded cards, clean typography
- **Single or bulk force quit** -- kill one app or nuke them all
- **App filtering** -- only shows user-facing apps, hides system processes and itself
- **Sorted app list** -- alphabetical with app icons and bundle identifiers
- **Refresh with debounce** -- 0.3s async refresh so the UI stays smooth
- **Alert feedback** -- tells you what worked and what didn't
- **SIP compliant** -- respects System Integrity Protection, won't touch protected processes
- **No network access** -- zero data collection, fully offline
- **Universal binary** -- runs native on both Intel and Apple Silicon Macs
- **Keyboard accessible** -- full keyboard navigation support

## Tech Stack

| Component | Technology |
|-----------|-----------|
| Language | Swift 5.9+ |
| UI Framework | SwiftUI with AppKit integration |
| Platform | macOS 12.0+ (Monterey) |
| Package Manager | Swift Package Manager |
| Build System | SPM + Makefile + custom shell scripts |
| Linter | SwiftLint |
| Testing | XCTest |
| CI/CD | GitHub Actions |

No third-party dependencies. The app uses only native macOS frameworks: Foundation, AppKit, and SwiftUI.

## Prerequisites

- **macOS 12.0+** (Monterey or later)
- **Xcode 14.0+** or Swift 5.9+ command line tools
- **Git**

## Quick Start

```bash
# Clone it
git clone https://github.com/sanchez314c/force-quit.git
cd force-quit

# Run from source
./run-source-macos.sh
```

That's it. The script checks for Swift, resolves packages, builds, and launches.

## Installation

### Option 1: Run from Source (Development)

```bash
git clone https://github.com/sanchez314c/force-quit.git
cd force-quit
./run-source-macos.sh
```

Or manually:

```bash
swift run ForceQUIT
```

### Option 2: Build a Release Binary

```bash
# Standard release build
swift build -c release

# The binary ends up at:
# .build/release/ForceQUIT
```

### Option 3: Use the Build Scripts

```bash
# Full build with distribution packaging
./scripts/compile-build-dist.sh

# Universal binary (Intel + Apple Silicon)
./scripts/compile-build-dist.sh --arch universal

# Signed and notarized (requires Apple Developer certs)
./scripts/compile-build-dist.sh --sign --notarize
```

### Option 4: Use the Makefile

```bash
make build              # Release build
make build-debug        # Debug build
make build-universal    # Universal binary
make install-local      # Build + copy to ~/Applications
make run                # Run from source
```

Run `make help` to see all available targets.

### Setup Script

For first-time setup of the dev environment:

```bash
./setup.sh
```

This creates the directory structure, makes scripts executable, and resolves SPM dependencies.

## Usage

### Launch

- **From source**: `./run-source-macos.sh` or `swift run ForceQUIT`
- **Compiled binary**: `./run-macos.sh` or double-click ForceQUIT.app
- **Linux dev mode**: `./run-source-linux.sh` (requires Swift on Linux)

### Using the App

When ForceQUIT opens, it shows a scrollable list of all running user-facing applications. Each row shows the app icon, name, and bundle identifier.

- Click the **red X** button on any row to force quit that single app
- Click **Force Quit All** to terminate every listed app at once
- Click **Refresh** to reload the app list
- An alert pops up after each action to confirm what happened

The app automatically filters out system processes, hidden apps, and itself. Only regular activation policy apps show up in the list.

### Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| Cmd+Q | Quit ForceQUIT itself |
| Cmd+R | Restart selected application |
| Cmd+F | Focus search field |
| Up/Down | Navigate the process list |
| Enter | Show process details |

## Configuration

### App Data Location

```
~/Library/Application Support/ForceQUIT/
  config.json        -- app configuration
  preferences.plist  -- user preferences
  logs/              -- application logs
  temp/              -- temporary files
```

### Environment Variables

```bash
FORCEQUIT_LOG_LEVEL=debug     # Set log verbosity
FORCEQUIT_DEBUG=1             # Enable debug mode
FORCEQUIT_NO_ANIMATIONS=1    # Disable UI animations
```

## Project Structure

```
force-quit/
  sources/
    main.swift                 -- app entry point (ForceQUITApp, ContentView, AppRow)
    ForceQUIT/main.swift       -- simplified test entry point
    Info.plist                 -- app bundle metadata
  Package.swift                -- SPM config (target: ForceQUIT, macOS 12+)
  Makefile                     -- build, test, lint, deploy targets
  scripts/
    compile-build-dist.sh      -- main build + distribution script
    compile-build-dist-swift.sh -- Swift-specific build script
    test.sh                    -- test runner
    deploy.sh                  -- deployment script
    code-sign-notarize.sh      -- signing and notarization
    create-dmg.sh              -- DMG installer builder
    ...
  docs/                        -- user and developer documentation
  dev/                         -- internal specs, PRDs, research notes
  resources/
    icons/                     -- app icons (PNG, ICNS)
    screenshots/               -- app screenshots
  .github/
    workflows/ci-cd.yml        -- GitHub Actions pipeline
    ISSUE_TEMPLATE/            -- bug report and feature request templates
    PULL_REQUEST_TEMPLATE.md   -- PR checklist
  .swiftlint.yml               -- linter configuration
  run-source-macos.sh          -- run from source on macOS
  run-source-linux.sh          -- run from source on Linux
  run-source-windows.bat       -- run from source on Windows
  run-macos.sh                 -- run compiled binary on macOS
  setup.sh                     -- dev environment setup
```

## Testing

```bash
# Run unit tests
swift test

# Use the Makefile
make test           # unit tests
make test-all       # all suites with coverage
make test-integration
make test-ui

# Full quality check (lint + security + tests)
make quality-check
```

## CI/CD

The project includes a GitHub Actions pipeline (`.github/workflows/ci-cd.yml`) that runs on pushes to `main` and `develop`, plus on pull requests. The pipeline:

1. Runs SwiftLint and security scans
2. Executes unit, integration, performance, and security test suites
3. Builds a universal binary (Intel + Apple Silicon)
4. Signs and notarizes the build (on main branch and tagged releases)
5. Creates GitHub releases for version tags

## Security

ForceQUIT is built with security as a priority:

- **SIP compliant** -- never touches System Integrity Protection processes
- **Sandbox aware** -- respects macOS sandbox constraints
- **No network access** -- the app never phones home
- **No data collection** -- everything stays on your machine
- **Code signed** -- releases are signed with Apple Developer ID and notarized
- **Minimal permissions** -- only requests what it actually needs

To report a security vulnerability, do not open a public issue. See [SECURITY.md](SECURITY.md) for reporting instructions.

## Contributing

Contributions welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for the full guide.

Short version:

1. Fork it
2. Create a feature branch (`git checkout -b feature/your-thing`)
3. Follow Swift API guidelines and pass SwiftLint
4. Write tests for new functionality
5. Submit a pull request

## Documentation

Full docs are in the `docs/` directory:

- [Installation Guide](docs/INSTALLATION.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Development Guide](docs/DEVELOPMENT.md)
- [API Reference](docs/API.md)
- [Build & Compile](docs/BUILD_COMPILE.md)
- [Deployment](docs/DEPLOYMENT.md)
- [FAQ](docs/FAQ.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)

## License

MIT License. Copyright (c) 2025 J. Michaels (sanchez314c). See [LICENSE](LICENSE) for details.

## Links

- [Report a Bug](https://github.com/sanchez314c/force-quit/issues)
- [Request a Feature](https://github.com/sanchez314c/force-quit/issues/new?labels=enhancement)
- [Security Policy](SECURITY.md)
- [Code of Conduct](CODE_OF_CONDUCT.md)
