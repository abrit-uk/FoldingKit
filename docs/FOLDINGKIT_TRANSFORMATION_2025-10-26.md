# FoldingKit Transformation Plan

**Project Goal:** Transform Cumbersome iOS/macOS app into FoldingKit, a starter
kit for Vibecoders  
**Date Started:** 2025-10-26  
**Status:** Phase 1 Complete - Awaiting approval for Phase 2

## Overview

FoldingKit will be an iOS and macOS Starter Kit demonstrating best practices for
building native Apple platform apps with:

- Swift 6 strict concurrency
- SwiftUI with modern iOS 18/macOS 15 APIs
- iCloud sync across devices
- Professional testing practices
- Clean architecture with Swift Package Manager
- Comprehensive development tooling

This transformation requires carefully removing Cumbersome-specific code while
preserving the architecture and patterns that make it valuable as a starter kit.

## Core Goal: Maximum Generic Naming

**Principle:** Use generic names everywhere possible. Only use "FoldingKit"
where absolutely required.

**Why:** This is a starter kit. Users should rename as little as possible when
adapting it.

**Must be "FoldingKit" (for App Store publishing):**

- App target directory: `FoldingKit/`
- App struct: `FoldingKitApp`
- Xcode project: `FoldingKit.xcodeproj`
- Bundle IDs: `com.foldingsky.foldingkit`
- Product name in Xcode

**Should be Generic (users don't rename):**

- Package name: `Core` (not FoldingKitCore)
- Test directories: `CoreTests`, `UITests`, `MacOSUITests`
- Function names, class names (unless app-specific)
- Storage identifiers where possible
- Internal references

**Analysis: Should `FoldingKitCore` → `Core`?**

Arguments FOR generic "Core":

- Users never have to rename the package
- More generic = better starter kit
- Simpler imports: `import Core`

Arguments AGAINST:

- "Core" is too generic - high conflict risk with other packages
- Standard iOS practice: namespace with app name
- Swift packages should have unique, descriptive names
- `import Core` is unclear vs `import FoldingKitCore`

**Decision:** Keep `FoldingKitCore` - follows iOS conventions and prevents
conflicts. User rename burden (one find/replace for imports) is acceptable.

---

## Current Progress

**Last Updated:** 2025-10-26  
**Current Phase:** Phase 1 (Documentation & Planning) - Core Complete

### ✅ Completed Phases

**Phase 0: Security & Privacy Audit - COMPLETE**

- 📄 Security audit report created
- ✅ **No security issues** - Zero hardcoded API keys, tokens, or secrets
- ✅ **Safe for public release** from security perspective
- 🟡 **Personal/company info identified** for replacement:
  - Development Team ID: `4FQ4HSL278`
  - Email: `caldron.mounts-4s@icloud.com`
  - URLs: `folding-sky.com` references
  - Bundle IDs: `com.foldingsky.cumbersome*`
  - iCloud containers: `iCloud.com.foldingsky.cumbersome*`

**Phase 1: Documentation & Planning - CORE COMPLETE**

Deliverables:

- ✅ `README.md` - Completely rewritten as comprehensive FoldingKit starter kit
  guide
- ✅ `docs/SECURITY_REPORT_2025-10-26.md` - Complete security audit
- ✅ `docs/FOLDINGKIT_TRANSFORMATION_2025-10-26.md` - This transformation plan
- ✅ `.gitignore` - Enhanced with security recommendations
- ✅ `.cursor/rules/avoid-overconfidence.mdc` - Enhanced with tool/model
  knowledge warnings
- ✅ Deleted 7 old Cumbersome-specific docs
- ✅ Deleted incorrect `.cursorrules` file (proper `.cursor/rules/*.mdc`
  structure)
- ✅ Consolidated `model-names.mdc` into `avoid-overconfidence.mdc`
- ✅ Moved transformation docs to root `docs/` directory
- ✅ Configured git hooks (`make hooks-install` run)

### 📋 Ready for Review/Commit

**High Priority:**

- ✅ `README.md` - All guides integrated
- ✅ `docs/FOLDINGKIT_TRANSFORMATION_2025-10-26.md` - This file
- ✅ `docs/SECURITY_REPORT_2025-10-26.md` - Security findings
- ✅ `.gitignore` - Enhanced

**Medium Priority (needs review):**

- ⚠️ `Makefile`, `Mintfile`, `.swiftformat`, `.swiftlint.yml`, `scripts/`

**Low Priority (will change in Phase 2):**

- ⏳ `LICENSE`, `CHANGELOG.md`, `Package.swift`, `Cumbersome.xctestplan`

### 🔮 Next Steps

**Awaiting User Decisions:**

1. **Feature Audit Questions** (affects Phase 3):

   - Keep Face/Off Mode as advanced example or remove?
   - Keep all AI providers (OpenAI, Anthropic, Google, Cohere) or simplify to
     1-2?
   - Keep Helper Tips feature?
   - Keep Auto-Title Generation?
   - Keep chat as main example or make more generic?

2. **App Store Release:**

   - Planning to release FoldingKit as sample app?
   - Need FoldingKit visual identity or stay generic?

3. **Proceed to Phase 2?**
   - Ready to begin rename/rebrand (CumbersomeCore → FoldingKitCore)?

### 📊 Timeline Remaining

- Phase 2 (Rename & Rebrand): 2-3 hours
- Phase 3 (Feature Audit): 1-2 hours (depends on decisions)
- Phase 4 (Code Cleanup): 3-4 hours
- Phase 5 (Starter Kit Polish): 3-4 hours
- Phase 6 (Testing & QA): 2-3 hours
- Phase 7 (App Store - Optional): 4-6 hours

**Total: ~14-21 hours** (excluding optional Phase 7)

### 📁 Current Repository Structure

```
/Users/peterbray/repos/foldingkit/
├── README.md ✅ (Updated for FoldingKit)
├── .gitignore ✅ (Enhanced)
├── .cursor/rules/ ✅
│   ├── avoid-overconfidence.mdc (enhanced with tool/model warnings)
│   ├── best-practices.mdc (Swift 6, SwiftUI, DRY, feature docs)
│   └── test-principles.mdc (unit & UI testing, performance)
├── LICENSE ⏳
├── CHANGELOG.md ⏳
├── Makefile ⚠️
├── Mintfile ⚠️
├── Package.swift ⏳
│
├── docs/ ✅
│   ├── FOLDINGKIT_TRANSFORMATION_2025-10-26.md ✅
│   └── SECURITY_REPORT_2025-10-26.md ✅
│
└── cumbersome/ ⏳ (Will rename in Phase 2)
    ├── Cumbersome/
    ├── Cumbersome.xcodeproj/
    ├── Sources/CumbersomeCore/
    ├── Tests/CumbersomeCoreTests/
    ├── CumbersomeUITests/
    └── CumbersomeMacOSUITests/
```

### ✅ No Git Operations Performed

As requested, **NO git commits or pushes** have been made. All changes are file
creations/modifications. User maintains complete control over git operations.

---

## ⚠️ CRITICAL RULES

### Git Safety

**NEVER PERFORM GIT COMMITS OR PUSHES**

The user will manually handle all git operations. This is critical because:

- Potential private data in commit history
- Need manual review before pushing to public repo
- User wants explicit control over what goes public

**What you CAN do:**

- Read git status
- Suggest what should be committed
- Create/modify/delete files
- Run non-git commands

**What you CANNOT do:**

- `git add`
- `git commit`
- `git push`
- `git tag`
- Any git write operations

---

## PHASE 0: Security & Privacy Audit

**Status:** ✅ COMPLETE  
**Priority:** CRITICAL - Must complete before anything else  
**Report:** See `SECURITY_REPORT_2025-10-26.md`

### Tasks

1. **Scan for API Keys and Secrets**

   - [x] Search for hardcoded API keys (OpenAI, Anthropic, Google, etc.)
   - [x] Check for authentication tokens
   - [x] Review test files for real keys (should only have mock data)
   - [x] Check for Apple Developer certificates or provisioning profiles
   - [x] Scan commit history for accidentally committed secrets (inform user if
         found)

2. **Review Private Information**

   - [x] Check for personal email addresses - FOUND:
         caldron.mounts-4s@icloud.com
   - [x] Look for internal URLs or endpoints - FOUND: folding-sky.com URLs
   - [x] Review comments for private information
   - [x] Check bundle identifiers and team IDs - FOUND: Team ID 4FQ4HSL278
   - [x] Review Info.plist for private data

3. **Sanitize Configuration Files**
   - [x] Review .gitignore for completeness
   - [x] Check for sensitive data in config files
   - [x] Verify no production credentials in test files
   - [x] Audit entitlements files

**Deliverable:** ✅ Security audit report with findings - See
`SECURITY_REPORT_2025-10-26.md`

**Key Findings:**

- ✅ No security issues - No hardcoded API keys or secrets
- 🟡 Personal/company info to replace: email address, URLs, Team ID, bundle IDs

---

## PHASE 1: Documentation & Planning

**Status:** In Progress  
**Priority:** High  
**Dependencies:** Phase 0

### Tasks

1. **Create Planning Documents**

   - [x] This transformation plan document
   - [x] Security audit report
   - [ ] Review and update as phases progress
   - [ ] Document decisions and rationale

2. **Update README.md**

   - [x] Remove Cumbersome-specific branding
   - [x] Rewrite as FoldingKit starter kit documentation
   - [x] Document the architecture and patterns
   - [x] Add "How to Use This Starter Kit" section
   - [x] Include setup instructions for new projects
   - [x] Document what patterns to keep vs customize
   - [x] Add section on adapting for your own app

3. **Documentation Integration**

   - [x] Architecture patterns integrated into README
   - [x] iCloud sync guide integrated into README
   - [x] Customization guide integrated into README
   - [x] All guides consolidated into single README for simplicity

4. **Files Safe to Commit Early** (after user review)
   - [x] README.md (updated for FoldingKit with all guides integrated)
   - [x] .gitignore (enhanced per security audit recommendations)
   - [x] docs/FOLDINGKIT_TRANSFORMATION_2025-10-26.md (this file with progress
         tracking)
   - [x] docs/SECURITY_REPORT_2025-10-26.md
   - [ ] LICENSE (review)
   - [ ] CHANGELOG.md (empty or initial version)
   - [ ] Makefile (review)
   - [ ] Mintfile (review)
   - [ ] Package.swift (once renamed)
   - [ ] .swiftformat (review)
   - [ ] .swiftlint.yml (review)
   - [ ] scripts/ directory (review)
   - [ ] .cursor/rules/\*.mdc (cursor rules already properly configured)

**Deliverable:** ✅ Core documentation complete and ready for review

**Status:** Phase 1 core tasks complete, ready for user review before proceeding
to Phase 2

---

## PHASE 2: Rename & Rebrand

**Status:** Not Started  
**Priority:** High  
**Dependencies:** Phase 0, Phase 1

### Tasks

1. **Rename Core Identifiers**

   - [ ] Rename `CumbersomeCore` package to `FoldingKitCore`
   - [ ] Update bundle identifiers (com.cumbersome._ → com.foldingkit._)
   - [ ] Rename Xcode project (Cumbersome.xcodeproj → FoldingKit.xcodeproj)
   - [ ] Rename app target (Cumbersome → FoldingKit)
   - [ ] Update scheme names
   - [ ] Update test plan names

2. **Update File Names**

   - [ ] CumbersomeApp.swift → FoldingKitApp.swift
   - [ ] CumbersomeCore/ directory → FoldingKitCore/
   - [ ] CumbersomeUITests/ → FoldingKitUITests/
   - [ ] CumbersomeMacOSUITests/ → FoldingKitMacOSUITests/
   - [ ] CumbersomeCoreTests/ → FoldingKitCoreTests/

3. **Update Code References**

   - [ ] Search and replace "Cumbersome" with "FoldingKit" in code
   - [ ] Update imports (`import CumbersomeCore` → `import FoldingKitCore`)
   - [ ] Update accessibility identifiers in UI tests
   - [ ] Update UserDefaults keys
   - [ ] Update iCloud container identifiers (if needed)

4. **Update String Content**

   - [ ] Remove/replace marketing copy and taglines
   - [ ] Update user-facing strings to be generic or customizable
   - [ ] Update error messages
   - [ ] Update help text and tooltips
   - [ ] Make strings template-friendly for customization

5. **Asset Preparation** (keep but mark for replacement)
   - [ ] Add TODO comments to app icon files
   - [ ] Add placeholder icon or generic one
   - [ ] Keep icon-source.icon/ as example of icon structure
   - [ ] Document where to replace assets

**Deliverable:** Fully renamed codebase with FoldingKit branding

---

## PHASE 3: Feature Audit & Simplification

**Status:** Not Started  
**Priority:** Medium  
**Dependencies:** Phase 2

### Determine What to Keep

**Core Features to KEEP (these demonstrate patterns):**

- ✅ Multi-provider AI integration (shows API patterns)
- ✅ iCloud sync (conversations, settings, keychain)
- ✅ SwiftUI views with iOS/macOS platform differences
- ✅ Chat interface with streaming
- ✅ Message editing with history
- ✅ Settings management with storage patterns
- ✅ Swift 6 concurrency patterns
- ✅ Testing infrastructure (unit + UI tests)
- ✅ Modern SwiftUI APIs (ScrollPosition, Observable, etc.)
- ✅ Keyboard shortcuts (macOS)
- ✅ Drawer navigation (iOS) vs Sidebar (macOS)

**Features to CONSIDER REMOVING (too specific):**

- ❓ Face/Off Mode (complex, Cumbersome-specific feature)
- ❓ Auto-title generation (nice feature but optional)
- ❓ Web search integration (if present)
- ❓ Multiple AI providers (keep 1-2 as examples?)
- ❓ Helper tips system (app-specific)

**Features to MAKE GENERIC:**

- 🔄 Chat interface → Generic messaging interface
- 🔄 AI provider selection → Generic API service pattern
- 🔄 Model selection → Generic configuration pattern
- 🔄 System message → Generic preferences pattern

### Tasks

1. **Feature Decision Matrix**

   - [ ] Create list of all features
   - [ ] Mark each as KEEP, REMOVE, or SIMPLIFY
   - [ ] Document reasoning for each decision
   - [ ] Get user approval on major removals

2. **Simplification Plan**
   - [ ] Identify features to simplify
   - [ ] Document what to keep from each
   - [ ] Plan how to make them more generic

**Deliverable:** Approved feature list with keep/remove/simplify decisions

---

## PHASE 4: Code Cleanup & Simplification

**Status:** Not Started  
**Priority:** Medium  
**Dependencies:** Phase 3

### Tasks

1. **Remove Cumbersome-Specific Features**

   - [ ] Remove features marked for deletion in Phase 3
   - [ ] Update tests to match removed features
   - [ ] Remove related UI components
   - [ ] Clean up unused models and services

2. **Simplify Retained Features**

   - [ ] Make code more generic and template-like
   - [ ] Add TODO comments where customization is expected
   - [ ] Remove hardcoded Cumbersome-specific logic
   - [ ] Add extension points for customization

3. **Clean Up Old Documentation**

   - [x] Remove `cumbersome/docs/*.md` (Cumbersome-specific docs deleted)
   - [x] Move transformation docs to root `docs/` directory
   - [x] Consolidate all guides into README.md

4. **Code Comments & Documentation**
   - [ ] Add comments explaining architectural patterns
   - [ ] Document why certain approaches were chosen
   - [ ] Add "customize this" comments where appropriate
   - [ ] Remove Cumbersome-specific comments

**Deliverable:** Clean, well-documented codebase ready for use as template

---

## PHASE 5: Make It a Starter Kit

**Status:** Not Started  
**Priority:** High  
**Dependencies:** Phase 4

### Tasks

1. **Create "Getting Started" Documentation**

   - [ ] How to clone and customize
   - [ ] What to rename (bundle IDs, etc.)
   - [ ] Where to replace assets
   - [ ] How to modify for your use case

2. **Template Configuration**

   - [ ] Add template configuration file
   - [ ] Document all customization points
   - [ ] Create checklist for new projects
   - [ ] Add script to help with rename (optional)

3. **Example Implementations**

   - [ ] Keep 1-2 AI providers as working examples
   - [ ] Document how to add more providers
   - [ ] Show patterns for API integration
   - [ ] Demonstrate testing strategies

4. **Best Practices Documentation**

   - [ ] Swift 6 concurrency guide
   - [ ] iCloud sync implementation guide
   - [ ] Testing strategy guide
   - [ ] SwiftUI patterns guide
   - [ ] Cross-platform (iOS/macOS) guide

5. **Sample Customizations**
   - [ ] Show how to replace chat with different content
   - [ ] Demonstrate adding new features
   - [ ] Example of adding new providers/services
   - [ ] Show how to modify storage patterns

**Deliverable:** Production-ready starter kit with comprehensive documentation

---

## PHASE 6: Testing & Quality Assurance

**Status:** Not Started  
**Priority:** High  
**Dependencies:** Phase 5

### Tasks

1. **Update Tests**

   - [ ] Update all test names and identifiers
   - [ ] Ensure tests pass with new naming
   - [ ] Remove tests for deleted features
   - [ ] Add tests for new template features if any

2. **Build Verification**

   - [ ] Verify iOS build works
   - [ ] Verify macOS build works
   - [ ] Test on multiple simulators
   - [ ] Verify iCloud sync still works
   - [ ] Test with fresh app install

3. **Documentation Testing**

   - [ ] Follow getting started guide from scratch
   - [ ] Verify all links work
   - [ ] Test example code snippets
   - [ ] Validate setup instructions

4. **Code Quality**
   - [ ] Run SwiftLint
   - [ ] Run SwiftFormat
   - [ ] Fix any new warnings
   - [ ] Verify git hooks work

**Deliverable:** Fully tested starter kit ready for release

---

## PHASE 7: Optional App Store Release

**Status:** Not Started  
**Priority:** Low (Optional)  
**Dependencies:** Phase 6

If releasing FoldingKit as a basic sample app on the App Store:

### Tasks

1. **App Store Preparation**

   - [ ] Create new app icons (FoldingKit branded)
   - [ ] Update marketing materials
   - [ ] Prepare screenshots
   - [ ] Write App Store description
   - [ ] Update privacy policy if needed

2. **App Simplification** (if releasing publicly)

   - [ ] Remove API key requirements (or make truly optional)
   - [ ] Add sample/demo mode without API
   - [ ] Simplify onboarding
   - [ ] Add helpful starter content

3. **Legal & Compliance**
   - [ ] Review license for public distribution
   - [ ] Update privacy policy
   - [ ] Add terms of service if needed
   - [ ] Verify no proprietary code

**Deliverable:** App Store ready FoldingKit sample app

---

## Directory Structure Changes

### Current Structure

```
/cumbersome/
├── Cumbersome/
├── Cumbersome.xcodeproj/
├── Sources/CumbersomeCore/
├── Tests/CumbersomeCoreTests/
├── CumbersomeUITests/
├── CumbersomeMacOSUITests/
└── docs/
```

### Target Structure

```
/
├── FoldingKit/
├── FoldingKit.xcodeproj/
├── Sources/FoldingKitCore/
├── Tests/FoldingKitCoreTests/
├── FoldingKitUITests/
├── FoldingKitMacOSUITests/
├── docs/
│   ├── GETTING_STARTED.md
│   ├── ARCHITECTURE.md
│   ├── CUSTOMIZATION_GUIDE.md
│   ├── SWIFT6_CONCURRENCY.md
│   ├── ICLOUD_SYNC.md
│   └── archive/
│       └── FOLDINGKIT_TRANSFORMATION_2025-10-26.md
├── README.md (updated for FoldingKit)
├── LICENSE
└── [other root files]
```

---

## Key Patterns to Preserve

These are the valuable architectural patterns that make this a good starter kit:

1. **Swift Package Manager Structure**

   - Core logic in Swift Package
   - App target as thin wrapper
   - Clean separation of concerns

2. **Swift 6 Concurrency**

   - @MainActor on ViewModels
   - nonisolated(unsafe) for singletons
   - Sendable models
   - Typed throws

3. **Modern SwiftUI**

   - @Observable instead of ObservableObject
   - ScrollPosition instead of ScrollViewReader
   - .task(id:) instead of onAppear + onChange
   - SF Symbols 6 with animations

4. **Cross-Platform Support**

   - Platform-specific views (MainNavigationView vs MacOSNavigationView)
   - Conditional compilation (#if os(macOS))
   - Shared ViewModels
   - Adaptive layouts

5. **iCloud Sync**

   - Document-based sync (conversations)
   - Key-Value Store sync (settings)
   - Keychain sync (API keys)
   - Conflict resolution patterns

6. **Storage Architecture**

   - Keychain for secrets
   - FileManager for documents
   - UserDefaults for preferences
   - NSFileCoordinator for iCloud

7. **Testing Infrastructure**

   - Unit tests for models and services
   - UI tests for iOS and macOS
   - Mock implementations
   - Launch arguments for test modes

8. **Development Tooling**
   - Makefile for common tasks
   - SwiftLint configuration
   - SwiftFormat configuration
   - Git hooks for automation
   - Conventional commits

---

## Things That Need Replacement (Don't Delete)

Keep these but mark clearly that they need customization:

1. **App Icons** - Keep as structure example, add placeholders
2. **Bundle Identifiers** - Document where to change
3. **App Name Strings** - Make template variables
4. **iCloud Container ID** - Document how to set up
5. **Team ID** - Remove or template
6. **API Providers** - Keep 1-2 as examples
7. **Color Schemes** - Keep as examples but document customization
8. **Fonts** - If custom fonts exist, document how to replace

---

## Questions for User

1. **Face/Off Mode**: Keep as advanced example or remove as too complex?
2. **AI Providers**: Keep all (OpenAI, Anthropic, Google, Cohere) or simplify to
   1-2?
3. **App Store Release**: Plan to release FoldingKit as sample app?
4. **Branding**: Should FoldingKit have its own visual identity or stay
   neutral/generic?
5. **Example Content**: Keep chat as main example or make more generic?
6. **Helper Tips**: Keep this feature or remove?
7. **Auto-Title Generation**: Keep or remove?

---

## Risks & Considerations

### High Risk

- **Accidentally publishing private data** - Phase 0 security audit is critical
- **Breaking existing patterns** - Must preserve what makes this valuable
- **Over-simplifying** - Could remove too much and lose teaching value

### Medium Risk

- **Incomplete renaming** - Easy to miss references
- **Test breakage** - Tests may need significant updates
- **Build configuration** - Xcode project settings can be fragile

### Low Risk

- **Documentation** - Can iterate and improve over time
- **Asset replacement** - Clear what needs updating

---

## Success Criteria

FoldingKit transformation is complete when:

1. ✅ Zero references to "Cumbersome" in code (except comments explaining
   origin)
2. ✅ No private data, keys, or secrets in codebase
3. ✅ Builds and runs on iOS and macOS
4. ✅ All tests passing
5. ✅ Comprehensive README explaining how to use as starter kit
6. ✅ Clear documentation of architecture and patterns
7. ✅ Example implementations of key features
8. ✅ Customization guide for new projects
9. ✅ User confirms ready for public release
10. ✅ App Store submission (if doing optional Phase 7)

---

## Timeline Estimate

- **Phase 0** (Security Audit): 1-2 hours
- **Phase 1** (Documentation): 2-3 hours
- **Phase 2** (Rename/Rebrand): 2-3 hours
- **Phase 3** (Feature Audit): 1-2 hours
- **Phase 4** (Code Cleanup): 3-4 hours
- **Phase 5** (Starter Kit Docs): 3-4 hours
- **Phase 6** (Testing & QA): 2-3 hours
- **Phase 7** (App Store - Optional): 4-6 hours

**Total Estimated Time**: 14-21 hours (plus optional App Store prep)

---

## Latest Updates (2025-10-26)

### Session 2: Git Hooks & Cursor Rules Cleanup

**Completed:**

- ✅ Fixed git hooks - ran `make hooks-install` to configure `core.hooksPath`
- ✅ Removed outdated `.cursorrules` file (finally deleted via terminal)
- ✅ Enhanced `.cursor/rules/avoid-overconfidence.mdc` with warnings about:
  - Don't trust knowledge about Cursor IDE features
  - Don't trust knowledge about AI model names/versions
  - General principle: Your knowledge is outdated, ask first
- ✅ Consolidated `model-names.mdc` into `avoid-overconfidence.mdc`
- ✅ Deleted `model-names.mdc` as separate file
- ✅ Removed Cumbersome-specific references (`selectBestModel()`,
  `AIProvider.swift`)
- ✅ Consolidated `dry-principle.mdc` and `modern-platform.mdc` into
  `best-practices.mdc`
- ✅ Updated README.md and transformation doc with current structure
- ✅ Renamed `SECURITY_AUDIT_REPORT_2025-10-26.md` →
  `SECURITY_REPORT_2025-10-26.md`

**Current State:**

- Git hooks now active and enforcing conventional commits
- Proper `.cursor/rules/` structure with 3 rule files
- Documentation up to date

**Next:** Phase 2 naming strategy proposed - awaiting user approval

---

### Session 3: Phase 2 Naming Strategy - DECIDED

**Naming Decisions (Approved):**

1. **Project/Package Names:** Use "FoldingKit" (this IS the FoldingKit starter
   kit)
2. **Bundle ID:** `com.foldingsky.foldingkit` (existing company, will publish to
   App Store)
3. **Team ID:** Keep `4FQ4HSL278` (for App Store publishing, document that users
   must change)
4. **Logo Assets:** Generic names (`AppLogoDark`, `AppLogoLight`)
5. **Test Targets:** Generic names (`UITests`, `MacOSUITests`)

**Rationale:**

- FoldingKit will be published to App Store alongside Cumbersome
- Users must customize: Team ID, Bundle ID, app name, assets
- Generic asset names reduce rename work for users
- README will document required customization steps

**Actions Taken:**

- ✅ Removed duplicate files from root
- ✅ Working with original files in `cumbersome/` directory
- ✅ Decisions documented, ready to execute rename

**Phase 2 Rename - IN PROGRESS:**

Directory/File Renames:

- ✅ `cumbersome/` → `foldingkit/`
- ✅ `Cumbersome/` → `FoldingKit/`
- ✅ `CumbersomeApp.swift` → `FoldingKitApp.swift`
- ✅ `Cumbersome.entitlements` → `FoldingKit.entitlements`
- ✅ `Cumbersome-Dev.entitlements` → `FoldingKit-Dev.entitlements`
- ✅ `CumbersomeUITests/` → `UITests/`
- ✅ `CumbersomeMacOSUITests/` → `MacOSUITests/`
- ✅ `CumbersomeCore/` → `FoldingKitCore/`
- ✅ `CumbersomeCore.swift` → `FoldingKitCore.swift`
- ✅ `CumbersomeCoreTests/` → `FoldingKitCoreTests/`
- ✅ `Cumbersome.xcodeproj` → `FoldingKit.xcodeproj`
- ✅ `Cumbersome.xctestplan` → `FoldingKit.xctestplan`
- ✅ `CumbersomeLogoDark.imageset` → `AppLogoDark.imageset`
- ✅ `CumbersomeLogoLight.imageset` → `AppLogoLight.imageset`

Structure Improvements:

- ✅ Flattened directory structure - moved everything to root (standard iOS
  practice)
- ✅ Removed nested `foldingkit/` directory (was redundant)

Code & Configuration Updates:

- ✅ Updated Package.swift (FoldingKitCore package name)
- ✅ Updated FoldingKitApp.swift (import and struct name)
- ✅ Updated FoldingKitCore.swift (struct name)
- ✅ Updated entitlements (iCloud containers: com.foldingsky.foldingkit)
- ✅ Updated Xcode project (all bundle IDs: com.foldingsky.foldingkit)
- ✅ Updated Xcode scheme (FoldingKit.xcscheme)
- ✅ Updated test plan (FoldingKit.xctestplan)
- ✅ Renamed test file (FoldingKitCoreTests.swift)
- ✅ Updated all test imports (import FoldingKitCore)
- ✅ Updated README.md with correct structure and customization instructions

**Phase 2 Status:** Core rename complete - ready for build verification

Configuration & Code Cleanup:

- ✅ Updated .swiftlint.yml paths (FoldingKit, FoldingKitCore, UITests,
  MacOSUITests)
- ✅ Updated Makefile (FoldingKit.xcodeproj, FoldingKit scheme)
- ✅ Updated scripts (update-version.sh, release-auto.sh temp file names)
- ✅ Updated user-facing strings ("Settings" not "Cumbersome Settings")
- ✅ Updated storage paths (FoldingKitConversations, FoldingKit keychain)
- ✅ Updated test class names and assertions
- ✅ Added feature documentation guidelines to best-practices.mdc
- ✅ Documented planning doc approach in README.md

**Verification:**

- ✅ Zero "Cumbersome" references in Sources/, Tests/, UITests/, MacOSUITests/,
  FoldingKit/
- ✅ Only doc references remain (README history, transformation docs, old
  CHANGELOG)
- ✅ Cleaned build cache for fresh build
- ✅ Updated FoldingKit.xctestplan test target names (UITests, MacOSUITests,
  FoldingKitCoreTests)
- ✅ Removed all "FoldingKit.ai" references from script headers
- ✅ Simplified script comments to be generic and non-brittle
- ✅ Updated release-auto.sh test directory path (MacOSUITests)
- ✅ Renamed ui-test-principles.mdc → test-principles.mdc (covers all testing)
- ✅ Consolidated Tests/TESTING_GUIDELINES.md into test-principles.mdc
- ✅ Added performance guidelines (no artificial delays) to test-principles.mdc
- ✅ Updated repository URL in .chglog/config.yml
  (https://github.com/foldingsky/FoldingKit)
- ✅ Updated README.md clone command with actual repository URL
- ✅ Reset CHANGELOG.md to clean state (ready for 1.0.0 release)

**Phase 2 Complete:** All renames done, configurations updated, ready for Xcode
testing

When you run `make changelog` or `make release`, it will auto-generate from
conventional commits.

---

### What Users Must Rename (Minimal)

When adapting FoldingKit:

1. Xcode project: `FoldingKit.xcodeproj` → `YourApp.xcodeproj`
2. App directory: `FoldingKit/` → `YourApp/`
3. App struct: `FoldingKitApp` → `YourAppApp`
4. Package imports: `import FoldingKitCore` → `import YourAppCore`
5. Package.swift: Rename `FoldingKitCore` to `YourAppCore`
6. Bundle IDs: Update to your company/app
7. Team ID: Update to your team (currently `4FQ4HSL278`)

Everything else (UITests, MacOSUITests, asset names) stays generic - no rename
needed!

---

**Remember: NO GIT COMMITS OR PUSHES - User handles all git operations**
