# Contributing to ForceQUIT

Thanks for taking the time to contribute. This guide covers everything you need to get started.

## Before You Start

- Check [Issues](https://github.com/sanchez314c/force-quit/issues) to see if your bug or feature is already tracked.
- For significant changes, open an issue first to discuss the approach.
- Read `docs/ARCHITECTURE.md` to understand the current design.

## Development Setup

**Requirements**:
- macOS 12.0+ (Monterey or later)
- Xcode 14.0+ or Swift 5.9+ command line tools
- Git

**Setup**:

```bash
git clone https://github.com/sanchez314c/force-quit.git
cd force-quit
./setup.sh
```

The setup script makes scripts executable and resolves SPM dependencies. You can also run `swift package resolve` manually.

**Verify it works**:

```bash
./run-source-macos.sh
```

## Workflow

### Creating a Branch

```bash
git checkout -b feature/your-feature-name
# or
git checkout -b fix/issue-description
```

### Making Changes

All app code lives in `sources/main.swift`. See `CLAUDE.md` for the full layout.

Key conventions:
- Follow [Swift API Design Guidelines](https://www.swift.org/documentation/api-design-guidelines/)
- Run `make lint` before committing -- SwiftLint is the source of truth for style
- Write tests for any new logic in `Tests/ForceQUITTests/`
- No external Swift package dependencies without prior discussion

### Testing

```bash
# Unit tests
swift test

# Full test suite via Makefile
make test-all

# Lint
make lint

# Security check
make security-check

# All quality checks combined
make quality-check
```

### Building

```bash
# Debug build
swift build

# Release build
swift build -c release

# Universal binary
./scripts/compile-build-dist.sh --arch universal --config release
```

### Commit Format

Use [Conventional Commits](https://www.conventionalcommits.org/):

```
feat: add search filter to process list
fix: handle forceTerminate() returning false gracefully
docs: update INSTALLATION.md with correct GitHub URL
test: add unit tests for process filtering logic
chore: update .swiftlint.yml identifier length rules
```

### Pull Request Process

1. Update your branch from `main` before submitting.
2. Ensure all CI checks pass.
3. Fill in the PR template completely.
4. Link the related issue in the PR description.
5. Screenshot or screen recording for any UI changes.

### Code Review Standards

- At minimum one approval required before merge.
- Critical or security-related changes need a second review.
- Address all requested changes before merging.

## Security Requirements

- Never bypass macOS security mechanisms.
- All privileged operations must check SIP compliance.
- Do not add network access. ForceQUIT is intentionally offline.
- See `SECURITY.md` for the full security policy.

## Performance Standards

- Startup time under 2 seconds
- Process list refresh under 1 second
- Memory under 50MB at rest
- UI must stay responsive (no blocking operations on the main thread)

## Getting Help

- Open an issue on GitHub for bugs or feature questions.
- See `docs/` for technical documentation.
- See `SECURITY.md` for security-related issues (do not open public issues for security vulnerabilities).
