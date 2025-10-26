#!/bin/bash
#
# Manual release script
# Usage: ./scripts/release.sh VERSION BUILD [PLATFORM]
# Example: ./scripts/release.sh 1.0.0 3          (creates both iOS and macOS)
#          ./scripts/release.sh 1.0.0 3 ios      (creates iOS only)
#

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Parse arguments
VERSION="$1"
BUILD="$2"
PLATFORM="${3:-both}"  # Default to "both" if not specified

if [ -z "$VERSION" ] || [ -z "$BUILD" ]; then
    echo -e "${RED}❌ Error: Missing required arguments${NC}"
    echo ""
    echo "Usage: make release VERSION=x.x.x BUILD=n [PLATFORM=ios|macos|both]"
    echo ""
    echo "Examples:"
    echo "  make release VERSION=1.0.0 BUILD=3                    (creates both iOS and macOS)"
    echo "  make release VERSION=1.0.0 BUILD=3 PLATFORM=ios       (creates iOS only)"
    echo "  make release VERSION=1.0.0 BUILD=3 PLATFORM=macos     (creates macOS only)"
    echo ""
    exit 1
fi

# Validate platform
if [ "$PLATFORM" != "ios" ] && [ "$PLATFORM" != "macos" ] && [ "$PLATFORM" != "both" ]; then
    echo -e "${RED}❌ Error: PLATFORM must be 'ios', 'macos', or 'both'${NC}"
    exit 1
fi

# Add ~/.local/bin to PATH if it exists
if [ -d "$HOME/.local/bin" ]; then
    export PATH="$HOME/.local/bin:$PATH"
fi

# Check if git-chglog is installed
if [ ! -f "$HOME/.local/bin/git-chglog" ] && ! command -v git-chglog >/dev/null 2>&1; then
    echo -e "${YELLOW}⚠️  git-chglog not found${NC}"
    
    # Install to user's local bin directory (no sudo needed)
    echo "Downloading git-chglog binary..."
    CHGLOG_VERSION="0.15.4"
    ARCH="$(uname -m)"
    if [ "$ARCH" = "arm64" ]; then
        ARCH="arm64"
    else
        ARCH="amd64"
    fi
    
    # Create local bin directory if it doesn't exist
    mkdir -p "$HOME/.local/bin"
    
    # Download and extract
    TEMP_DIR=$(mktemp -d)
    cd "$TEMP_DIR"
    curl -sL "https://github.com/git-chglog/git-chglog/releases/download/v${CHGLOG_VERSION}/git-chglog_${CHGLOG_VERSION}_darwin_${ARCH}.tar.gz" | tar xz
    
    # Move to local bin
    mv git-chglog "$HOME/.local/bin/" || {
        echo -e "${RED}❌ Failed to install git-chglog${NC}"
        echo "Please install manually:"
        echo "  Option 1: go install github.com/git-chglog/git-chglog/cmd/git-chglog@latest"
        echo "  Option 2: Download from https://github.com/git-chglog/git-chglog/releases"
        exit 1
    }
    
    cd - >/dev/null
    rm -rf "$TEMP_DIR"
    
    echo -e "${GREEN}✅ git-chglog installed to ~/.local/bin${NC}"
fi

# Check if gh CLI is installed
if ! command -v gh >/dev/null 2>&1; then
    echo -e "${RED}❌ Error: GitHub CLI (gh) is not installed${NC}"
    echo "Install with: brew install gh"
    exit 1
fi

# Function to create a single release
create_release() {
    local platform=$1
    local tag_name=""
    local title=""
    
    if [ "$platform" = "ios" ]; then
        tag_name="v${VERSION}-build${BUILD}"
        title="v${VERSION} Build ${BUILD}"
    else
        tag_name="v${VERSION}-macos-build${BUILD}"
        title="v${VERSION} macOS Build ${BUILD}"
    fi
    
    echo -e "${BLUE}📦 Creating ${platform} release: ${tag_name}${NC}"
    echo ""
    
    # Check if tag already exists
    if git rev-parse "$tag_name" >/dev/null 2>&1; then
        echo -e "${RED}❌ Error: Tag ${tag_name} already exists${NC}"
        echo "Delete it first with: git tag -d ${tag_name}"
        return 1
    fi

    # Get the last tag for this platform
    local last_tag=""
    if [ "$platform" = "ios" ]; then
        last_tag=$(git tag -l "v*-build*" --sort=-v:refname | grep -v "macos" | head -n 1 || true)
    else
        last_tag=$(git tag -l "v*-macos-build*" --sort=-v:refname | head -n 1 || true)
    fi

    # Check if there are any commits since last tag
    local release_notes=""
    if [ -n "$last_tag" ]; then
        local commit_count=$(git rev-list "${last_tag}..HEAD" --count)
        echo -e "${BLUE}📊 Last ${platform} tag: ${last_tag}${NC}"
        echo -e "${BLUE}📊 Commits since last tag: ${commit_count}${NC}"
        echo ""
        
        if [ "$commit_count" -eq 0 ]; then
            echo -e "${YELLOW}⚠️  WARNING: No commits since last tag${NC}"
            echo -e "${YELLOW}   This is just a build number bump.${NC}"
            release_notes="Build ${BUILD} - No code changes since ${last_tag}"
        else
            # Generate release notes for commits since last tag
            # Filter out boring commits (version bumps, release script fixes)
            release_notes=$(git log "${last_tag}..HEAD" --pretty=format:"%s" --no-merges | \
                grep -v "^chore: bump version" | \
                grep -v "^chore: update CHANGELOG" | \
                grep -v "^fix: auto-release" | \
                sed 's/^/- /')
            
            # If release notes are empty, create a simple message
            if [ -z "$release_notes" ] || [ "$release_notes" = "" ]; then
                release_notes="Build ${BUILD} - Minor updates and fixes"
            else
                # Add header
                release_notes="## Changes in v${VERSION} Build ${BUILD}

$release_notes"
            fi
        fi
    else
        echo -e "${BLUE}📊 No previous ${platform} tags found (first ${platform} release)${NC}"
        echo ""
        
        # Generate release notes from recent commits (filtered)
        release_notes=$(git log --pretty=format:"%s" --no-merges -30 | \
            grep -v "^chore: bump version" | \
            grep -v "^chore: update CHANGELOG" | \
            grep -v "^fix: auto-release" | \
            sed 's/^/- /')
        
        if [ -z "$release_notes" ]; then
            release_notes="Initial ${platform} release - Build ${BUILD}"
        else
            release_notes="## v${VERSION} Build ${BUILD}

$release_notes"
        fi
    fi

    # Create and push git tag
    echo -e "${GREEN}🏷️  Creating git tag: ${tag_name}${NC}"
    git tag -a "$tag_name" -m "$title"
    echo -e "${GREEN}✅ Tag created${NC}"
    echo ""
    
    echo -e "${GREEN}📤 Pushing tag to remote...${NC}"
    git push origin "$tag_name" || {
        echo -e "${RED}❌ Failed to push tag${NC}"
        exit 1
    }
    echo -e "${GREEN}✅ Tag pushed${NC}"
    echo ""
    
    # Wait for GitHub to sync the tag
    echo -e "${YELLOW}⏳ Waiting for GitHub to sync tag...${NC}"
    max_wait=10
    for i in $(seq 1 $max_wait); do
        if gh api "repos/:owner/:repo/git/refs/tags/$tag_name" >/dev/null 2>&1; then
            echo -e "${GREEN}✅ Tag confirmed on GitHub${NC}"
            break
        fi
        if [ $i -eq $max_wait ]; then
            echo -e "${YELLOW}⚠️  Tag not yet visible on GitHub, proceeding anyway...${NC}"
        fi
        sleep 1
    done
    echo ""
    
    # Create GitHub release with changelog
    echo -e "${GREEN}🚀 Creating GitHub release...${NC}"
    
    # Save release notes to temp file to avoid shell escaping issues
    NOTES_FILE=$(mktemp)
    echo "$release_notes" > "$NOTES_FILE"
    
    if gh release create "$tag_name" \
        --title "$title" \
        --notes-file "$NOTES_FILE"; then
        
        rm -f "$NOTES_FILE"
        echo ""
        echo -e "${GREEN}✅ ${platform} release created successfully!${NC}"
        echo ""
        echo -e "${BLUE}📦 Release: ${tag_name}${NC}"
        echo -e "${BLUE}🔗 View on GitHub: https://github.com/$(git config --get remote.origin.url | sed 's/.*github.com[:/]\(.*\)\.git/\1/')/releases/tag/${tag_name}${NC}"
        echo ""
        return 0
    else
        rm -f "$NOTES_FILE"
        echo -e "${RED}❌ Failed to create GitHub release for ${tag_name}${NC}"
        echo "Tag was created and pushed. You can create the release manually."
        echo "Manual command: gh release create $tag_name --title \"$title\" --notes-file CHANGELOG.md"
        return 1
    fi
}

# Main execution
echo -e "${BLUE}🚀 Release Process${NC}"
echo -e "${BLUE}Version: ${VERSION} | Build: ${BUILD} | Platform: ${PLATFORM}${NC}"
echo ""

# Generate and commit CHANGELOG.md once (before creating any releases)
echo -e "${GREEN}📝 Generating changelog...${NC}"
git-chglog --next-tag "v${VERSION}-build${BUILD}" -o CHANGELOG.md
echo -e "${GREEN}✅ Changelog generated${NC}"
echo ""

# Stage CHANGELOG.md if it changed
if [ -f "CHANGELOG.md" ]; then
    git add CHANGELOG.md
    
    # Check if there are changes to commit
    if ! git diff --cached --quiet; then
        echo -e "${GREEN}📝 Committing CHANGELOG.md...${NC}"
        git commit -m "chore: update CHANGELOG for v${VERSION}-build${BUILD}"
        echo -e "${GREEN}✅ CHANGELOG.md committed${NC}"
        echo ""
    fi
fi

# Create releases based on platform parameter
if [ "$PLATFORM" = "both" ]; then
    echo -e "${BLUE}Creating releases for both iOS and macOS...${NC}"
    echo ""
    
    create_release "ios"
    ios_result=$?
    
    echo ""
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    
    create_release "macos"
    macos_result=$?
    
    echo ""
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    
    if [ $ios_result -eq 0 ] && [ $macos_result -eq 0 ]; then
        echo -e "${GREEN}🎉 Both iOS and macOS releases created successfully!${NC}"
        exit 0
    else
        echo -e "${YELLOW}⚠️  Some releases failed. Check output above.${NC}"
        exit 1
    fi
else
    create_release "$PLATFORM"
    exit $?
fi

