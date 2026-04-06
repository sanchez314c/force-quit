# Security Policy

## Reporting a Vulnerability

Do not open a public GitHub issue for security vulnerabilities.

Send a report to the maintainer directly via GitHub private messaging or email at the contact listed on the [GitHub profile](https://github.com/sanchez314c).

Include:
- A description of the vulnerability
- Steps to reproduce it
- The impact you believe it has
- Your recommended fix if you have one

**Response time**: Acknowledgment within 48 hours. Assessment and patch timeline communicated within 5 business days.

## Security Model

ForceQUIT is a local macOS utility. It has no network access, no server component, and no user accounts. The attack surface is limited to what the app does locally on the machine.

### What the App Does

- Reads `NSWorkspace.shared.runningApplications` to enumerate user-facing processes
- Calls `NSRunningApplication.forceTerminate()` on user-selected processes
- Writes nothing to disk (no config files, no logs by default)
- Makes no network requests

### SIP Compliance

ForceQUIT filters the process list to `activationPolicy == .regular`, which excludes kernel tasks, system daemons, and SIP-protected processes. The app cannot and does not attempt to terminate processes that macOS protects.

### Code Signing

Distribution builds are signed with Apple Developer ID and notarized. To verify a build:

```bash
# Check signature
codesign -dv --verbose=4 /Applications/ForceQUIT.app

# Verify notarization
spctl -a -vv /Applications/ForceQUIT.app
```

### Permissions

ForceQUIT requests no special entitlements. It does not require Accessibility permissions, Full Disk Access, or any other privacy-sensitive permission to perform its core function (process enumeration and termination of user-owned apps via AppKit APIs).

### Build Security Checks

The CI pipeline (`ci-cd.yml`) runs a security scan that checks for:
- Hardcoded secrets or tokens in source files
- Debug logging left in production code
- TODO/FIXME/HACK markers in `Sources/`

The Makefile `security-check` target additionally scans for patterns matching `(password|secret|key|token)\s*=\s*"[^"]+"` in Swift source files.

SwiftLint custom rules (`.swiftlint.yml`) enforce:
- `no_hardcoded_secrets`: error on hardcoded credential patterns
- `no_insecure_functions`: warning on `malloc`, `strcpy`, etc.

## Supported Versions

| Version | Supported |
|---------|-----------|
| 2.0.0 | Yes |
| 1.0.0 | No |

Only the current major version receives security fixes.

## Scope

In-scope for security reports:
- Privilege escalation through the force quit mechanism
- Bypassing the SIP-protected process filter
- Any network communication that should not exist
- Code signing bypass or tampering with distributed binaries

Out of scope:
- Issues that require physical access to the machine
- Crashes that do not lead to privilege escalation
- UI/UX issues
