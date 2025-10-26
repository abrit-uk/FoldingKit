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
- iCloud sync (documents, settings, keychain)
- Comprehensive testing infrastructure
- Professional development tooling
- Clean architecture with Swift Package Manager
- Real-world API integration examples
- Cross-platform patterns for iOS/iPadOS/macOS

**Origin:** Evolved from Cumbersome, a production iOS/macOS app. Proprietary
features removed, leaving clean, reusable patterns.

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

Standard iOS project structure:

```
FoldingKit/
├── FoldingKit.xcodeproj/             # Xcode project
├── FoldingKit/                       # App target (rename to YourApp/)
│   ├── FoldingKitApp.swift           # App entry point
│   ├── Assets.xcassets/              # Icons, images, colors
│   ├── Info.plist                    # App configuration
│   └── *.entitlements                # Capabilities (iCloud, Keychain)
│
├── Sources/                          # Swift Package sources
│   └── FoldingKitCore/               # Core logic (rename to YourAppCore/)
│       ├── Models/                   # Data models (Sendable)
│       ├── Services/                 # Business logic
│       ├── ViewModels/               # @Observable ViewModels
│       ├── Views/                    # SwiftUI views
│       └── Utils/                    # Extensions
│
├── Tests/                            # Unit tests
│   └── FoldingKitCoreTests/          # Core tests
│
├── UITests/                          # iOS UI tests (generic name)
├── MacOSUITests/                     # macOS UI tests (generic name)
├── FoldingKit.xctestplan             # Test configuration
├── Package.swift                     # SPM manifest
│
├── .githooks/                        # Git automation
├── .chglog/                          # Changelog generation
├── .cursor/rules/                    # AI development rules
├── docs/                             # Transformation docs
├── scripts/                          # Build automation
├── Makefile                          # Development commands
└── [config files]                    # .swiftlint.yml, .swiftformat, etc.
```

---

## Development Workflow

### Feature Planning

For major features or complex work, create a planning doc in `docs/`:

```
docs/FEATURE_NAME_YYYY-MM-DD.md
```

This doc should:

- Outline the approach and phases
- Be kept updated as work progresses (not just at end)
- Serve as both guide and historical record
- Track decisions and progress

Quick features and bug fixes don't need separate docs.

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

**Storage:**

- **Keychain:** Secure credentials
- **FileManager + NSFileCoordinator:** Documents with iCloud sync
- **UserDefaults:** Local preferences
- **iCloud Key-Value Store:** Settings sync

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

The starter kit includes a working chat app as an example that you can keep,
modify, or replace:

- Multi-provider AI integration (OpenAI, Anthropic, Google)
- Streaming responses
- Message editing with history
- Conversation management
- Auto-generated titles
- Face/Off Mode (ensemble responses)
- Settings sync across devices
- System message support

Adapt this for note-taking, task management, social apps, or any CRUD app. The
underlying patterns (iCloud sync, storage, ViewModels) work for anything.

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
