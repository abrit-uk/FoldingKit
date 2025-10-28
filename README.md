# FoldingKit - iOS & macOS Starter Kit

[![CI Status](https://github.com/foldingsky/FoldingKit/workflows/CI/badge.svg)](https://github.com/foldingsky/FoldingKit/actions)
[![Swift 6](https://img.shields.io/badge/Swift-6.0-orange.svg)](https://swift.org)
[![Platform](https://img.shields.io/badge/platform-iOS%2018+%20%7C%20macOS%2015+-blue.svg)](https://developer.apple.com)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

Production-ready SwiftUI starter kit demonstrating modern Apple platform
development with Swift 6, strict concurrency, iCloud sync, and professional
architecture.

---

## What is FoldingKit?

A comprehensive starter kit for building native iOS and macOS apps with modern
best practices. Showcases a complete, working application architecture you can
use as a foundation for your own projects.

**What you get:**

- Complete SwiftUI app with iOS and macOS support
- Swift 6 strict concurrency patterns
- Four storage patterns (UserDefaults, iCloud Key-Value Store, Keychain,
  SwiftData)
- Modern data persistence with SwiftData and iCloud sync
- App services stubs (push notifications, background tasks, universal links)
- Full accessibility support (VoiceOver, Dynamic Type)
- Modern localization with String Catalog (Spanish included)
- Comprehensive testing infrastructure (unit + UI tests)
- Professional development tooling (SwiftLint, SwiftFormat, git hooks)
- Clean architecture with Swift Package Manager
- Cross-platform patterns for iOS/iPadOS/macOS
- Feature planning documentation workflow

**Origin:** Evolved from Cumbersome, a production iOS/macOS app. All chat
functionality removed, leaving clean storage pattern demonstrations and
professional architecture.

---

## Platform Requirements

- iOS 18+ / iPadOS 18+ / macOS 15+
- Swift 6.0+ with strict concurrency
- Xcode 16+

---

## Quick Start

```bash
git clone https://github.com/foldingsky/FoldingKit.git
cd FoldingKit
make setup          # Install tools and configure git hooks
open FoldingKit.xcodeproj
```

Select your target device/simulator and press ▶️ to build and run.

---

## Customizing for Your App

**Step 1: Rename the Project**

In Xcode:

1. Select project in navigator → rename `FoldingKit` to `YourApp`
2. Rename app target to `YourApp`
3. Product → Scheme → Manage Schemes → rename schemes

**Step 2: Update Bundle Identifier**

Target → General → Identity:

```
Bundle Identifier: com.yourcompany.yourapp
```

Update in entitlements files:

- `YourApp/YourApp.entitlements`
- `YourApp/YourApp-Dev.entitlements`

Change `iCloud.com.foldingsky.foldingkit` to `iCloud.com.yourcompany.yourapp`

**Step 3: Update Development Team**

In Xcode project settings or directly in `project.pbxproj`:

```
DEVELOPMENT_TEAM = YOUR_TEAM_ID;
```

Currently set to `4FQ4HSL278` (for FoldingKit App Store publishing). You MUST
change this to your own team ID.

**Step 4: Update Package Name**

In `Package.swift`, rename:

```swift
name: "FoldingKitCore" → "YourAppCore"
```

Then update all imports:

```swift
import FoldingKitCore → import YourAppCore
```

**Step 5: Replace Assets**

- App icons in `Assets.xcassets/AppIcon.appiconset/`
- Logo images in `AppLogoDark.imageset/` and `AppLogoLight.imageset/`
- Accent colors in `AccentColor.colorset/`

**Step 6: Update Contact Info**

Replace in `FeedbackSectionView.swift`:

- Email: `caldron.mounts-4s@icloud.com`
- Support URLs: `https://folding-sky.com/*`

---

## Project Structure

Clean starter kit with 32 files total (21 source + 11 tests):

```
FoldingKit/
├── FoldingKit.xcodeproj/             # Xcode project
├── Package.swift                     # SPM manifest
├── FoldingKit.xctestplan             # Test configuration
├── Makefile                          # Development commands
│
├── FoldingKit/                       # App target
│   ├── FoldingKitApp.swift           # App entry point
│   ├── Info.plist                    # App configuration
│   ├── FoldingKit.entitlements       # Production capabilities
│   ├── FoldingKit-Dev.entitlements   # Development capabilities
│   └── Assets.xcassets/              # Icons, images, colors
│
├── Sources/FoldingKitCore/           # Core package (24 files)
│   ├── FoldingKitCore.swift          # Package entry point
│   ├── Models/
│   │   ├── AIProvider.swift          # Storage key enum (Keychain demo)
│   │   └── SampleNote.swift          # SwiftData model
│   ├── Services/
│   │   ├── KeychainManager.swift     # Secure storage
│   │   ├── SettingsManager.swift     # Settings coordinator
│   │   ├── SettingsStorageManager.swift  # iCloud Key-Value Store
│   │   ├── NotificationManager.swift # Push notifications (stub)
│   │   ├── BackgroundTaskManager.swift # Background tasks (stub)
│   │   └── DeepLinkManager.swift     # Universal links (stub)
│   ├── ViewModels/
│   │   └── SettingsViewModel.swift   # Settings logic (3 storage patterns)
│   ├── Views/
│   │   ├── MainView.swift            # Marketing display
│   │   ├── AppNavigationView.swift   # iOS/macOS navigation
│   │   ├── NotesListView.swift       # SwiftData notes list
│   │   ├── NoteEditorView.swift      # Note add/edit
│   │   ├── SettingsView.swift        # Settings entry
│   │   ├── SettingsContentShared.swift  # Settings UI
│   │   ├── DrawerView.swift          # iOS drawer component
│   │   ├── AdaptiveLogoView.swift    # Logo display
│   │   └── FeedbackSectionView.swift # Support links
│   └── Utils/
│       ├── AppVersion.swift          # Version info
│       ├── Color+Extensions.swift    # Color helpers
│       ├── Debug.swift                # Debug logging (dev/prod aware)
│       ├── KeyboardDismissal.swift   # Keyboard handling
│       └── View+Extensions.swift     # View extensions
│
├── Tests/FoldingKitCoreTests/        # Unit tests (7 files)
│   ├── FoldingKitCoreTests.swift     # Basic tests
│   ├── TestHelpers.swift             # Test utilities + mocks
│   ├── Models/
│   │   └── SampleNoteTests.swift     # SwiftData tests
│   ├── ViewModels/
│   │   └── SettingsViewModelTests.swift
│   └── Services/
│       ├── KeychainManagerTests.swift
│       ├── SettingsManagerTests.swift
│       └── SettingsStorageManagerTests.swift
│
├── UITests/                          # iOS UI tests (2 files)
│   ├── iOSUITestCase.swift           # Base test case
│   └── BasicAppUITests.swift         # Navigation tests
│
├── MacOSUITests/                     # macOS UI tests (2 files)
│   ├── MacOSUITestCase.swift         # Base test case
│   └── MacOSBasicAppUITests.swift    # Navigation tests
│
├── docs/                             # Documentation
│   ├── ai-dev/                       # AI-assisted development docs
│   │   ├── enhancements-2025-10-27.md       # Enhancement planning
│   │   └── completed/                        # Completed development docs
│   ├── how-to/                       # Implementation guides
│   │   └── APP_SERVICES.md           # App services activation guide
│   └── README.md                     # Documentation overview
│
├── .cursor/rules/                    # AI development rules
│   ├── avoid-overconfidence.mdc      # Tool/model knowledge warnings
│   ├── best-practices.mdc            # Swift 6, SwiftUI, DRY principles
│   └── test-principles.mdc           # Testing guidelines
│
├── .githooks/                        # Git automation
│   ├── pre-commit                    # Auto-format and lint
│   └── commit-msg                    # Conventional commit validation
│
├── .chglog/                          # Changelog generation config
├── scripts/                          # Build automation scripts
├── icon-source.icon/                 # Icon source files
│
└── [config files]                    # .gitignore, .swiftlint.yml, .swiftformat, etc.
```

---

## Development Workflow

### Working with AI Assistants

FoldingKit includes AI development rules in `.cursor/rules/` to help AI
assistants work effectively with the codebase. For major features, AI assistants
will automatically create planning docs in `docs/ai-dev/`.

**Example prompt for complex features:**

> Add user authentication with Face ID support. Document the plan in
> `docs/ai-dev/` and keep it updated as you implement.

The AI will create `docs/ai-dev/user-auth-2025-10-27.md` (or similar) tracking:

- Implementation phases
- Progress checkpoints
- Architecture decisions
- Testing strategy

**See:** `docs/ai-dev/completed/bootstrap-2025-10-26.md` for a complete example
of a transformation doc created during FoldingKit's development.

### Development Commands

```bash
make help           # Show all commands
make setup          # First-time setup (tools + hooks)
make lint-fix       # Auto-fix linting issues
make format         # Format code
make format-check   # Check formatting (CI mode)
make fix            # format + lint-fix
make test           # Run unit tests
make build          # Build project
make ready          # fix + test (pre-commit check)
make changelog      # Generate CHANGELOG.md
make release        # Create release
```

### Git Hooks & Automation

Hooks run automatically on commit (installed via `make setup`):

**pre-commit:**

- Auto-formats Swift files with SwiftFormat
- Auto-fixes linting issues with SwiftLint
- Ensures code quality before commit

**commit-msg:**

- Validates conventional commit format
- Required for automatic changelog generation

**Conventional Commit Format:**

```
<type>(<scope>): <description>

Examples:
  feat: add new feature
  fix(settings): resolve dark mode bug
  docs: update README
```

**Types:** `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`, `perf`,
`ci`, `build`, `revert`

### Versioning

This project uses a script to manage version and build numbers. The version is
sourced directly from the Xcode project's `MARKETING_VERSION`.

**To bump the version:**

1.  Set the new version in Xcode: `Target → General → Version`.
2.  Run `make version` to automatically increment the build number and sync it
    across the project.

### Changelog Generation

CHANGELOG.md is auto-generated from conventional commits:

```bash
make changelog      # Generate from all commits
make release        # Auto-generate changelog + create git tag
```

**Important:** Never manually edit `CHANGELOG.md` - it will be overwritten on
next release!

### Continuous Integration

GitHub Actions CI/CD pipeline runs on every push and pull request:

**What's Tested:**

- ✅ Release build verification
- ✅ 33 unit tests (zero warnings)
- ✅ SwiftLint quality checks
- ✅ SwiftFormat validation
- ✅ Optional code coverage reporting

**Infrastructure:**

- macOS 15 runners with Xcode 16.2 (Swift 6.0)
- 2 parallel jobs: build+test, lint
- Smart caching for fast builds (3-5 min cached, 8-10 min first run)

**Note:** UI tests disabled in CI (require code signing). Unit tests provide
comprehensive coverage.

Check the CI status badge above or view the
[Actions tab](https://github.com/foldingsky/FoldingKit/actions).

---

## Key Patterns

### Swift 6 Concurrency

```swift
@Observable
@MainActor
public class YourViewModel {
    public var state: YourState

    public func performAction() async throws(YourError) {
        // Business logic
    }
}
```

### Sendable Models

```swift
public struct YourModel: Codable, Equatable, Sendable {
    public let id: UUID
    public var content: String
}
```

### Singleton Services

```swift
public final class YourService: Sendable {
    public nonisolated(unsafe) static let shared = YourService()

    @MainActor
    public func performTask() async throws(YourError) {
        // Implementation
    }
}
```

### Debug Logging

Automatic dev/prod detection for debug logging:

```swift
// Only logs in DEBUG builds (Xcode's debug configuration)
Debug.log("Starting operation")
Debug.log("✅", "Operation completed")

// Check if debug is enabled
if Debug.isEnabled {
    // Expensive debug operations
}
```

Production builds automatically strip all debug logs with zero overhead.

### iCloud Document Sync

```swift
let coordinator = NSFileCoordinator()
let fileURL = cloudDocumentsURL.appendingPathComponent("data.json")

coordinator.coordinate(writingItemAt: fileURL, options: .forReplacing, error: &error) { url in
    try data.write(to: url)
}
```

---

## iCloud Setup

**In Xcode:**

1. Select target → Signing & Capabilities
2. Click **+ Capability** → **iCloud**
3. Enable **iCloud Documents**
4. Container auto-generates: `iCloud.$(CFBundleIdentifier)`

**Testing Sync:**

```bash
xcrun simctl boot "iPhone 15"
xcrun simctl boot "iPhone 15 Pro"
```

On each simulator: Settings → Sign in → enable iCloud Drive. Create data on one
device, watch it sync to the other.

---

## Testing

FoldingKit includes comprehensive test examples demonstrating best practices.

### Accessibility & Localization

**Accessibility:**

- All icon-only buttons have descriptive labels for VoiceOver
- Dynamic Type support for text scaling
- Accessibility hints for non-obvious actions
- Tested with `.accessibilityExtraExtraLarge` preview

**Localization:**

- Modern String Catalog (`Localizable.xcstrings`) format
- 60+ localized strings with Spanish translations
- Type-safe `String(localized:, bundle: .module)` pattern
- Easy to add new languages in Xcode's visual editor

All user-facing text is localized and accessibility-ready for worldwide App
Store distribution.

### Unit Tests (7 files, 33 tests)

**Important:** These tests are **examples and documentation**, not requirements.
When you customize FoldingKit for your app, delete the tests for features you
replace. For instance, when you delete `SampleNote` to add your own models, also
delete `SampleNoteTests.swift`.

Tests for all four storage patterns:

```swift
@MainActor
final class YourViewModelTests: XCTestCase {
    var sut: YourViewModel!

    override func setUp() async throws {
        sut = YourViewModel()
    }

    func testFeature() async throws {
        // Test implementation
    }
}
```

**Run tests:**

```bash
make test           # Run all unit tests
swift test          # SPM test command
```

### UI Tests (4 files)

iOS and macOS UI test examples with helper methods:

```swift
final class YourUITests: iOSUITestCase {
    func testNavigation() {
        navigateToSettings()  // Helper method
        assertElementExists(app.navigationBars["Settings"])
    }
}
```

**Launch arguments:**

- `RESET_STATE` - Clear all data for fresh test state

---

## Architecture

**MVVM with Swift 6:**

- **Models:** Pure data (Sendable structs)
- **ViewModels:** Business logic (@MainActor, @Observable)
- **Views:** SwiftUI (no business logic)
- **Services:** Shared functionality (Singletons)

**Storage Patterns:**

FoldingKit demonstrates all four essential Apple platform storage patterns,
giving you production-ready examples for every persistence need:

### 1. UserDefaults (Local Preferences)

For device-specific settings that don't need to sync:

```swift
// Save
UserDefaults.standard.set(value, forKey: "preference_key")

// Load
let value = UserDefaults.standard.string(forKey: "preference_key")
```

**Example:** Dark mode preference (`darkModePreference`)  
**Use for:** UI preferences, device-specific settings  
**Pro:** Fast, simple  
**Con:** No sync across devices

### 2. iCloud Key-Value Store (Synced Settings)

For user preferences that should sync across all devices:

```swift
// Setup (in SettingsStorageManager)
let iCloudStore = NSUbiquitousKeyValueStore.default

// Save
iCloudStore.set(value, forKey: "setting_key")
iCloudStore.synchronize()

// Load
let value = iCloudStore.string(forKey: "setting_key")

// Listen for changes
NotificationCenter.default.addObserver(
    forName: NSUbiquitousKeyValueStore.didChangeExternallyNotification,
    object: iCloudStore,
    queue: nil
) { notification in
    // Handle sync from other devices
}
```

**Example:** Sample feature toggle (`sampleFeatureEnabled`)  
**Use for:** User preferences, feature flags, lightweight settings  
**Limits:** 1MB total, 1024 keys max  
**Pro:** Automatic sync, low overhead  
**Con:** Size limits, eventual consistency

### 3. Keychain (Secure Secrets)

For sensitive data like passwords, tokens, API keys:

```swift
// Save
let query: [String: Any] = [
    kSecClass as String: kSecClassGenericPassword,
    kSecAttrAccount as String: identifier,
    kSecValueData as String: data,
    kSecAttrSynchronizable as String: true  // iCloud Keychain sync
]
SecItemAdd(query as CFDictionary, nil)

// Load
let query: [String: Any] = [
    kSecClass as String: kSecClassGenericPassword,
    kSecAttrAccount as String: identifier,
    kSecReturnData as String: true
]
var result: AnyObject?
SecItemCopyMatching(query as CFDictionary, &result)
```

**Example:** Private data (`privateData`)  
**Use for:** API keys, passwords, tokens, certificates  
**Pro:** Encrypted, syncs via iCloud Keychain  
**Con:** Access requires device authentication on iOS

See `SettingsViewModel` and `SettingsStorageManager` for complete
implementations.

### 4. SwiftData (Modern Persistence)

For structured data that needs relationships, queries, and modern Swift
patterns:

```swift
// Define model
@Model
final class SampleNote {
    var id: UUID
    var title: String
    var content: String
    var createdAt: Date
    var tags: [String]

    init(title: String, content: String = "", tags: [String] = []) {
        self.id = UUID()
        self.title = title
        self.content = content
        self.createdAt = Date()
        self.tags = tags
    }
}

// Add to app
.modelContainer(for: SampleNote.self)

// Query in views
@Query(sort: \SampleNote.modifiedAt, order: .reverse)
private var notes: [SampleNote]

// Insert/update/delete
modelContext.insert(newNote)
existingNote.updateContent(title: "Updated")
modelContext.delete(note)
```

**Example:** Notes feature with full CRUD  
**Use for:** Structured app data, user content, complex queries  
**Pro:** Type-safe, SwiftUI integration, automatic CloudKit sync  
**Con:** iOS 17+ / macOS 14+ only

**Why SwiftData?**

- **Zero boilerplate:** No NSManagedObject subclassing or Core Data stack setup
- **Type safety:** Swift macros generate all persistence code at compile time
- **Modern patterns:** Built for Swift 6 concurrency from the ground up
- **SwiftUI native:** `@Query` property wrapper updates views automatically
- **iCloud sync:** One line of code enables CloudKit sync across devices
- **Better DX:** Errors at compile time, not runtime

See `SampleNote`, `NotesListView`, and `NoteEditorView` for complete
implementation.

**Error Handling:**

```swift
public enum YourError: Error, Sendable {
    case networkError
    case invalidData
}

public func fetchData() async throws(YourError) {
    // Implementation
}
```

---

## What's Included

A minimal but complete app demonstrating essential patterns:

**Marketing View:**

- Beautiful landing page showcasing FoldingKit features
- Cross-platform layout (iOS and macOS)
- SF Symbols 6 animations
- Navigation to Settings and Notes

**Notes Feature (SwiftData):**

- **Full CRUD** - Create, read, update, delete notes
- **Rich data model** - Title, content, tags, timestamps
- **Modern UI** - Empty state, list view, editor sheet
- **SwiftData queries** - Sorted by modified date
- **iCloud sync ready** - Automatic CloudKit integration
- Perfect example of modern Apple platform data persistence

**Settings View (3 Legacy Storage Patterns):**

- **UserDefaults** - Dark mode preference (local only)
- **iCloud Key-Value Store** - Sample feature toggle (syncs across devices)
- **Keychain** - Private data storage (encrypted, syncs via iCloud Keychain)
- Card-based layout with dividers
- Professional typography

**Navigation:**

- iOS: Drawer pattern with swipe gestures and animations
- macOS: Sidebar navigation with hover effects
- SF Symbols 6 bounce animations on click
- Adaptive layouts for each platform

**Development Tools:**

- Automatic code formatting (SwiftFormat)
- Automatic linting (SwiftLint)
- Git hooks (pre-commit + commit-msg)
- Conventional commits enforced
- Auto-generated changelog from commits
- Makefile with common commands

**Just 35 files total** (24 source + 11 tests), focused on demonstrating
patterns you can build upon.

---

## macOS Support

Native macOS app with:

- Sidebar navigation
- Keyboard shortcuts (Cmd+N, Cmd+,)
- Right-click context menus
- Resizable windows
- Menu bar integration

Enable in Xcode: Target → General → Supported Destinations → Add macOS (15.0+)

---

## App Services Integration

FoldingKit includes infrastructure stubs for common iOS/macOS app services. All
code is commented out to avoid requiring certificates, backend configuration, or
entitlements in the starter kit.

### Available Services

**Push Notifications** (`NotificationManager.swift`)

- Remote notifications from APNs
- Device token management
- Notification handling
- Fully commented with activation guide

**Background Tasks** (`BackgroundTaskManager.swift`)

- Periodic app refresh (short tasks)
- Background processing (long tasks)
- Task scheduling and handling
- Debugger testing support

**Universal Links** (`DeepLinkManager.swift`)

- Deep linking from web URLs
- Custom URL schemes
- Navigation integration
- URL parsing examples

### How to Enable

Each service stub includes comprehensive inline documentation:

1. **Uncomment implementation** - Remove `/* ... */` blocks
2. **Add capabilities** - Enable in Xcode project settings
3. **Configure entitlements** - Add required permissions
4. **Test integration** - Follow testing guides

See `docs/how-to/APP_SERVICES.md` for detailed activation guides, security
considerations, and troubleshooting.

**Philosophy:** Services are disabled by default. Enable only what your app
needs.

---

## Additional Resources

### Documentation

- **How-To Guides:** `docs/how-to/` - Implementation guides (app services, etc.)
- **AI Development:** `docs/ai-dev/` - AI-assisted development planning and
  history
- **AI Guidelines:** `.cursor/rules/` - Development patterns and best practices

**Documentation Conventions:**

- Active AI development docs live in `docs/ai-dev/`
- Completed AI development docs move to `docs/ai-dev/completed/` when done
- How-to guides for features live in `docs/how-to/`
- Use descriptive names without project prefix
- Status progression: Planning → In Progress → Complete (move to completed/)

### Development Tools

- **Makefile** - Build, test, lint, format, release commands
- **Git Hooks** - Pre-commit formatting and commit message validation
- **Changelog** - Auto-generated from conventional commits (`.chglog/`)
- **Scripts** - Automation in `scripts/` directory

### Testing Infrastructure

- **Test Plan:** `FoldingKit.xctestplan` - Xcode test configuration
- **Unit Tests:** `Tests/` - Core logic with mocks and helpers
- **UI Tests:** `UITests/` (iOS) + `MacOSUITests/` (macOS) with base test cases

---

## License

MIT License - See LICENSE file

---

**Transform this starter kit into your next iOS and macOS app.** 🚀
