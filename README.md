# FoldingKit - iOS & macOS Starter Kit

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
- Three storage patterns (UserDefaults, iCloud Key-Value Store, Keychain)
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

Clean starter kit with 27 files total (17 source + 10 tests):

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
├── Sources/FoldingKitCore/           # Core package (17 files)
│   ├── FoldingKitCore.swift          # Package entry point
│   ├── Models/
│   │   └── AIProvider.swift          # Storage key enum (Keychain demo)
│   ├── Services/
│   │   ├── KeychainManager.swift     # Secure storage
│   │   ├── SettingsManager.swift     # Settings coordinator
│   │   └── SettingsStorageManager.swift  # iCloud Key-Value Store
│   ├── ViewModels/
│   │   └── SettingsViewModel.swift   # Settings logic (3 storage patterns)
│   ├── Views/
│   │   ├── MainView.swift            # Marketing display
│   │   ├── AppNavigationView.swift   # iOS/macOS navigation
│   │   ├── SettingsView.swift        # Settings entry
│   │   ├── SettingsContentShared.swift  # Settings UI
│   │   ├── DrawerView.swift          # iOS drawer component
│   │   ├── AdaptiveLogoView.swift    # Logo display
│   │   └── FeedbackSectionView.swift # Support links
│   └── Utils/
│       ├── AppVersion.swift          # Version info
│       ├── Color+Extensions.swift    # Color helpers
│       ├── KeyboardDismissal.swift   # Keyboard handling
│       └── View+Extensions.swift     # View extensions
│
├── Tests/FoldingKitCoreTests/        # Unit tests (6 files)
│   ├── FoldingKitCoreTests.swift     # Basic tests
│   ├── TestHelpers.swift             # Test utilities + mocks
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
├── docs/                             # Feature planning & transformation docs
│   ├── FOLDINGKIT_TRANSFORMATION_2025-10-26.md  # Transformation history
│   └── SECURITY_REPORT_2025-10-26.md            # Security audit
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
will automatically create planning docs in `docs/`.

**Example prompt for complex features:**

> Add user authentication with Face ID support. Document the plan in `docs/` and
> keep it updated as you implement.

The AI will create `docs/USER_AUTH_2025-10-27.md` (or similar) tracking:

- Implementation phases
- Progress checkpoints
- Architecture decisions
- Testing strategy

**See:** `docs/FOLDINGKIT_TRANSFORMATION_2025-10-26.md` for a complete example
of a transformation doc created during FoldingKit's development.

### Development Commands

```bash
make help           # Show all commands
make setup          # First-time setup (tools + hooks)
make lint-fix       # Auto-fix linting issues
make format         # Format code
make fix            # format + lint-fix
make test           # Run unit tests
make build          # Build project
make ready          # fix + test (pre-commit check)
make changelog      # Generate CHANGELOG.md
make release        # Create release
```

### Git Hooks

Hooks run automatically on commit:

- **pre-commit:** Auto-formats and lint-fixes Swift files
- **commit-msg:** Validates conventional commit format

**Format:**

```
<type>(<scope>): <description>

Examples:
  feat: add new feature
  fix(chat): resolve bug
  docs: update README
```

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`, `perf`,
`ci`, `build`, `revert`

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

### Unit Tests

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

### UI Tests

```swift
final class YourUITests: XCTestCase {
    var app: XCUIApplication!

    override func setUp() {
        app = XCUIApplication()
        app.launchArguments = ["UI_MOCK_API", "RESET_STATE"]
        app.launch()
    }
}
```

**Launch arguments:**

- `UI_MOCK_API` - Mock API responses
- `RESET_STATE` - Clear all data
- `UI_ENABLE_CHAT` - Provide dummy API key

---

## Architecture

**MVVM with Swift 6:**

- **Models:** Pure data (Sendable structs)
- **ViewModels:** Business logic (@MainActor, @Observable)
- **Views:** SwiftUI (no business logic)
- **Services:** Shared functionality (Singletons)

**Storage Patterns (Demonstrated in Settings):**

FoldingKit demonstrates three essential Apple platform storage patterns:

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
- Navigation to Settings

**Settings View (3 Storage Patterns):**

- **UserDefaults** - Dark mode preference (local only)
- **iCloud Key-Value Store** - Sample feature toggle (syncs across devices)
- **Keychain** - Private data storage (encrypted, syncs via iCloud Keychain)

**Navigation:**

- iOS: Drawer pattern with swipe gestures
- macOS: Sidebar navigation
- Adaptive layouts for each platform

**Just 17 core source files + 10 test files**, focused on demonstrating patterns
you can build upon.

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

## License

MIT License - See LICENSE file

---

**Transform this starter kit into your next iOS and macOS app.** 🚀
