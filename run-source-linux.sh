#!/bin/bash
# Run ForceQUIT from Source on Linux (Development Mode)

cd "$(dirname "$0")"

# Check platform
if [ "$(uname)" != "Linux" ]; then
    echo "This script is for Linux only"
    exit 1
fi

# Fix Electron sandbox permission issue on Linux (if applicable)
sudo sysctl -w kernel.unprivileged_userns_clone=1 2>/dev/null || true

# Check for Swift
if ! command -v swift >/dev/null 2>&1; then
    echo "Swift is not installed. Install Swift:"
    echo "  https://www.swift.org/download/"
    exit 1
fi

echo "🚀 Starting ForceQUIT from source..."

# Determine run method
if [ -f "Package.swift" ]; then
    echo "Running with Swift Package Manager..."
    swift run
elif ls *.xcodeproj >/dev/null 2>&1; then
    PROJECT_FILE=$(ls *.xcodeproj | head -1)
    APP_NAME=$(basename "$PROJECT_FILE" .xcodeproj)

    echo "Building with swift build..."
    if swift build; then
        echo "Running: .build/debug/$APP_NAME"
        .build/debug/"$APP_NAME"
    else
        echo "Build failed"
        exit 1
    fi
else
    echo "No Package.swift or .xcodeproj found"
    exit 1
fi

echo "✅ ForceQUIT development session ended"
