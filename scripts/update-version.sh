#!/bin/bash
#
# Update version numbers across the project
# Reads from Xcode project.pbxproj and updates all references
#
# Usage: ./scripts/update-version.sh [OUTPUT_DIR]
# When OUTPUT_DIR is given, the version and new build number are written to
# OUTPUT_DIR/version and OUTPUT_DIR/build. OUTPUT_DIR must be a private
# directory owned by the current user (e.g. from `mktemp -d`).
#

set -e

OUTPUT_DIR="${1:-}"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

PROJECT_FILE="FoldingKit.xcodeproj/project.pbxproj"

if [ ! -f "$PROJECT_FILE" ]; then
    echo -e "${RED}❌ Error: Could not find $PROJECT_FILE${NC}"
    exit 1
fi

if [ -n "$OUTPUT_DIR" ]; then
    if [ -L "$OUTPUT_DIR" ] || [ ! -d "$OUTPUT_DIR" ] || [ ! -O "$OUTPUT_DIR" ]; then
        echo -e "${RED}❌ Error: $OUTPUT_DIR must be a directory owned by the current user${NC}"
        exit 1
    fi
    if [ -n "$(find "$OUTPUT_DIR" -maxdepth 0 \( -perm -020 -o -perm -002 \))" ]; then
        echo -e "${RED}❌ Error: $OUTPUT_DIR must not be writable by other users${NC}"
        exit 1
    fi
fi

# Read current version and build from Xcode project
CURRENT_VERSION=$(grep -m 1 "MARKETING_VERSION = " "$PROJECT_FILE" | sed 's/.*MARKETING_VERSION = \(.*\);/\1/' | tr -d ' ')
CURRENT_BUILD=$(grep -m 1 "CURRENT_PROJECT_VERSION = " "$PROJECT_FILE" | sed 's/.*CURRENT_PROJECT_VERSION = \(.*\);/\1/' | tr -d ' ')

if [ -z "$CURRENT_VERSION" ] || [ -z "$CURRENT_BUILD" ]; then
    echo -e "${RED}❌ Error: Could not read version/build from Xcode project${NC}"
    exit 1
fi

# Check if there are inconsistent MARKETING_VERSION values
ALL_VERSIONS=$(grep "MARKETING_VERSION = " "$PROJECT_FILE" | sed 's/.*MARKETING_VERSION = \(.*\);/\1/' | tr -d ' ' | sort -u)
VERSION_COUNT=$(echo "$ALL_VERSIONS" | wc -l | tr -d ' ')

if [ "$VERSION_COUNT" -gt 1 ]; then
    echo -e "${YELLOW}⚠️  WARNING: Inconsistent MARKETING_VERSION values found:${NC}"
    echo "$ALL_VERSIONS" | sed 's/^/  - /'
    echo ""
    echo -e "${YELLOW}   Using: ${CURRENT_VERSION} (will sync all to this value)${NC}"
    echo ""
fi

echo -e "${BLUE}📊 Current version in Xcode: ${CURRENT_VERSION}${NC}"
echo -e "${BLUE}📊 Current build in Xcode: ${CURRENT_BUILD}${NC}"
echo ""

# Auto-increment build number
NEW_BUILD=$((CURRENT_BUILD + 1))

echo -e "${GREEN}🔢 Auto-incrementing build: ${CURRENT_BUILD} → ${NEW_BUILD}${NC}"
echo ""

# Update Xcode project.pbxproj (all occurrences)
echo -e "${GREEN}📝 Updating Xcode project.pbxproj...${NC}"

# Update MARKETING_VERSION (sync all to current version if inconsistent)
if [ "$VERSION_COUNT" -gt 1 ]; then
    echo -e "${GREEN}  Syncing all MARKETING_VERSION to ${CURRENT_VERSION}...${NC}"
    sed -i.backup "s/MARKETING_VERSION = [^;]*;/MARKETING_VERSION = ${CURRENT_VERSION};/g" "$PROJECT_FILE"
fi

# Update CURRENT_PROJECT_VERSION (build number)
sed -i.backup "s/CURRENT_PROJECT_VERSION = ${CURRENT_BUILD};/CURRENT_PROJECT_VERSION = ${NEW_BUILD};/g" "$PROJECT_FILE"
rm -f "${PROJECT_FILE}.backup"

echo -e "${GREEN}✅ Updated project.pbxproj: build ${CURRENT_BUILD} → ${NEW_BUILD}${NC}"
if [ "$VERSION_COUNT" -gt 1 ]; then
    echo -e "${GREEN}✅ Synced all MARKETING_VERSION to ${CURRENT_VERSION}${NC}"
fi
echo ""

# Note: Swift files now use AppVersion.version which reads from Bundle automatically
# No need to update hardcoded version strings anymore!
echo -e "${GREEN}📝 Version ${CURRENT_VERSION} will be read from Bundle at runtime via AppVersion.swift${NC}"
echo ""

echo -e "${GREEN}✅ Version update complete!${NC}"
echo ""
echo -e "${BLUE}📦 Version: ${CURRENT_VERSION}${NC}"
echo -e "${BLUE}🔢 Build: ${NEW_BUILD} (was ${CURRENT_BUILD})${NC}"
echo ""

# Hand off to the release script; noclobber refuses pre-existing files and links
if [ -n "$OUTPUT_DIR" ]; then
    set -o noclobber
    printf '%s\n' "$CURRENT_VERSION" > "$OUTPUT_DIR/version"
    printf '%s\n' "$NEW_BUILD" > "$OUTPUT_DIR/build"
    set +o noclobber
fi

