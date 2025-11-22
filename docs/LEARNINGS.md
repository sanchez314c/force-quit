# Learnings

Gotchas, discoveries, and things that didn't go as expected during ForceQUIT development.

## Swift Package Manager vs Xcode Project

**Issue**: Package.swift declares the source target at `Sources/ForceQUIT`, but the actual source tree uses `sources/` (lowercase). This caused build failures when running `swift build` directly until the directory was corrected or the path in Package.swift was adjusted.

**Lesson**: SPM paths are case-sensitive. Keep source directory names consistent with Package.swift target paths from day one.

## Duplicate Entry Points

**Issue**: Two `main.swift` files exist: `sources/main.swift` and `sources/ForceQUIT/main.swift`. The second has its `@main` annotation commented out because Swift will not compile if two `@main` entry points are present in the same target.

**Lesson**: Only one `@main` struct per executable target. If you need a simplified test entry point, either put it in a separate target or leave it as a non-`@main` struct.

## SIP Compliance Constraints

**Issue**: Early implementation attempted to interact with system-protected processes. macOS SIP (System Integrity Protection) blocked these operations silently -- `forceTerminate()` returned `false` without an error.

**Lesson**: Never assume `forceTerminate()` will succeed. Always check the return value and surface the failure to the user. Design filtering logic to exclude SIP-protected processes before they appear in the list. The current implementation filters by `activationPolicy == .regular`, which handles most cases, but kernel-level processes must be excluded explicitly.

## NSRunningApplication.forceTerminate() Return Value

**Discovery**: `forceTerminate()` returns a `Bool` but this is not a guarantee of success -- it indicates whether the signal was sent, not whether the process actually terminated. Processes can ignore SIGKILL in edge cases (kernel tasks, processes in uninterruptible sleep states).

**Lesson**: Refresh the app list after a force quit to confirm the process is gone. The current 0.3s async refresh covers this.

## SwiftUI and AppKit Integration

**Issue**: Using `.windowStyle(.hiddenTitleBar)` with `WindowGroup` required the `AppDelegate` to call `NSApp.activate(ignoringOtherApps: true)` to reliably bring the window to front on launch. Without this, the window would build but not focus.

**Lesson**: When mixing SwiftUI's App lifecycle with `NSApplicationDelegateAdaptor`, the delegate's `applicationDidFinishLaunching` is the right place to set activation policy and bring the window forward.

## Linear Gradient Performance

**Discovery**: Using `LinearGradient` as a full-window background with `.ignoresSafeArea()` caused minor redraws on resize if the gradient was defined inside `body`. Moving gradient definitions to a `let` constant outside `body` reduced unnecessary view re-evaluations.

**Lesson**: Expensive static view elements (gradients, large shapes) should not be computed inside `body` where they re-create on every render pass.

## Universal Binary Build Complexity

**Issue**: Building a true universal binary with Swift Package Manager requires two separate build passes (`--arch x86_64`, `--arch arm64`) followed by `lipo -create` to merge them. `swift build` alone does not produce a universal binary.

**Lesson**: Use the `scripts/compile-build-dist.sh` script for any distribution build. Do not ship the raw SPM debug output as a release binary.

## Code Signing Pitfalls

**Issue**: Ad-hoc signing (`codesign --sign -`) produces a binary that runs locally but fails notarization and will be rejected by Gatekeeper on other machines.

**Lesson**: For any build meant to run outside the dev machine, use a proper Developer ID certificate. The `scripts/code-sign-notarize.sh` script handles the full pipeline.

## .github/ Directory and macOS Quarantine

**Discovery**: GitHub Actions secrets (`SIGNING_CERTIFICATE_P12_DATA`, `APPLE_ID`, etc.) are required for the signing and notarization jobs in `ci-cd.yml`. Without them, those jobs silently skip rather than fail, which can cause releases with unsigned binaries to ship.

**Lesson**: CI jobs that depend on secrets should fail explicitly if secrets are absent, not silently skip. Check the `if:` conditions in ci-cd.yml carefully before a release.

## SwiftLint Configuration Edge Cases

**Issue**: The `avoid_force_unwrapping_optionals` custom rule in `.swiftlint.yml` matches the `!` character anywhere in a file, including in string literals and comments. This produced false positive warnings on documentation comments.

**Lesson**: Custom SwiftLint regex rules need careful scoping. Use negative lookahead to exclude comments and string contexts, or restrict the rule to specific patterns like `\w+!` to target actual force-unwrap syntax.

## App Filtering: Hidden Apps

**Discovery**: Some background helper processes (e.g., certain accessibility helpers, XPC services) have `activationPolicy == .regular` but still should not appear in a force-quit tool. The current filter of `!app.isHidden` catches most of these.

**Lesson**: The three-condition filter in `ContentView.refreshApps()` (`activationPolicy == .regular`, not self, `!isHidden`) is sufficient for the current use case, but a more robust implementation would also check `launchDate` and exclude processes without a bundle identifier.
