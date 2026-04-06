# Changelog

All notable changes to ForceQUIT will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed (2026-03-15 -- Neo-Noir Glass Monitor Restyle)
- Applied complete Neo-Noir Glass Monitor design system to SwiftUI
- Added Theme struct with full color token system (backgrounds, accents, borders, glass effects)
- Added GlassCard modifier with gradient background, glass border, inner highlight, 3-layer shadows, hover lift
- Added AmbientGradientCard modifier with teal + purple radial gradient meshes
- Added canonical NeoTitleBar: app icon, teal name, muted tagline, flat About icon, circular window controls
- Added StatusBar footer: green status dot + text + app count left, teal version right
- Added glass AboutModal with dark overlay, layered xl-depth shadows, teal GitHub pill badge
- Added NeoPrimaryButton with gradient fills, glow shadows, hover lift animations
- Styled all app rows as individual glass mini-cards with hover escalation
- Added Color(hex:) extension for hex color support
- Window frame: dark bgVoid background, no OS chrome

### Changed (2026-03-14 -- Repo Ship Phase 3)
- Fixed SPM build: moved real app code from orphaned `sources/main.swift` into `sources/ForceQUIT/main.swift` (SPM target directory) -- app was compiling dead stub without `@main`
- Consolidated scripts/: removed 15 redundant build/deploy/utility scripts, kept only `compile-build-dist.sh` and `test.sh`
- Updated Makefile: all build targets now reference `scripts/compile-build-dist.sh` instead of non-existent `scripts/build.sh` and `scripts/deploy.sh`
- Updated Mac Pro IP from 192.168.68.55 to 192.168.68.210 across all config files

### Fixed (2026-03-14 -- Forensic Code Quality Audit)
- CRITICAL: Replaced hardcoded Apple credential placeholders (`YOUR_APPLE_ID`, `YOUR_APP_PASSWORD`) in `scripts/deploy/multi-channel-deployment.sh` deploy orchestrator with `os.environ.get()` calls and explicit missing-variable error
- CRITICAL: Fixed `compile-build-dist-swift.sh` errant `cd src` (directory doesn't exist), causing all swift build commands to fail under `set -e`; fixed all `../` relative path references; corrected `BUNDLE_ID` to match Info.plist (`com.forcequit.app`)
- HIGH: Added `set -euo pipefail` to `compile-build-dist.sh`; changed `$BUILD_CMD` bare expansion to `eval "$BUILD_CMD"` to handle quoted arguments correctly
- HIGH: Fixed `$?` antipattern in `run-source-linux.sh`, `run-source-macos.sh`, `run-source-mac.sh` -- inlined build commands into `if` conditions
- HIGH: Created missing `Tests/ForceQUITTests/ForceQUITTests.swift` so `swift test` works (Package.swift declared the target but the directory was absent)
- HIGH: Fixed `scripts/test.sh` invalid `swift test --version` dependency check (not a valid subcommand) -- changed to `swift test --help`
- HIGH: Fixed `scripts/utils/quick_launch.sh` non-atomic Package.swift swap with `set -euo pipefail` and trap-based guaranteed restoration
- MEDIUM: Fixed `DEPLOY_HOMEWREW` typo to `DEPLOY_HOMEBREW` in `scripts/deploy.sh` -- Homebrew deploy flag was silently doing nothing
- MEDIUM: Fixed `scripts/code-sign-config.sh` to resolve project root and write all generated files to `signing/` subdirectory instead of CWD
- MEDIUM: Fixed `scripts/code-sign-notarize.sh` entitlements path (`ForceQUIT/ForceQUIT.entitlements` -> `signing/ForceQUIT.entitlements`); fixed `cd`/`cd ..` pattern to subshell
- MEDIUM: Removed invalid `NSMainStoryboardFile` key from `sources/Info.plist` (not applicable to SwiftUI/SPM apps)
- MEDIUM: Removed duplicate `excluded:` top-level key from `.swiftlint.yml` that was silently overriding the first block
- MEDIUM: Fixed `forceQuitApp()` in `sources/main.swift` -- set alert state before calling `refreshApps()` instead of after
- LOW: Fixed `scripts/test-automation.sh` relative `./swift-test-suite.sh` reference to use absolute `SCRIPT_DIR`-based path
- LOW: Removed conflicting `set -e` from `scripts/swift-test-suite.sh` which aborted before test summary when any test suite returned failure
- LOW: Added `set -euo pipefail` and fixed `$?` antipattern in `setup.sh`

### Changed
- Full README.md rewrite -- accurate project description, real feature list based on actual source code, correct project structure, clean human-readable tone (2026-03-07 documentation standardization)
- CHANGELOG.md cleaned up and updated with documentation pass entry
- Documentation cleanup pass: removed AI slop words ("comprehensive"), replaced em dashes with commas, fixed broken path references in CONTRIBUTING.md (`/Sources/ForceQUITSecurity/` -> SECURITY.md, `scripts/build/test-automation.sh` -> `scripts/test-automation.sh`) (2026-03-07)

### Previously Unreleased
- Documentation standardization -- all 15 standard files present at root and docs/
- `CHANGELOG.md` merged and moved to project root
- `CODE_OF_CONDUCT.md` moved to project root
- `SECURITY.md` moved to project root
- `.github/ISSUE_TEMPLATE/bug_report.md` -- structured bug report template
- `.github/ISSUE_TEMPLATE/feature_request.md` -- feature request template
- `.github/PULL_REQUEST_TEMPLATE.md` -- PR checklist template
- `docs/README.md` -- documentation index
- Internal docs relocated to `dev/` (`TODO.md`, `LEARNINGS.md`, `PRD.md`)
- `run-source-linux.sh` -- Linux development runner script added
- `run-source-windows.bat` -- Windows development runner script added
- `.editorconfig` -- Editor configuration for consistent code formatting
- Renamed `build_resources/` to `resources/` (standard naming convention)
- Renamed `AGENT.md` to `AGENTS.md` (plural naming convention)

---

## [2.0.0] - 2025-08-27

### Added
- SWARM 2.0 AI development framework integration
- Multi-modal activation system (GUI, menu bar, hotkeys, shake detection)
- Advanced security framework with SIP compliance
- Performance monitoring and analytics system
- Universal binary support (Intel + Apple Silicon)
- Full test suite with security and performance tests
- Auto-updater system
- Build pipeline with code signing and notarization

### Changed
- Complete architectural redesign using MVVM pattern
- Enhanced UI with SwiftUI and custom animations
- Improved security model with sandboxing and helper tools
- Modular package structure with separate frameworks

### Security
- SIP compliance validation
- Secure privilege escalation with helper tools
- Sandbox security manager implementation
- Authorization framework with proper entitlements

## [1.0.0] - 2024-10-29

### Added
- Initial release of ForceQUIT
- Elegant macOS force quit utility, `sources/main.swift` with `ForceQUITApp`, `ContentView`, `AppRow` components
- SwiftUI-based dark mode user interface with gradient background
- Process detection via `NSWorkspace.shared.runningApplications`
- Single-app and bulk force quit via `NSRunningApplication.forceTerminate()`
- App filtering: regular-policy apps only, excludes self and hidden apps
- Sorted alphabetical process list with app icons and bundle identifiers
- Refresh button with 0.3s async debounce
- Alert feedback for quit success/failure
- `AppDelegate` with `NSApplicationDelegateAdaptor` integration
- Swift Package Manager project structure (`Package.swift`, targets: ForceQUIT + ForceQUITTests)
- macOS 12.0+ minimum deployment target
- Universal binary build support (Intel x64 + Apple Silicon ARM64)
- No external dependencies, native macOS frameworks only (Foundation, AppKit, SwiftUI)
- Dark mode optimized interface
- Multi-modal activation support
- Performance monitoring
- Security compliance with SIP sandboxing

### System Requirements
- macOS 12.0 (Monterey) or later
- Intel Mac or Apple Silicon
- 4GB RAM minimum
- 50MB free disk space
