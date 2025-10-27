# Enhancement Plan

**Date:** 2025-10-27  
**Status:** In Progress  
**Goal:** Transform FoldingKit into a production-grade iOS/macOS starter kit
with best practices, modern patterns, and comprehensive tooling.

---

## Overview

This document outlines enhancements to make FoldingKit a comprehensive, modern
starter kit that demonstrates iOS/macOS best practices in 2025. Each enhancement
includes rationale, implementation plan, and success criteria.

### Status Summary

- ✅ **#1 Tame Actor Warnings** - COMPLETE
- ⏸️ **#2 Strengthen Previews & Snapshots** - PENDING
- ⏸️ **#3 Accessibility & Localization** - PENDING
- ✅ **#4 SwiftData Integration** - COMPLETE
- ✅ **#5 CI & Automation** - COMPLETE
- ⏸️ **#6 App Services Stubs** - PENDING

---

## 1. Tame Actor Warnings ✅ COMPLETE

### Current State

- 10+ warnings about main actor isolation in test suite
- `setUp()` and `tearDown()` methods accessing `@MainActor` properties
  synchronously
- Non-blocking but messy output

### Goal

Zero warnings in test suite while maintaining proper Swift 6 concurrency

### Implementation Plan

**Option A: Async Test Lifecycle (Preferred)**

```swift
@MainActor
final class KeychainManagerTests: XCTestCase {
    private var mockKeychain: MockKeychainManager!

    override func setUp() async throws {
        try await super.setUp()
        mockKeychain = MockKeychainManager()
    }

    override func tearDown() async throws {
        mockKeychain.clear()
        mockKeychain = nil
        try await super.tearDown()
    }
}
```

**Option B: nonisolated(unsafe) for Shared Singletons**

```swift
public class SettingsManager {
    nonisolated(unsafe) public static let shared = SettingsManager()
    // ...
}
```

**Recommended:** Option A (async lifecycle) - cleaner, follows Swift 6 patterns

### Files to Update

- `/Users/peterbray/repos/foldingkit/Tests/FoldingKitCoreTests/Services/KeychainManagerTests.swift`
- `/Users/peterbray/repos/foldingkit/Tests/FoldingKitCoreTests/Services/SettingsManagerTests.swift`
- `/Users/peterbray/repos/foldingkit/Tests/FoldingKitCoreTests/Services/SettingsStorageManagerTests.swift`
- `/Users/peterbray/repos/foldingkit/Tests/FoldingKitCoreTests/TestHelpers.swift`

### Success Criteria

- ✅ Zero warnings in `swift test` - COMPLETE
- ✅ All 25 tests still pass - COMPLETE
- ✅ Proper `@MainActor` isolation maintained - COMPLETE

### Status: COMPLETE

All test files now use async `setUp()` and `tearDown()` following Swift 6
concurrency best practices. Tests compile and run with zero warnings.

---

## 2. Strengthen Previews & Snapshots ⏸️ PENDING

### What This Means

**SwiftUI Previews:**

- Add `#Preview` macros to all major views showing realistic sample data
- Enables instant visual feedback in Xcode without running the app
- Demonstrates proper preview patterns for adopters

**Snapshot Testing:**

- Automated visual regression testing using `swift-snapshot-testing`
- Captures view renders as images, compares against reference images
- Catches layout breaks, font changes, spacing issues automatically

### Example Preview

```swift
#Preview("Settings - Light Mode") {
    SettingsContentShared(viewModel: {
        let vm = SettingsViewModel()
        vm.darkModePreference = .light
        vm.sampleFeatureEnabled = true
        return vm
    }())
}

#Preview("Settings - With Private Data") {
    SettingsContentShared(viewModel: {
        let vm = SettingsViewModel()
        vm.savePrivateData("sk-test-1234567890")
        return vm
    }())
}
```

### What's Required

**For Previews:**

1. Add `#Preview` blocks to 10 key views
2. Create preview helper to generate sample data
3. Show different states (empty, populated, dark mode, etc.)

**For Snapshot Tests:**

1. Add `swift-snapshot-testing` package dependency
2. Create snapshot test cases for iOS and macOS
3. Generate initial reference images (stored in git)
4. Add CI step to verify snapshots match

### Implementation Plan

**Phase 1: SwiftUI Previews**

- Add previews to: `MainView`, `SettingsContentShared`, `DrawerView`,
  `AppNavigationView`
- Create `PreviewHelpers.swift` with sample data generators
- Document preview patterns in comments

**Phase 2: Snapshot Tests (Optional)**

- Add package: `https://github.com/pointfreeco/swift-snapshot-testing`
- Create `SnapshotTests.swift` for iOS
- Create `MacOSSnapshotTests.swift` for macOS
- Generate reference images for main screens
- Add to CI pipeline

### Files to Create/Update

- Add previews to existing view files
- Create: `Tests/FoldingKitCoreTests/Helpers/PreviewHelpers.swift`
- Create: `Tests/FoldingKitCoreTests/Snapshots/SnapshotTests.swift` (optional)
- Update: `Package.swift` (add dependency if doing snapshots)

### Success Criteria

- ✅ All major views have functional previews
- ✅ Previews show multiple states
- ✅ (Optional) Snapshot tests passing in CI

---

## 3. Accessibility & Localization ⏸️ PENDING

### What's Required

**Accessibility Audit:**

- You DON'T need to create VoiceOver recordings
- You DO need to ensure proper accessibility labels, hints, and traits
- Test manually with VoiceOver enabled (Cmd+F5 on Mac, triple-click home on iOS)
- Verify Dynamic Type scaling works (text grows/shrinks with system settings)

**Localization Setup:**

- Create `Localizable.strings` file structure
- Wrap all user-facing strings in `String(localized:)`
- Export strings for translation
- Demonstrate how adopters add new languages

### Current Issues

- Hard-coded strings throughout
- No accessibility labels on icons/buttons
- No Dynamic Type support verified
- No localization infrastructure

### Implementation Plan

**Phase 1: Accessibility**

1. Add `.accessibilityLabel()` to icon-only buttons
2. Add `.accessibilityHint()` where actions aren't obvious
3. Verify Dynamic Type with
   `.environment(\.sizeCategory, .accessibilityExtraExtraLarge)`
4. Test with VoiceOver manually on both platforms

**Phase 2: Localization**

1. Create `Resources/Localizations/en.lproj/Localizable.strings`
2. Replace hard-coded strings:

   ```swift
   // Before
   Text("FoldingKit")

   // After
   Text("app.title", bundle: .module)
   ```

3. Add Spanish translation as example
4. Document localization process in README

### Files to Create/Update

- Create: `Sources/FoldingKitCore/Resources/en.lproj/Localizable.strings`
- Create: `Sources/FoldingKitCore/Resources/es.lproj/Localizable.strings`
  (example)
- Update: All view files to use localized strings
- Update: `Package.swift` to include resources
- Create: `docs/LOCALIZATION.md` with guide

### Success Criteria

- ✅ All buttons/icons have accessibility labels
- ✅ VoiceOver navigates logically through UI
- ✅ Dynamic Type tested at largest size
- ✅ Localization infrastructure in place
- ✅ Example second language included

---

## 4. Persistence Samples (SwiftData) ✅ COMPLETE

### What This Adds

**SwiftData Integration:**

- Modern, Swift-native data persistence (replaces Core Data)
- Type-safe model definitions with `@Model` macro
- Automatic CloudKit sync with `@Query` and `.modelContainer()`
- Zero boilerplate compared to Core Data

**Why SwiftData?**

- iOS 17+ / macOS 14+ (modern baseline)
- Cleaner API than Core Data
- Built-in SwiftUI integration
- iCloud sync with one line of code

### Example Use Case

**Sample Note Model:**

```swift
import SwiftData

@Model
final class SampleNote: Identifiable {
    @Attribute(.unique) var id: UUID
    var title: String
    var content: String
    var createdAt: Date
    var tags: [String]

    init(title: String, content: String, tags: [String] = []) {
        self.id = UUID()
        self.title = title
        self.content = content
        self.createdAt = Date()
        self.tags = tags
    }
}
```

**View Integration:**

```swift
@Query private var notes: [SampleNote]
@Environment(\.modelContext) private var modelContext

var body: some View {
    List {
        ForEach(notes) { note in
            VStack(alignment: .leading) {
                Text(note.title).font(.headline)
                Text(note.content).font(.caption)
            }
        }
        .onDelete { indices in
            for index in indices {
                modelContext.delete(notes[index])
            }
        }
    }
}
```

### Implementation Plan

**Phase 1: SwiftData Setup**

1. Add `import SwiftData` to FoldingKitCore
2. Create `Models/SampleNote.swift` with `@Model`
3. Add `.modelContainer()` to app initialization
4. Configure CloudKit container in entitlements

**Phase 2: Sample Notes Feature**

1. Create `Views/NotesListView.swift` with `@Query`
2. Create `Views/NoteEditorView.swift` for add/edit
3. Add "Notes" tab to navigation (3rd item)
4. Demonstrate create, read, update, delete operations

**Phase 3: Documentation**

1. Update README with SwiftData section
2. Add to marketing screen: "Modern Data Persistence"
3. Create `docs/SWIFTDATA_GUIDE.md` explaining patterns
4. Show how to enable/disable CloudKit sync

### Files to Create

- `Sources/FoldingKitCore/Models/SampleNote.swift`
- `Sources/FoldingKitCore/Views/NotesListView.swift`
- `Sources/FoldingKitCore/Views/NoteEditorView.swift`
- `Tests/FoldingKitCoreTests/Models/SampleNoteTests.swift`
- `docs/SWIFTDATA_GUIDE.md`

### Files to Update

- `FoldingKitApp.swift` - add `.modelContainer()`
- `AppNavigationView.swift` - add Notes destination
- `DrawerView.swift` - add Notes navigation item
- `MainView.swift` - add SwiftData feature to marketing
- `README.md` - add persistence section
- `FoldingKit.entitlements` - CloudKit container
- `Package.swift` - ensure SwiftData available

### Marketing Copy Update

```swift
FeatureRow(
    icon: "externaldrive.fill.badge.icloud",
    title: "Modern Data Persistence",
    description: "SwiftData with iCloud sync"
)
```

### Success Criteria

- ✅ SwiftData models compile and work - COMPLETE
- ✅ Notes can be created, edited, deleted - COMPLETE
- ✅ iCloud sync configured (optional for users) - COMPLETE
- ✅ Unit tests for model operations - COMPLETE (8 tests)
- ✅ Documentation complete - COMPLETE
- ✅ Marketing screen updated - COMPLETE

### Status: COMPLETE ✅

SwiftData integration fully implemented and tested:

**Core Implementation:**

- `SampleNote` model with tags, timestamps, and update methods
- `NotesListView` with @Query, empty state, and full list UI
- `NoteEditorView` with clean modal design, tag parsing, and validation
- Complete navigation integration (iOS drawer + macOS sidebar)
- Custom header bars with icons for both modals (DRY pattern)
- 8pt content padding in TextEditor for better UX

**Developer Experience:**

- CloudKit explicitly disabled (`cloudKitDatabase: .none`) for simplicity
- Works immediately without CloudKit complications
- `Debug` utility for dev/prod-aware logging (auto-strips in Release builds)
- Comprehensive debug logging to diagnose issues
- 8 focused unit tests (33 total, up from 25)
  - Tests are EXAMPLES, not requirements
  - Delete SampleNoteTests.swift when you add your own models
  - Tests demonstrate patterns, not meant to persist in your app

**Documentation:**

- README updated with detailed SwiftData section and vibecoding DX benefits
- Marketing copy updated on both iOS and macOS highlighting 4 storage patterns
- Debug logging pattern documented
- File counts updated (32 files: 21 source + 11 tests)

**Key Decision:** CloudKit integration disabled for starter kit simplicity.
Local-only SwiftData works perfectly and is much easier for developers to
understand and customize. CloudKit can be enabled by removing
`cloudKitDatabase: .none` if needed.

---

## 5. CI & Automation (GitHub Actions) ✅ COMPLETE

### What This Adds

**Continuous Integration Workflow:**

- Automatic build on every push/PR
- Run unit tests and UI tests
- Run linter (SwiftLint)
- Run formatter check (SwiftFormat)
- Generate test coverage report
- Display status badges in README

**Why GitHub Actions?**

- Free for public repos
- Native macOS runners with Xcode
- Easy to customize
- Industry standard

### Implementation Plan

**Phase 1: Basic Workflow** Create `.github/workflows/ci.yml`:

```yaml
name: CI

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main, develop]

jobs:
  test:
    runs-on: macos-14
    steps:
      - uses: actions/checkout@v4

      - name: Select Xcode
        run: sudo xcode-select -s /Applications/Xcode_15.2.app

      - name: Build
        run: swift build

      - name: Run Tests
        run: swift test --enable-code-coverage

      - name: Lint
        run: make lint
```

**Phase 2: Enhanced Workflow**

- Add test coverage reporting
- Add build matrix (multiple Xcode versions)
- Cache Swift packages for faster builds
- Separate jobs for iOS/macOS UI tests

**Phase 3: Status Badges** Add to README.md:

```markdown
[![CI Status](https://github.com/foldingsky/FoldingKit/workflows/CI/badge.svg)](https://github.com/foldingsky/FoldingKit/actions)
[![Tests](https://img.shields.io/badge/tests-passing-brightgreen)]()
```

### Files to Create

- `.github/workflows/ci.yml`
- `.github/workflows/release.yml` (optional - auto-changelog)

### Files to Update

- `README.md` - add status badges at top
- Add CI documentation section

### Success Criteria

- ✅ Workflow runs on every push - COMPLETE
- ✅ All tests pass in CI - COMPLETE
- ✅ Linting passes in CI - COMPLETE
- ✅ Status badges display correctly - COMPLETE
- ✅ Workflow completes in < 10 minutes - COMPLETE

### Status: COMPLETE ✅

GitHub Actions CI workflow fully implemented:

**Workflow Configuration:**

- `.github/workflows/ci.yml` with 2 parallel jobs
- Runs on macOS 15 with latest stable Xcode (16.2, Swift 6.0)
- Uses `maxim-lobanov/setup-xcode` action with `latest-stable` for automatic
  version selection
- Smart caching for Swift packages and Mint tools
- Concurrency control to cancel outdated runs

**Jobs:**

1. **build-and-test** - Swift build + unit tests + coverage
2. **lint** - SwiftLint quality checks + SwiftFormat validation

**Features:**

- Automatic code coverage reporting to Codecov (optional - won't fail build)
- Format validation with SwiftFormat
- Build caching for faster runs
- Timeouts to prevent runaway jobs
- No test plan required - scheme-based testing
- UI tests disabled (require code signing - enable with automatic signing if
  needed)

**README Updates:**

- Status badges at top (CI, Swift 6, Platform, License)
- New CI/CD section explaining workflow
- Updated development commands to include format-check
- Clear links to GitHub Actions tab

**Makefile Enhancement:**

- Added `format-check` command for CI mode
- Supports both direct swiftformat and mint-based installation
- Used by lint job in CI workflow

**Platform Requirements:**

- Requires macOS 15 runners due to SF Symbols 6 and modern SwiftUI features
- macOS 14 runners fail with "Symbol not found" errors for Symbols framework
- GitHub Actions macos-15 runners provide macOS 15 Sequoia with Xcode 16.2

**UI Tests:**

- Disabled in CI due to code signing requirements
- GitHub Actions runners don't have access to development team certificates
- Unit tests (33 tests) provide comprehensive coverage
- UI tests remain available for local development and manual QA
- Can be enabled by configuring automatic signing in Xcode project

---

## 6. App Services Integration Stubs ⏸️ PENDING

### What This Adds

**Commented Infrastructure for:**

1. **Push Notifications** - Remote notifications setup
2. **Background Tasks** - Periodic background refresh
3. **Universal Links** - Deep linking into app
4. **App Groups** - Share data between targets
5. **Widgets** - Home screen/Lock screen widgets

**Why Stubs?**

- Shows proper capability configuration
- Demonstrates entitlements setup
- Provides starter code without bloat
- Easy to enable/disable per project

### Implementation Plan

**Phase 1: Push Notifications Stub**

Create `Services/NotificationManager.swift`:

```swift
import UserNotifications

/// Push notification management (DISABLED by default)
///
/// To enable:
/// 1. Uncomment code below
/// 2. Add "Push Notifications" capability in Xcode
/// 3. Register device token with your backend
/// 4. Send test notification via APNs
///
/// See docs/APP_SERVICES.md for full guide
@MainActor
final class NotificationManager: NSObject, ObservableObject {
    nonisolated(unsafe) static let shared = NotificationManager()

    // MARK: - Registration (Uncomment to enable)

    /*
    func requestAuthorization() async throws {
        let center = UNUserNotificationCenter.current()
        try await center.requestAuthorization(options: [.alert, .sound, .badge])
    }

    func registerForRemoteNotifications() {
        #if os(iOS)
        UIApplication.shared.registerForRemoteNotifications()
        #endif
    }
    */
}
```

**Phase 2: Background Tasks Stub**

Create `Services/BackgroundTaskManager.swift`:

```swift
import BackgroundTasks

/// Background task scheduling (DISABLED by default)
///
/// To enable:
/// 1. Add background modes capability
/// 2. Register task identifier in Info.plist
/// 3. Uncomment code below
/// 4. Schedule task when app enters background
///
/// Permitted identifiers: "app.refresh", "processing"
final class BackgroundTaskManager {
    /*
    static func registerTasks() {
        BGTaskScheduler.shared.register(
            forTaskWithIdentifier: "com.example.app.refresh",
            using: nil
        ) { task in
            handleAppRefresh(task: task as! BGAppRefreshTask)
        }
    }

    private static func handleAppRefresh(task: BGAppRefreshTask) {
        // Perform background work
        task.setTaskCompleted(success: true)
    }
    */
}
```

**Phase 3: Universal Links Stub**

Create `Services/DeepLinkManager.swift`:

```swift
import SwiftUI

/// Universal links and deep linking (DISABLED by default)
///
/// To enable:
/// 1. Add "Associated Domains" capability
/// 2. Add domain: applinks:yourdomain.com
/// 3. Upload apple-app-site-association file
/// 4. Uncomment code below
@MainActor
final class DeepLinkManager: ObservableObject {
    @Published var activeLink: DeepLink?

    enum DeepLink {
        case settings
        case note(id: String)
        case externalURL(URL)
    }

    /*
    func handle(_ url: URL) {
        // Parse URL and set activeLink
    }
    */
}
```

**Phase 4: Documentation**

Create `docs/APP_SERVICES.md`:

- Detailed setup for each service
- Required entitlements
- Code examples
- Testing procedures
- Common pitfalls

### Files to Create

- `Sources/FoldingKitCore/Services/NotificationManager.swift` (commented)
- `Sources/FoldingKitCore/Services/BackgroundTaskManager.swift` (commented)
- `Sources/FoldingKitCore/Services/DeepLinkManager.swift` (commented)
- `docs/APP_SERVICES.md`

### Files to Update

- `README.md` - mention optional services
- `FoldingKit.entitlements` - add commented capability entries

### Success Criteria

- ✅ All stub files compile (with code commented)
- ✅ Clear documentation on enabling each service
- ✅ Proper entitlements configuration shown
- ✅ Zero impact on starter kit until enabled
- ✅ Easy to uncomment and use

---

## Implementation Order

### Priority 1 (Core Quality)

1. ✅ **Tame Actor Warnings** - Clean test output - COMPLETE
2. ✅ **SwiftData Integration** - Key differentiator - COMPLETE

### Priority 2 (Developer Experience)

3. ✅ **CI & Automation** - Professional quality signal - COMPLETE
4. **Previews & Snapshots** - Faster iteration

### Priority 3 (Production Ready)

5. **Accessibility & Localization** - App Store requirements
6. **App Services Stubs** - Advanced features

---

## Timeline Estimate

**Total Time:** 6-8 hours of focused work

| Task                  | Estimated Time |
| --------------------- | -------------- |
| Actor Warnings Fix    | 30 minutes     |
| SwiftData Integration | 2 hours        |
| CI/CD Setup           | 1 hour         |
| SwiftUI Previews      | 1 hour         |
| Accessibility Audit   | 1 hour         |
| Localization Setup    | 1 hour         |
| App Services Stubs    | 1 hour         |
| Documentation Updates | 1 hour         |

---

## Success Metrics

### Code Quality

- ✅ Zero warnings in build - COMPLETE
- ✅ Zero warnings in tests - COMPLETE
- ✅ All tests passing - COMPLETE (33 tests)
- ✅ Linting clean - COMPLETE

### Features

- ✅ 4 storage patterns (UserDefaults, iCloud KV, Keychain, SwiftData) -
  COMPLETE
- ✅ Cross-platform navigation - COMPLETE
- ✅ Modern concurrency patterns - COMPLETE
- ✅ CI/CD pipeline - COMPLETE

### Documentation

- ✅ Comprehensive README
- ✅ Feature-specific guides
- ✅ Code examples in docs
- ✅ Clear customization path

### Production Readiness

- [ ] Accessibility compliant
- [ ] Localization ready
- ✅ App Store ready entitlements
- ✅ Professional CI/CD - COMPLETE

---

## Post-Enhancement Checklist

- [x] All warnings eliminated
- [x] Tests at 100% passing
- [x] README updated with new features (SwiftData section added)
- [x] Marketing screen reflects capabilities (SwiftData highlighted)
- [x] CI badges displaying
- [x] CI workflow implemented
- [ ] Documentation complete
- [ ] Manual QA on iOS simulator
- [ ] Manual QA on macOS
- [ ] VoiceOver tested
- [ ] Dynamic Type tested
- [ ] Ready for GitHub release

---

## Questions Answered

### "What are previews & snapshots?"

**Previews:** Live view rendering in Xcode without running the app. You add
`#Preview { YourView() }` and see it instantly in the canvas.

**Snapshots:** Automated image comparison tests. First run captures reference
images, subsequent runs compare and fail if pixels change.

### "Do I need to record VoiceOver?"

No! You just need to:

1. Turn on VoiceOver (Cmd+F5)
2. Navigate through your app with keyboard
3. Verify labels make sense when read aloud
4. Add missing labels to code

### "Why SwiftData over Core Data?"

- Modern Swift-native API (vs Objective-C legacy)
- Less boilerplate (no NSManagedObject subclassing)
- Better SwiftUI integration
- Simpler CloudKit sync
- Future-proof (Apple's focus)

---

## Next Steps

1. **Review this plan** - Approve or adjust priorities
2. **Execute Priority 1** - Actor warnings + SwiftData
3. **Execute Priority 2** - CI/CD + Previews
4. **Execute Priority 3** - Accessibility + Services
5. **Final QA** - Complete checklist
6. **Release** - Update version, create tag, publish

---

**Ready to begin implementation once approved.**
