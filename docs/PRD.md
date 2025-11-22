# Product Requirements Document

## Overview

**Product**: ForceQUIT
**Version**: 2.0.0
**Platform**: macOS 12.0+ (Monterey and later)
**Author**: J. Michaels
**Repository**: https://github.com/sanchez314c/force-quit

## Problem Statement

macOS ships with a basic force quit dialog (Cmd+Option+Esc) that shows a flat list of applications with a single "Force Quit" action. It has no icons, no bundle identifiers, no bulk actions, and no visual feedback beyond a spinner. Users dealing with frozen applications have to hunt through an unsorted list with no distinguishing information.

ForceQUIT replaces this with a tool that looks good, works reliably, and surfaces the information needed to make informed decisions about which processes to kill.

## Goals

1. Show all user-facing running applications with their icons, names, and bundle identifiers.
2. Allow single-app or bulk force quit with confirmation feedback.
3. Filter out system processes, hidden apps, and the app itself automatically.
4. Be fast -- refresh should complete in under 1 second.
5. Be safe -- never touch SIP-protected processes.
6. Be self-contained -- no external dependencies, no network access.

## Non-Goals

- Does not replace Activity Monitor for power users who need CPU/memory columns and process tree views.
- Does not provide process scheduling, priority adjustment, or system-level diagnostics.
- Does not target iOS, iPadOS, or watchOS.
- Does not collect telemetry or phone home.

## Target Users

**Primary**: macOS users who regularly deal with frozen applications and want a faster, more visual alternative to the built-in force quit dialog.

**Secondary**: Developers who want a clean utility that demonstrates SwiftUI + AppKit integration on macOS.

## Core Features

### Process List (Implemented)
- `NSWorkspace.shared.runningApplications` filtered to `activationPolicy == .regular`, excluding self and hidden apps
- Sorted alphabetically by `localizedName`
- Each row shows: app icon (32x32, rounded corners), app name, bundle identifier
- Scrollable `LazyVStack` for performance with large lists

### Single-App Force Quit (Implemented)
- Red X button per row calling `NSRunningApplication.forceTerminate()`
- Alert feedback on success or failure
- List refreshes after action with 0.3s async debounce

### Bulk Force Quit (Implemented)
- "Force Quit All" button in header
- Iterates all listed apps, calls `forceTerminate()` on each
- Summary alert: N quit, N failed

### Refresh (Implemented)
- "Refresh" button with async dispatch on `DispatchQueue.main.asyncAfter(deadline: .now() + 0.3)`
- Button disabled while refresh is in progress
- Auto-refresh on app launch via `.onAppear`

### Dark Mode UI (Implemented)
- `LinearGradient` background from black to dark gray
- White text on dark backgrounds
- Blue refresh button, red force quit button
- Rounded card rows with white 10% fill and 20% stroke
- Fixed 450x600 window, hidden title bar

## Technical Requirements

- Swift 5.9+, macOS 12.0+
- No third-party dependencies
- Frameworks: Foundation, AppKit, SwiftUI
- Build: Swift Package Manager, target `ForceQUIT`, path `Sources/ForceQUIT`
- Universal binary: Intel x86_64 + Apple Silicon arm64

## Security Requirements

- Respect SIP: only interact with user-space applications
- Filter: `activationPolicy == .regular` excludes kernel tasks and most system daemons
- No network access, no file system writes beyond standard app support directory
- Code signed with Apple Developer ID for distribution builds
- Notarized before distribution

## Performance Requirements

- App launch to usable UI: under 2 seconds
- Process list refresh: under 1 second
- Memory at rest: under 50MB
- CPU during idle: under 2%

## Open Questions / Future Scope

- Search/filter field for large process lists (see `docs/TODO.md`)
- Process hierarchy visualization
- Batch select with checkboxes rather than "quit all"
- Memory and CPU columns per row

## Success Criteria

- Users can identify and force quit frozen apps faster than with the built-in dialog.
- The app never terminates a system-critical process.
- The app builds, runs, and passes lint checks on a clean macOS 12+ machine with only Xcode Command Line Tools installed.
