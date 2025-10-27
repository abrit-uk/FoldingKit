# App Services Integration Guide

This guide explains how to enable the optional app services included in
FoldingKit. Each service is provided as a **commented stub** to avoid requiring
certificates, entitlements, or backend configuration in the starter kit.

**Philosophy:** Services are disabled by default. Uncomment only what you need.

---

## Overview

FoldingKit includes infrastructure stubs for three common iOS/macOS app
services:

1. **Push Notifications** - Remote notifications from your backend
2. **Background Tasks** - Periodic background refresh and processing
3. **Universal Links** - Deep linking from web URLs into your app

All implementation code is commented out. To use a service, follow the
activation steps below.

---

## 1. Push Notifications

### What It Does

Receive remote push notifications from Apple Push Notification service (APNs)
sent by your backend server.

**Common use cases:**

- New message alerts
- Breaking news notifications
- Reminder alerts
- Social app updates

### Prerequisites

- Apple Developer Program membership (required for push certificates)
- Backend server to send notifications via APNs
- Physical device for testing (push doesn't work in simulator)

### Activation Steps

#### Step 1: Enable Push Capability

1. Open Xcode project
2. Select **FoldingKit** target
3. Go to **Signing & Capabilities** tab
4. Click **+ Capability** → **Push Notifications**

This automatically updates your entitlements file.

#### Step 2: Uncomment Implementation

Open `Sources/FoldingKitCore/Services/NotificationManager.swift` and uncomment
all methods inside the `/* ... */` block.

#### Step 3: Initialize in App

In `FoldingKitApp.swift`, add to `.onAppear`:

```swift
.onAppear {
    Task {
        try? await NotificationManager.shared.requestAuthorization()
        NotificationManager.shared.registerForRemoteNotifications()
    }
}
```

#### Step 4: Handle App Delegate Callbacks

Add to your app struct:

```swift
#if os(iOS)
import UIKit

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
    ) {
        Task { @MainActor in
            NotificationManager.shared.didRegisterForRemoteNotifications(deviceToken: deviceToken)
        }
    }

    func application(
        _ application: UIApplication,
        didFailToRegisterForRemoteNotificationsWithError error: Error
    ) {
        Task { @MainActor in
            NotificationManager.shared.didFailToRegisterForRemoteNotifications(error: error)
        }
    }

    func application(
        _ application: UIApplication,
        didReceiveRemoteNotification userInfo: [AnyHashable: Any],
        fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void
    ) {
        Task { @MainActor in
            NotificationManager.shared.didReceiveRemoteNotification(
                userInfo: userInfo,
                completionHandler: completionHandler
            )
        }
    }
}

@main
struct FoldingKitApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    // ...
}
#endif
```

#### Step 5: Configure Backend

Send device token to your backend server (from
`NotificationManager.didRegisterForRemoteNotifications`).

Your backend must send notifications to APNs with proper authentication:

- **Token-based:** Use .p8 key from Apple Developer portal
- **Certificate-based:** Use .p12 certificate

#### Step 6: Test Notifications

**Testing tools:**

- [Pusher](https://github.com/noodlewerk/NWPusher) - macOS app for testing
- [APNs Provider API](https://developer.apple.com/documentation/usernotifications/sending-notification-requests-to-apns) -
  Direct HTTP/2 requests
- Your backend's notification endpoint

**Test payload:**

```json
{
  "aps": {
    "alert": {
      "title": "Test Notification",
      "body": "This is a test from FoldingKit"
    },
    "sound": "default",
    "badge": 1
  }
}
```

### Common Issues

**"No valid 'aps-environment' entitlement"**

- Rebuild app after adding Push Notifications capability
- Verify entitlements file includes `aps-environment`

**Simulator doesn't receive notifications**

- Push notifications require physical device
- Use `UNUserNotificationCenter` for local notifications in simulator

**Device token not generated**

- Check network connection
- Verify Apple Developer account is active
- Restart device and try again

---

## 2. Background Tasks

### What It Does

Schedule periodic background work when your app isn't running. iOS decides when
to execute based on system resources and user behavior.

**Common use cases:**

- Refresh news feed
- Sync data with server
- Process images or videos
- Clean up cached data

### Prerequisites

- iOS 13+ / macOS 10.15+
- App must be used regularly for iOS to grant background time

### Task Types

**App Refresh (BGAppRefreshTask):**

- Short-duration tasks (~30 seconds)
- For quick data updates
- Example: Check for new messages

**Processing (BGProcessingTask):**

- Longer tasks (several minutes)
- Can require network or external power
- Example: ML model training, large file processing

### Activation Steps

#### Step 1: Enable Background Modes

1. Open Xcode project
2. Select **FoldingKit** target
3. Go to **Signing & Capabilities** tab
4. Click **+ Capability** → **Background Modes**
5. Check **Background fetch** and/or **Background processing**

#### Step 2: Register Task Identifiers

Add to `Info.plist`:

```xml
<key>BGTaskSchedulerPermittedIdentifiers</key>
<array>
    <string>com.foldingsky.foldingkit.refresh</string>
    <string>com.foldingsky.foldingkit.processing</string>
</array>
```

**Important:** Identifiers must match your bundle ID prefix.

#### Step 3: Uncomment Implementation

Open `Sources/FoldingKitCore/Services/BackgroundTaskManager.swift` and uncomment
all methods inside the `/* ... */` blocks.

#### Step 4: Register Tasks at Launch

In `FoldingKitApp.swift` init:

```swift
init() {
    BackgroundTaskManager.shared.registerTasks()
}
```

#### Step 5: Schedule Tasks

Call when app enters background:

```swift
.onReceive(NotificationCenter.default.publisher(for: UIApplication.didEnterBackgroundNotification)) { _ in
    BackgroundTaskManager.shared.scheduleAppRefresh()
    BackgroundTaskManager.shared.scheduleProcessing(
        requiresNetwork: true,
        requiresExternalPower: false
    )
}
```

#### Step 6: Test Background Tasks

Background tasks don't run in simulator by default. Use debugger command:

**In Xcode debugger console:**

```lldb
e -l objc -- (void)[[BGTaskScheduler sharedScheduler] _simulateLaunchForTaskWithIdentifier:@"com.foldingsky.foldingkit.refresh"]
```

This forces immediate execution for testing.

**On physical device:**

1. Run app from Xcode
2. Put app in background (home button or swipe up)
3. Wait 15+ minutes for iOS to trigger task
4. Check console logs for execution

### Best Practices

**Do:**

- Keep tasks short and efficient
- Handle `expirationHandler` to save state
- Always reschedule tasks after completion
- Use `Debug.log` to verify execution

**Don't:**

- Expect exact timing (iOS decides when to run)
- Perform user-facing updates (app is backgrounded)
- Use for time-critical operations
- Drain battery with frequent tasks

### Common Issues

**Task never executes:**

- iOS learns usage patterns; use app regularly for 2-3 days
- Plug device into power and connect to WiFi
- Check identifiers match Info.plist exactly

**Task expires before completion:**

- Reduce work scope
- Split into multiple smaller tasks
- Save progress in `expirationHandler`

---

## 3. Universal Links & Deep Linking

### What It Does

Open your app from web URLs or custom URL schemes, navigating directly to
specific content.

**Common use cases:**

- Share product links that open in app
- Email verification links
- Password reset flows
- Social media deep links

### Link Types

**Universal Links:**

- Standard HTTPS URLs: `https://yourdomain.com/note/123`
- Works across devices (web fallback if app not installed)
- Requires domain verification

**Custom URL Schemes:**

- App-specific URLs: `foldingkit://settings`
- Always opens app (fails if not installed)
- No domain required

### Activation Steps

#### Step 1: Setup Universal Links (Recommended)

**Add Associated Domains capability:**

1. Open Xcode project
2. Select **FoldingKit** target
3. Go to **Signing & Capabilities** tab
4. Click **+ Capability** → **Associated Domains**
5. Add: `applinks:yourdomain.com`

**Create apple-app-site-association file:**

Create file without extension at your domain root:

```
https://yourdomain.com/.well-known/apple-app-site-association
OR
https://yourdomain.com/apple-app-site-association
```

**File content:**

```json
{
  "applinks": {
    "apps": [],
    "details": [
      {
        "appID": "TEAMID.com.foldingsky.foldingkit",
        "paths": ["*"]
      }
    ]
  }
}
```

Replace `TEAMID` with your Apple Developer Team ID.

**Verify setup:**

```bash
curl https://yourdomain.com/.well-known/apple-app-site-association
```

#### Step 2: Add Custom URL Scheme (Optional)

Add to `Info.plist`:

```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleURLName</key>
        <string>com.foldingsky.foldingkit</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>foldingkit</string>
        </array>
    </dict>
</array>
```

#### Step 3: Uncomment Implementation

Open `Sources/FoldingKitCore/Services/DeepLinkManager.swift` and uncomment all
methods inside the `/* ... */` blocks.

#### Step 4: Handle URLs in App

In `FoldingKitApp.swift`:

```swift
@StateObject private var deepLinkManager = DeepLinkManager.shared

var body: some Scene {
    WindowGroup {
        AppNavigationView()
            .onOpenURL { url in
                deepLinkManager.handle(url)
            }
            .onChange(of: deepLinkManager.activeLink) { oldValue, newValue in
                if let link = newValue {
                    // Navigate based on link type
                    // Implement navigation logic in DeepLinkManager.navigate()
                }
            }
    }
}
```

#### Step 5: Implement Navigation Logic

In `DeepLinkManager.swift`, customize the `navigate()` method to handle your
app's navigation structure:

```swift
public func navigate(to link: DeepLink, in navigationPath: inout NavigationPath) {
    switch link {
    case .settings:
        navigationPath.append(SettingsDestination())
    case .note(let id):
        // Fetch note and navigate
        if let note = fetchNote(id: id) {
            navigationPath.append(NoteDestination(note: note))
        }
    case .externalURL(let url):
        #if os(iOS)
        UIApplication.shared.open(url)
        #elseif os(macOS)
        NSWorkspace.shared.open(url)
        #endif
    }
}
```

#### Step 6: Test Deep Links

**Universal Links:**

1. Open Notes or Messages on device
2. Type: `https://yourdomain.com/note/123`
3. Long-press link → **Open in "FoldingKit"**

**Custom URL Schemes:**

**From simulator:**

```bash
xcrun simctl openurl booted foldingkit://settings
```

**From device:**

- Create test link in Notes app
- Or run from Safari address bar

### URL Parsing Examples

**Path-based routing:**

```swift
// https://yourdomain.com/note/123
if path.starts(with: "/note/") {
    let noteID = String(path.dropFirst("/note/".count))
    activeLink = .note(id: noteID)
}
```

**Query parameters:**

```swift
// https://yourdomain.com/search?q=swift
if let query = components.queryItems?.first(where: { $0.name == "q" })?.value {
    activeLink = .search(query: query)
}
```

**Custom schemes:**

```swift
// foldingkit://settings
if components.scheme == "foldingkit" {
    switch components.host {
    case "settings": activeLink = .settings
    case "notes": activeLink = .notes
    default: break
    }
}
```

### Common Issues

**Universal links open in Safari instead of app:**

- Verify `apple-app-site-association` file is accessible
- Check Team ID matches in file
- Reinstall app (iOS caches association files)
- Wait 5-10 minutes after install for iOS to fetch file

**Links don't trigger app:**

- Verify Associated Domains capability is enabled
- Check domain doesn't redirect (must be HTTPS)
- Test with long-press → "Open in [App]" option

**Custom scheme conflicts:**

- Choose unique scheme name
- Check no other installed apps use same scheme

---

## Testing Checklist

### Push Notifications

- [ ] Capability enabled in Xcode
- [ ] Device token generated successfully
- [ ] Token sent to backend
- [ ] Test notification received on device
- [ ] Notification tapped opens correct screen
- [ ] Authorization status persists across launches

### Background Tasks

- [ ] Background modes enabled
- [ ] Identifiers registered in Info.plist
- [ ] Task registered at app launch
- [ ] Debugger simulation works
- [ ] Task completes before expiration
- [ ] Task reschedules after completion

### Universal Links

- [ ] Associated Domains configured
- [ ] `apple-app-site-association` file accessible
- [ ] Universal link opens app
- [ ] Correct screen displayed
- [ ] Custom URL scheme works
- [ ] Fallback to web if app not installed

---

## Security Considerations

### Push Notifications

- Validate notification payload before processing
- Don't trust notification content blindly
- Use notification to trigger data fetch, not contain sensitive data
- Implement notification signature verification for critical actions

### Background Tasks

- Background context has no user authentication
- Don't perform actions requiring user authorization
- Secure any network requests with proper authentication
- Rate limit background network calls

### Universal Links

- Always validate incoming URLs
- Sanitize URL parameters before use
- Don't execute code based on URL content
- Implement deep link authentication for sensitive screens

**Example URL validation:**

```swift
public func handle(_ url: URL) {
    guard url.host == "yourdomain.com" || url.scheme == "foldingkit" else {
        Debug.log("⚠️ Rejected untrusted URL: \(url)")
        return
    }

    parseComponents(URLComponents(url: url, resolvingAgainstBaseURL: true)!)
}
```

---

## Debugging Tips

### Push Notifications

**View logs:**

```swift
Debug.log("📱 Device token: \(tokenString)")
Debug.log("📬 Received notification: \(userInfo)")
```

**Test locally:**

Use `UNUserNotificationCenter` for local notifications during development:

```swift
let content = UNMutableNotificationContent()
content.title = "Test"
content.body = "Local notification test"

let request = UNNotificationRequest(
    identifier: UUID().uuidString,
    content: content,
    trigger: UNTimeIntervalNotificationTrigger(timeInterval: 5, repeats: false)
)

UNUserNotificationCenter.current().add(request)
```

### Background Tasks

**Force execution:**

```lldb
e -l objc -- (void)[[BGTaskScheduler sharedScheduler] _simulateLaunchForTaskWithIdentifier:@"YOUR_IDENTIFIER"]
```

**View logs:**

Background task logs appear in Xcode console when triggered.

### Universal Links

**Test file:**

```bash
curl -v https://yourdomain.com/.well-known/apple-app-site-association
```

**Verify format:**

Use Apple's validator:
https://search.developer.apple.com/appsearch-validation-tool/

**Monitor URL handling:**

```swift
Debug.log("🔗 Handling URL: \(url)")
Debug.log("→ Scheme: \(url.scheme), Host: \(url.host), Path: \(url.path)")
```

---

## Removing Services

If you decide not to use a service:

1. **Delete the stub file** from `Sources/FoldingKitCore/Services/`
2. **Remove capability** in Xcode (if added)
3. **Remove from documentation** in README.md

Commented code has zero runtime impact, so it's safe to leave stubs in place if
you might need them later.

---

## Additional Resources

### Apple Documentation

- [Push Notifications](https://developer.apple.com/documentation/usernotifications)
- [Background Tasks](https://developer.apple.com/documentation/backgroundtasks)
- [Universal Links](https://developer.apple.com/documentation/xcode/supporting-universal-links-in-your-app)

### Third-Party Tools

- [Pusher](https://github.com/noodlewerk/NWPusher) - Test push notifications
- [SimulatorStatusMagic](https://github.com/shinydevelopment/SimulatorStatusMagic) -
  Clean status bar for screenshots

### Community Resources

- [objc.io - Background Refresh](https://www.objc.io/issues/5-ios7/multitasking/)
- [NSHipster - Background Tasks](https://nshipster.com/bgtaskscheduler/)
- [Ray Wenderlich - Push Notifications](https://www.raywenderlich.com/11395893-push-notifications-tutorial-getting-started)

---

**Ready to add app services to FoldingKit?** Follow the activation steps above
for the services you need. All infrastructure is already in place, just
uncomment and configure.
