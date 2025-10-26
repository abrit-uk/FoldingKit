# FoldingKit - iOS & macOS Starter Kit for Vibecoders

**A production-ready SwiftUI starter kit demonstrating modern Apple platform
development with Swift 6, strict concurrency, iCloud sync, and professional
architecture patterns.**

---

## What is FoldingKit?

FoldingKit is a comprehensive starter kit for building native iOS and macOS apps
with modern best practices. It showcases a complete, working application
architecture that you can use as a foundation for your own projects.

**What you get:**

- ✅ Complete SwiftUI app with iOS and macOS support
- ✅ Swift 6 strict concurrency patterns
- ✅ iCloud sync (documents, settings, keychain)
- ✅ Comprehensive testing infrastructure
- ✅ Professional development tooling
- ✅ Clean architecture with Swift Package Manager
- ✅ Real-world API integration examples
- ✅ Cross-platform patterns for iOS/iPadOS/macOS

**Origin:** FoldingKit evolved from Cumbersome, a production iOS/macOS app. All
proprietary features have been removed or generalized, leaving you with clean,
reusable patterns and architecture.

---

## Platform Requirements

- **iOS 18+** / **iPadOS 18+** / **macOS 15+**
- **Swift 6.0+** with strict concurrency
- **Xcode 16+**

---

## Key Features & Patterns Demonstrated

### 1. Swift 6 Strict Concurrency

Complete implementation of Swift 6 concurrency safety:

- `@MainActor` isolation on ViewModels
- `Sendable` conformance for all models
- `nonisolated(unsafe)` singleton patterns
- Typed throws (`throws(APIError)`)
- Zero data race warnings

### 2. Modern SwiftUI APIs

Uses latest iOS 18/macOS 15 SwiftUI features:

- `@Observable` macro instead of ObservableObject
- `ScrollPosition` instead of ScrollViewReader
- `.task(id:)` instead of onAppear + onChange
- `.onChange(of:)` without trailing closure
- SF Symbols 6 with `.symbolEffect()` animations

### 3. Cross-Platform Architecture

Platform-specific UIs with shared business logic:

- **iOS/iPadOS:** Drawer-based navigation with gestures
- **macOS:** Native sidebar navigation with keyboard shortcuts
- Conditional compilation (`#if os(macOS)`)
- Shared ViewModels and Services
- Adaptive layouts for different screen sizes

### 4. iCloud Sync

Complete iCloud integration:

- **Documents:** Conversation/data storage with conflict resolution
- **Key-Value Store:** Settings sync across devices
- **Keychain:** Secure credential storage with iCloud sync
- Automatic fallback to local storage if iCloud unavailable
- Migration when iCloud becomes available

### 5. Storage Architecture

Professional data management patterns:

- **Keychain:** Secure credential storage
- **FileManager + NSFileCoordinator:** Document-based storage with iCloud
- **UserDefaults:** Local preferences
- **JSON encoding/decoding:** Human-readable data format
- Conflict resolution strategies

### 6. API Integration

Real-world API patterns demonstrated:

- Multiple provider support (OpenAI, Anthropic, Google)
- Streaming responses with AsyncThrowingStream
- Error handling and retry logic
- Request/response models with Codable
- Authentication patterns
- Mock implementations for testing

### 7. Testing Infrastructure

Comprehensive testing approach:

- **Unit tests:** Models, services, ViewModels
- **UI tests:** iOS and macOS automation
- **Mock implementations:** Keychain, API service
- **Launch arguments:** Test modes and configurations
- **Test helpers:** Shared utilities
- Non-brittle test design

### 8. Development Tooling

Production-grade developer experience:

- **Makefile:** Common development commands
- **SwiftLint:** Code quality enforcement with auto-fix
- **SwiftFormat:** Consistent code formatting
- **Git hooks:** Pre-commit formatting and validation
- **Conventional commits:** Structured commit messages
- **Automated changelog:** Generated from commit history
- **Release automation:** Version management and tagging

---

## Project Structure

```
FoldingKit/
├── cumbersome/                       # Main app directory (TODO: rename to foldingkit/)
│   ├── Cumbersome/                   # iOS/macOS app target
│   │   ├── CumbersomeApp.swift       # App entry point
│   │   ├── Assets.xcassets/          # App icons and images
│   │   ├── Info.plist                # App configuration
│   │   └── *.entitlements            # Capabilities (iCloud, Keychain)
│   │
│   ├── Sources/
│   │   └── CumbersomeCore/           # Swift Package with business logic
│   │       ├── Models/               # Data models (Sendable structs)
│   │       ├── Services/             # Business logic (API, Storage, Keychain)
│   │       ├── ViewModels/           # @Observable ViewModels (@MainActor)
│   │       ├── Views/                # SwiftUI views
│   │       └── Utils/                # Extensions and helpers
│   │
│   ├── Tests/
│   │   └── CumbersomeCoreTests/      # Unit tests
│   │       ├── Models/               # Model tests
│   │       ├── Services/             # Service tests
│   │       ├── ViewModels/           # ViewModel tests
│   │       └── TestHelpers.swift     # Shared test utilities
│   │
│   ├── CumbersomeUITests/            # iOS UI automation tests
│   ├── CumbersomeMacOSUITests/       # macOS UI automation tests
│   │
│   ├── Cumbersome.xcodeproj/         # Xcode project
│   ├── Package.swift                 # Swift Package Manager manifest
│   ├── Makefile                      # Development commands
│   ├── .swiftlint.yml                # Linter configuration
│   ├── .swiftformat                  # Formatter configuration
│   └── scripts/                      # Build and automation scripts
│
├── .githooks/                        # Git hooks for automation
│   ├── pre-commit                    # Auto-format and lint before commit
│   └── commit-msg                    # Validate conventional commit format
│
├── .chglog/                          # Changelog generation config
│   ├── CHANGELOG.tpl.md              # Changelog template
│   └── config.yml                    # git-chglog configuration
│
├── .cursor/                          # Cursor AI development rules
│   └── rules/                        # Individual rule files
│       ├── avoid-overconfidence.mdc  # Code confidence guidelines
│       ├── dry-principle.mdc         # Don't Repeat Yourself
│       ├── model-names.mdc           # AI model naming conventions
│       ├── modern-platform.mdc       # iOS 18/macOS 15/Swift 6 patterns
│       └── ui-test-principles.mdc    # UI testing best practices
│
├── docs/                             # Documentation
│   ├── FOLDINGKIT_TRANSFORMATION_2025-10-26.md  # Transformation plan & progress
│   └── SECURITY_REPORT_2025-10-26.md            # Security audit findings
│
├── README.md                         # This file
├── LICENSE                           # MIT License
├── .gitignore                        # Git ignore rules
├── CHANGELOG.md                      # Auto-generated from commits
└── Makefile                          # Root-level development commands
```

---

## Getting Started

### 1. Clone and Setup

```bash
git clone [your-repo-url]
cd foldingkit/cumbersome
make setup
```

This will:

- Install SwiftLint, SwiftFormat, and git-chglog
- Set up git hooks for automatic formatting
- Prepare your development environment

### 2. Open in Xcode

```bash
open Cumbersome.xcodeproj
```

Select your target device or simulator and press ▶️ to build and run.

### 3. Explore the Code

Start with these key files:

1. `Cumbersome/CumbersomeApp.swift` - App entry point
2. `Sources/CumbersomeCore/ViewModels/ChatViewModel.swift` - Main ViewModel
3. `Sources/CumbersomeCore/Services/APIService.swift` - API integration patterns
4. `Sources/CumbersomeCore/Models/ChatModels.swift` - Data models

---

## Development Commands

```bash
make help           # Show all available commands
make install        # Install development tools (SwiftLint, SwiftFormat, git-chglog)
make hooks-install  # Install git hooks
make setup          # Complete first-time setup (install + hooks)

make lint           # Run SwiftLint (check only)
make lint-fix       # Run SwiftLint with auto-fix
make format         # Run SwiftFormat
make fix            # format + lint-fix (fix all code style issues)

make test           # Run package unit tests
make build          # Build project in Xcode
make clean          # Clean build artifacts

make ready          # fix + test (prepare code for commit)
make changelog      # Generate CHANGELOG.md from commits
make release        # Create release (reads version from Xcode)
```

### Git Hooks

Git hooks automatically run on commit:

- **pre-commit:** Formats and lint-fixes staged Swift files
- **commit-msg:** Validates conventional commit format

**Conventional commit format:**

```
<type>(<scope>): <description>

Examples:
  feat: add new feature
  fix(chat): resolve streaming bug
  docs: update README
  refactor(api): simplify request handling
```

Valid types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`,
`perf`, `ci`, `build`, `revert`

---

## Customizing for Your Project

### Step 1: Rename Everything

1. **Xcode Project**

   - Rename `Cumbersome.xcodeproj` to `YourApp.xcodeproj`
   - Rename app target from `Cumbersome` to `YourApp`
   - Update scheme names

2. **Bundle Identifiers**

   - Update in project settings: `com.foldingsky.cumbersome` →
     `com.yourcompany.yourapp`
   - Update test target identifiers
   - Update in entitlements files

3. **Package Name**

   - Rename `CumbersomeCore` to `YourAppCore` in Package.swift
   - Update all imports throughout codebase

4. **Team ID** (in project.pbxproj)

   - Replace `DEVELOPMENT_TEAM = 4FQ4HSL278` with your Team ID
   - Or remove if not using automatic signing

5. **iCloud Containers** (in entitlements)
   - Update `iCloud.com.foldingsky.cumbersome` to match your bundle ID
   - Set up iCloud container in Apple Developer portal

### Step 2: Replace Assets

1. **App Icons** (`Assets.xcassets/AppIcon.appiconset/`)

   - Replace with your app icons
   - Use same structure and Contents.json format

2. **Images and Colors**
   - Update accent colors
   - Replace logo images
   - Customize color scheme

### Step 3: Update Metadata

1. **Contact Information** (`FeedbackSectionView.swift`)

   - Replace email: `caldron.mounts-4s@icloud.com`
   - Update support URLs

2. **Links** (Various view files)

   - Privacy policy URL: `https://folding-sky.com/privacy`
   - Terms of service URL: `https://folding-sky.com/terms`
   - Company website: `https://folding-sky.com/`

3. **Info.plist**
   - App display name
   - Version and build numbers
   - Privacy usage descriptions

### Step 4: Customize Features

Choose what to keep, modify, or remove:

**Keep as-is:**

- Swift 6 concurrency patterns
- iCloud sync infrastructure
- Testing framework
- Development tooling

**Customize for your needs:**

- API integrations (currently shows AI providers as examples)
- UI components (chat interface can be adapted to other use cases)
- Storage models (adapt conversation structure to your data)
- Settings and preferences

**Consider removing:**

- Face/Off Mode (complex ensemble feature)
- Multiple AI provider support (keep 1-2 as examples)
- Auto-title generation (if not needed)
- Specific UI components not relevant to your app

---

## Architecture Patterns Explained

### MVVM with Swift 6

```swift
@Observable
@MainActor
public class YourViewModel {
    public var state: YourState
    private let service: YourService

    public func performAction() async throws(YourError) {
        // Business logic here
    }
}
```

### Singleton Services

```swift
public final class YourService: Sendable {
    public nonisolated(unsafe) static let shared = YourService()

    private init() {}

    @MainActor
    public func performTask() async throws(YourError) {
        // Service logic here
    }
}
```

### Sendable Models

```swift
public struct YourModel: Codable, Equatable, Sendable {
    public let id: UUID
    public var content: String
    public var metadata: Metadata?
}
```

### iCloud Document Sync

```swift
let coordinator = NSFileCoordinator()
let fileURL = cloudDocumentsURL.appendingPathComponent("data.json")

coordinator.coordinate(writingItemAt: fileURL, options: .forReplacing, error: &coordinatorError) { url in
    try data.write(to: url)
}
```

### Error Handling with Typed Throws

```swift
public enum YourError: Error, Sendable {
    case networkError
    case invalidData
    case unauthorized
}

public func fetchData() async throws(YourError) {
    // Implementation
}
```

---

## Testing Approach

### Unit Tests

Test business logic without UI:

```swift
@MainActor
final class YourViewModelTests: XCTestCase {
    var sut: YourViewModel!
    var mockService: MockYourService!

    override func setUp() async throws {
        mockService = MockYourService()
        sut = YourViewModel(service: mockService)
    }

    func testYourFeature() async throws {
        // Test implementation
    }
}
```

### UI Tests

Test user flows with launch arguments:

```swift
final class YourUITests: XCTestCase {
    var app: XCUIApplication!

    override func setUp() {
        app = XCUIApplication()
        app.launchArguments = ["UI_MOCK_API", "RESET_STATE"]
        app.launch()
    }

    func testUserFlow() throws {
        // UI test implementation
    }
}
```

### Launch Arguments for Testing

- `UI_MOCK_API` - Use mock API responses
- `RESET_STATE` - Clear all stored data
- `UI_ENABLE_CHAT` - Provide dummy API key for testing

---

## iCloud Setup

### 1. Enable iCloud Capability

In Xcode:

1. Select your target → Signing & Capabilities
2. Click **+ Capability** → **iCloud**
3. Check **iCloud Documents** (NOT CloudKit)
4. Container ID will auto-generate: `iCloud.$(CFBundleIdentifier)`

### 2. Testing iCloud Sync

Use two simulators signed into the same iCloud account:

```bash
xcrun simctl boot "iPhone 15"
xcrun simctl boot "iPhone 15 Pro"
open -a Simulator
```

On each simulator:

1. Settings → Sign in with Apple ID
2. Enable iCloud Drive
3. Run app and create data
4. Watch console for sync messages: `📤 Saved to iCloud`,
   `📥 iCloud change detected`

---

## What FoldingKit Includes (Sample Features)

The starter kit includes a working chat application as a demonstration. This can
be kept, modified, or completely replaced:

### Current Implementation

- **Multi-provider AI chat** - OpenAI, Anthropic, Google Gemini integration
- **Streaming responses** - Real-time token-by-token display
- **Message editing** - Edit history with metadata preservation
- **Conversation management** - Create, rename, delete conversations
- **Auto-generated titles** - AI-powered conversation naming
- **Face/Off Mode** - Advanced ensemble response feature (complex)
- **Settings sync** - Provider selection, preferences across devices
- **System message** - Global context for all conversations

### Adaptation Ideas

You can adapt this architecture for:

- **Note-taking app** - Replace chat with documents
- **Task manager** - Replace messages with tasks
- **Social app** - Replace AI responses with user messages
- **Content creator tool** - Keep AI integration, change UI
- **Data dashboard** - Replace chat with visualizations
- **Any CRUD app** - Use storage and sync patterns

The underlying patterns (iCloud sync, storage, ViewModels, etc.) work for any
app.

---

## macOS Support

Full native macOS app included with:

- Sidebar navigation instead of drawer
- Keyboard shortcuts (Cmd+N, Cmd+,)
- Right-click context menus
- Resizable windows with constraints
- Menu bar integration ready
- Same business logic as iOS (shared ViewModels)

Enable in Xcode:

1. Select target → General → Supported Destinations
2. Add **macOS** with minimum version **15.0**
3. Build and run with "My Mac" destination

---

## Troubleshooting

### Build Issues

**"Cannot find type 'CumbersomeCore' in scope"**

- Clean build folder: `Cmd+Shift+K`
- Close and reopen Xcode
- Check Package.swift is properly configured

**"Development team not found"**

- Update DEVELOPMENT_TEAM in project.pbxproj with your Team ID
- Or switch to manual signing

### iCloud Issues

**"iCloud container not found"**

- Verify container ID matches bundle identifier
- Check entitlements files have correct container
- Ensure iCloud capability is enabled in Apple Developer portal

**"Sync not working"**

- Verify iCloud Drive is enabled on devices
- Check console logs for sync errors
- Ensure proper iCloud account sign-in

### Testing Issues

**"UI tests can't find elements"**

- Add `.accessibilityIdentifier()` to SwiftUI views
- Use launch arguments to set up test state
- Check that UI_MOCK_API is set for predictable responses

---

## Contributing Workflow

While this is a starter kit, improvements to the base patterns are welcome:

1. Follow conventional commits format
2. Run `make ready` before committing (formats + tests)
3. Git hooks will auto-format your code
4. Keep changes focused and well-tested
5. Update documentation for architectural changes

---

## What's Next?

### Immediate Tasks (See docs/FOLDINGKIT_TRANSFORMATION_2025-10-26.md)

The transformation from Cumbersome to FoldingKit is in progress:

- ✅ Phase 0: Security audit complete
- 🟡 Phase 1: Documentation updates (in progress)
- ⏳ Phase 2: Rename and rebrand
- ⏳ Phase 3: Feature audit
- ⏳ Phase 4: Code cleanup
- ⏳ Phase 5: Starter kit polish

### Future Enhancements

- SwiftData migration example (optional alternative to JSON storage)
- Catalyst support (run iOS app on macOS)
- Widget examples
- App Intents and Shortcuts
- StoreKit integration examples
- Additional API integration patterns

---

## Resources

### Swift 6 & Concurrency

- [Swift 6 Language Guide](https://docs.swift.org/swift-book/)
- [Swift Concurrency Documentation](https://docs.swift.org/swift-book/LanguageGuide/Concurrency.html)
- [Migrating to Swift 6](https://www.swift.org/migration/documentation/swift-6-concurrency-migration-guide/)

### SwiftUI

- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui)
- [iOS 18 Release Notes](https://developer.apple.com/documentation/ios-ipados-release-notes/ios-ipados-18-release-notes)
- [macOS 15 Release Notes](https://developer.apple.com/documentation/macos-release-notes/macos-15-release-notes)

### iCloud

- [iCloud Design Guide](https://developer.apple.com/library/archive/documentation/General/Conceptual/iCloudDesignGuide/)
- [Document-Based Apps](https://developer.apple.com/documentation/uikit/view_controllers/adding_a_document_browser_to_your_app)

### Testing

- [XCTest Documentation](https://developer.apple.com/documentation/xctest)
- [UI Testing Guide](https://developer.apple.com/library/archive/documentation/DeveloperTools/Conceptual/testing_with_xcode/chapters/09-ui_testing.html)

---

## License

MIT License - See LICENSE file for details

---

## Questions or Issues?

This is a starter kit template. For questions about:

- **Using the starter kit:** See docs/ directory
- **Customization:** See "Customizing for Your Project" section above
- **Bugs in the template:** Open an issue (when repo is public)

---

**Happy Building! 🚀**

Transform this starter kit into your next amazing iOS and macOS app.
