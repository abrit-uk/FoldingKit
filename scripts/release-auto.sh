#!/bin/bash
#
# Automated release script
# Reads version from Xcode, auto-increments build, updates everything, then releases
#
# Usage: ./scripts/release-auto.sh [PLATFORM]
# Example: ./scripts/release-auto.sh          (creates both iOS and macOS)
#          ./scripts/release-auto.sh ios      (creates iOS only)
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

PLATFORM="${1:-both}"

# Validate platform
if [ "$PLATFORM" != "ios" ] && [ "$PLATFORM" != "macos" ] && [ "$PLATFORM" != "both" ]; then
    echo -e "${RED}❌ Error: PLATFORM must be 'ios', 'macos', or 'both'${NC}"
    echo ""
    echo "Usage: make release [PLATFORM=ios|macos|both]"
    echo ""
    echo "Examples:"
    echo "  make release                    (creates both iOS and macOS)"
    echo "  make release PLATFORM=ios       (creates iOS only)"
    echo "  make release PLATFORM=macos     (creates macOS only)"
    echo ""
    exit 1
fi

echo -e "${BLUE}🚀 Automated Release${NC}"
echo ""

# Step 1: Update version numbers
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}Step 1: Reading and updating version numbers${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

VERSION_DIR=$(mktemp -d "${TMPDIR:-/tmp}/foldingkit-version.XXXXXX")
trap 'rm -rf "$VERSION_DIR"' EXIT

./scripts/update-version.sh "$VERSION_DIR"

# Read the version and build numbers that were processed
VERSION=$(cat "$VERSION_DIR/version")
BUILD=$(cat "$VERSION_DIR/build")

if [ -z "$VERSION" ] || [ -z "$BUILD" ]; then
    echo -e "${RED}❌ Error: update-version.sh did not report a version and build${NC}"
    exit 1
fi

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}Step 2: Committing version changes${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# Stage all version-related changes
git add FoldingKit.xcodeproj/project.pbxproj \
        Sources/FoldingKitCore/Views/MacOSNavigationView.swift \
        Sources/FoldingKitCore/Views/SettingsContentShared.swift \
        MacOSUITests/MacOSSettingsUITests.swift 2>/dev/null || true

# Check if there are changes to commit
if ! git diff --cached --quiet 2>/dev/null; then
    echo -e "${GREEN}📝 Committing version bump: ${VERSION} build ${BUILD}${NC}"
    git commit -m "chore: bump version to ${VERSION} build ${BUILD}"
    echo -e "${GREEN}✅ Version changes committed${NC}"
    echo ""
else
    echo -e "${YELLOW}⚠️  No version changes to commit${NC}"
    echo ""
fi

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}Step 3: Creating releases${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# Step 2: Run the release script
./scripts/release.sh "$VERSION" "$BUILD" "$PLATFORM"

echo ""
echo -e "${GREEN}🎉 Automated release complete!${NC}"
echo ""

