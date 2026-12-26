#!/bin/bash

###############################################################################
# Zener Cards ESP Test - Quick Build Script (macOS/Linux)
# Builds the production version of Zener Cards ESP Test
###############################################################################

echo "=========================================="
echo "  Zener Cards ESP Test - Production Build"
echo "=========================================="
echo ""

# Detect platform and CPU architecture
ARCH="$(uname -m)"
if [[ "$ARCH" == "arm64" ]] || [[ "$ARCH" == "aarch64" ]]; then
    ARCH_LABEL="arm64"
else
    ARCH_LABEL="x86_64"
fi

if [[ "$OSTYPE" == "darwin"* ]]; then
    PLATFORM="macOS"
    if [[ "$ARCH_LABEL" == "arm64" ]]; then
        BUILD_CMD="build:macos:arm64"
    else
        BUILD_CMD="build:macos"
    fi
else
    if [[ -f /etc/fedora-release ]] || [[ -f /etc/redhat-release ]]; then
        PLATFORM="Fedora/RHEL"
    elif [[ -f /etc/debian_version ]]; then
        PLATFORM="Debian/Ubuntu"
    else
        PLATFORM="Linux"
    fi
    if [[ "$ARCH_LABEL" == "arm64" ]]; then
        BUILD_CMD="build:linux:arm64"
    else
        BUILD_CMD="build:linux"
    fi
fi

echo "Detected Platform: $PLATFORM ($ARCH_LABEL)"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Error: Node.js is not installed"
    echo "   Please install Node.js from: https://nodejs.org/"
    exit 1
fi

# Check if npm dependencies are installed
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install
    echo ""
fi

# Check if Rust is installed
if ! command -v cargo &> /dev/null; then
    echo "❌ Error: Rust is not installed"
    echo "   Please install Rust from: https://rustup.rs/"
    exit 1
fi

echo "✓ All prerequisites found"
echo ""

# Target directory for each build command
BASE="src-tauri/target/release"
if [[ "$BUILD_CMD" == "build:linux:arm64" ]]; then
    BASE="src-tauri/target/aarch64-unknown-linux-gnu/release"
elif [[ "$BUILD_CMD" == "build:macos:x64" ]]; then
    BASE="src-tauri/target/x86_64-apple-darwin/release"
elif [[ "$BUILD_CMD" == "build:macos:arm64" ]]; then
    BASE="src-tauri/target/aarch64-apple-darwin/release"
fi

# Show build information
echo "Building Zener Cards ESP Test for $PLATFORM ($ARCH_LABEL)..."
echo "  Build command: npm run $BUILD_CMD"
echo ""
echo "This may take several minutes..."
echo ""

# Run the build
npm run "$BUILD_CMD"

BUILD_EXIT_CODE=$?

if [ $BUILD_EXIT_CODE -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "  ✓ Build Successful!"
    echo "=========================================="
    echo ""
    echo "Output location: $BASE/"
    echo ""
    if [[ "$PLATFORM" == "macOS" ]]; then
        echo "Built files:"
        echo "  - DMG: $BASE/bundle/dmg/  -> copy to ../zener.dmg (x86-64) or ../zener-arm64.dmg (arm64)"
        echo "  - APP: $BASE/bundle/macos/"
    else
        echo "Built files:"
        echo "  - Binary: $BASE/zener"
        echo "  - DEB: $BASE/bundle/deb/  -> copy into the parent folder (zener.deb / zener-arm64.deb)"
        echo "  - RPM: $BASE/bundle/rpm/  -> copy into the parent folder (zener.rpm / zener-arm64.rpm)"
    fi
    echo ""
else
    echo ""
    echo "=========================================="
    echo "  ❌ Build Failed"
    echo "=========================================="
    echo ""
    echo "Please check the error messages above."
    echo ""
    exit $BUILD_EXIT_CODE
fi
