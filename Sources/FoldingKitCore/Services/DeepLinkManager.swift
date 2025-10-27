import Foundation
import SwiftUI

/// Universal links and deep linking (DISABLED by default)
///
/// This stub provides infrastructure for handling universal links and custom URL schemes.
/// All implementation code is commented out to avoid requiring domain configuration.
///
/// ## To Enable Universal Links:
///
/// 1. **Add Capability in Xcode:**
///    - Select target → Signing & Capabilities → + Capability → Associated Domains
///    - Add domain: `applinks:yourdomain.com`
///
/// 2. **Create apple-app-site-association File:**
///    - Create JSON file without extension
///    - Upload to: `https://yourdomain.com/.well-known/apple-app-site-association`
///    - OR: `https://yourdomain.com/apple-app-site-association`
///
///    Example file content:
///    ```json
///    {
///      "applinks": {
///        "apps": [],
///        "details": [{
///          "appID": "TEAMID.com.foldingsky.foldingkit",
///          "paths": ["*"]
///        }]
///      }
///    }
///    ```
///
/// 3. **Add Custom URL Scheme (Optional):**
///    - In Info.plist, add key: `CFBundleURLTypes` (Array)
///    - Add dictionary with:
///      - `CFBundleURLName`: `com.foldingsky.foldingkit`
///      - `CFBundleURLSchemes`: Array with `foldingkit`
///
/// 4. **Uncomment Implementation:**
///    - Uncomment code below
///    - Add `.onOpenURL()` modifier in FoldingKitApp.swift
///
/// 5. **Test Deep Links:**
///    - Universal link: Open `https://yourdomain.com/note/123` in Safari
///    - Custom scheme: Run `xcrun simctl openurl booted foldingkit://settings`
///
/// See docs/APP_SERVICES.md for detailed setup guide.
@MainActor
public final class DeepLinkManager: ObservableObject {
    public static let shared = DeepLinkManager()

    @Published public var activeLink: DeepLink?

    public enum DeepLink: Equatable {
        case settings
        case notes
        case note(id: String)
        case externalURL(URL)
    }

    private init() {}

    /*
     /// Handle incoming URL (universal link or custom scheme)
     public func handle(_ url: URL) {
         Debug.log("🔗 Handling URL: \(url)")

         if let components = URLComponents(url: url, resolvingAgainstBaseURL: true) {
             parseComponents(components)
         } else {
             activeLink = .externalURL(url)
         }
     }

     /// Parse URL components into deep link
     private func parseComponents(_ components: URLComponents) {
         let path = components.path

         // Handle custom scheme: foldingkit://settings
         if components.scheme == "foldingkit" {
             switch components.host {
             case "settings":
                 activeLink = .settings
             case "notes":
                 activeLink = .notes
             default:
                 Debug.log("⚠️ Unknown custom URL: \(components.host ?? "")")
             }
             return
         }

         // Handle universal links: https://yourdomain.com/note/123
         if path.starts(with: "/note/") {
             let noteID = String(path.dropFirst("/note/".count))
             activeLink = .note(id: noteID)
         } else if path == "/settings" {
             activeLink = .settings
         } else if path == "/notes" {
             activeLink = .notes
         } else {
             Debug.log("⚠️ Unknown path: \(path)")
         }
     }

     /// Clear active deep link
     public func clearActiveLink() {
         activeLink = nil
     }

     /// Handle deep link in navigation
     /// Call this from your main view with .onChange(of: deepLinkManager.activeLink)
     public func navigate(to link: DeepLink, in navigationPath: inout NavigationPath) {
         switch link {
         case .settings:
             // Navigate to settings
             Debug.log("→ Navigating to settings")
         case .notes:
             // Navigate to notes list
             Debug.log("→ Navigating to notes")
         case .note(let id):
             // Navigate to specific note
             Debug.log("→ Navigating to note: \(id)")
         case .externalURL(let url):
             // Open external URL
             Debug.log("→ Opening external URL: \(url)")
         }
     }
     */
}
