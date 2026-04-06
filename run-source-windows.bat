@echo off
REM Run ForceQUIT from Source on Windows (Development Mode)

cd /d "%~dp0"

REM Check for Swift
where swift >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Swift is not installed. Install Swift for Windows:
    echo   https://www.swift.org/download/
    exit /b 1
)

echo 🚀 Starting ForceQUIT from source...

REM Determine run method
if exist "Package.swift" (
    echo Running with Swift Package Manager...
    swift run
) else if exist "*.xcodeproj" (
    echo Building with swift build...
    swift build

    if %ERRORLEVEL% EQU 0 (
        echo Running built executable...
        .build\debug\ForceQUIT.exe
    ) else (
        echo Build failed
        exit /b 1
    )
) else (
    echo No Package.swift or .xcodeproj found
    exit /b 1
)

echo ✅ ForceQUIT development session ended
