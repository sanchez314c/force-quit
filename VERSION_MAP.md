# VERSION_MAP

## Active Version

**Current**: 2.0.0
**Status**: Released
**Release Date**: 2025-08-27
**Bundle Identifier**: com.forcequit.app
**Minimum macOS**: 12.0 (Monterey)
**Swift Version**: 5.9+
**Universal Binary**: Yes (Intel x86_64 + Apple Silicon arm64)

## Version History

| Version | Date | Status | Notes |
|---------|------|--------|-------|
| 2.0.0 | 2025-08-27 | Released | Full SwiftUI redesign, universal binary, SWARM 2.0 build pipeline |
| 1.0.0 | 2024-10-29 | Archived | Initial release, SwiftUI dark mode UI, NSWorkspace process detection |

## Archive Locations

| Version | Archive Path |
|---------|-------------|
| 1.0.0 | `archive/force-quit_20260207_020311.zip` |
| CHANGELOG pre-merge | `archive/merged/CHANGELOG.dev.md`, `archive/merged/CHANGELOG.docs.md` |

## Version Details

### 2.0.0 (Current)

**Entry Points**:
- `sources/main.swift` -- `@main struct ForceQUITApp`, `ContentView`, `AppRow`
- `sources/ForceQUIT/main.swift` -- disabled alternate entry (kept for reference)
- `sources/Info.plist` -- bundle metadata, version `2.0.0`, build `1`

**Package Config**: `Package.swift`
- Target: `ForceQUIT`, path `Sources/ForceQUIT`
- Test target: `ForceQUITTests`, path `Tests/ForceQUITTests`
- Platforms: `.macOS(.v12)`
- Swift settings: `BareSlashRegexLiterals`, `ConciseMagicFile`, `ForwardTrailingClosures`, `ImportObjcForwardDeclarations`
- Defines: `SWIFTUI_FORCE_QUIT`, `DARK_MODE_OPTIMIZED`

**Key Changes from 1.0.0**:
- Complete SwiftUI architecture with `@NSApplicationDelegateAdaptor`
- Universal binary build system via `scripts/compile-build-dist.sh`
- GitHub Actions CI/CD pipeline (`.github/workflows/ci-cd.yml`)
- Code signing and notarization pipeline
- SwiftLint configuration (`.swiftlint.yml`)
- Full documentation standardization

### 1.0.0 (Archived)

Initial implementation. Core `ForceQUITApp` struct with `ContentView` and `AppRow`. Process detection via `NSWorkspace.shared.runningApplications`, force quit via `NSRunningApplication.forceTerminate()`. Filtering by `activationPolicy == .regular`, excludes self and hidden apps.

## Upcoming

See `docs/TODO.md` for planned features and known issues.
