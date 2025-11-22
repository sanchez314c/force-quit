# ForceQUIT Documentation

Documentation index for the ForceQUIT macOS force quit utility.

## User Documentation

| Document | Description |
|----------|-------------|
| [Installation Guide](INSTALLATION.md) | Prerequisites, installation methods, permissions setup, verification |
| [Security Policy](../SECURITY.md) | Security architecture, vulnerability reporting, compliance |

## Developer Documentation

| Document | Description |
|----------|-------------|
| [Architecture](ARCHITECTURE.md) | System design, MVVM pattern, component relationships, data flow |
| [Development Guide](DEVELOPMENT.md) | Dev setup, build commands, testing, debugging, deployment |
| [API Reference](API.md) | Internal API documentation and usage examples |
| [Build & Compile](BUILD_COMPILE.md) | Detailed build system documentation |
| [Deployment](DEPLOYMENT.md) | Distribution, code signing, notarization, Homebrew formula |

## Community Documentation

| Document | Description |
|----------|-------------|
| [Contributing](../CONTRIBUTING.md) | How to contribute, code standards, PR process |
| [Code of Conduct](../CODE_OF_CONDUCT.md) | Community standards |
| [Changelog](../CHANGELOG.md) | Version history |

## Key Paths

```
force-quit/
├── sources/main.swift          # App entry point, ForceQUITApp, ContentView, AppRow
├── Package.swift               # Swift Package Manager config (target: ForceQUIT, macOS 12+)
├── Makefile                    # Build, test, lint, deploy targets
├── run-source-macos.sh         # Run from source (swift run)
├── scripts/                   # Build, deploy, test scripts
├── docs/                      # This documentation folder
└── dev/                       # Internal specs, PRDs, research
```

## Quick Commands

```bash
# Run from source
./run-source-macos.sh

# Build
swift build -c release

# Test
swift test

# Lint
make lint

# Full release build
make build-release-complete
```

## Navigation

- New users: Start with [Installation Guide](INSTALLATION.md)
- Contributors: Read [Contributing](../CONTRIBUTING.md) then [Development Guide](DEVELOPMENT.md)
- Architecture questions: See [Architecture](ARCHITECTURE.md)
- Security issues: See [Security Policy](../SECURITY.md). Do not open public issues.
