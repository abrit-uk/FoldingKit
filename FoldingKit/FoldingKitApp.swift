import FoldingKitCore
import SwiftUI
#if os(macOS)
    import AppKit
#endif

@main
struct FoldingKitApp: App {
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var settingsViewModel = SettingsViewModel()
    @AppStorage("stayOnTop") private var stayOnTop = false

    var body: some Scene {
        WindowGroup {
            FoldingKitCore.mainNavigationView(settingsViewModel: settingsViewModel)
            #if os(macOS)
                .task(id: stayOnTop) {
                    await updateWindowLevel()
                }
            #endif
        }
        #if os(macOS)
        .commands {
            CommandGroup(after: .windowArrangement) {
                Toggle("Stay on Top", isOn: $stayOnTop)
                    .keyboardShortcut("t", modifiers: [.command, .option])
            }
        }
        #endif
    }

    #if os(macOS)
        @MainActor
        private func updateWindowLevel() async {
            guard let window = NSApplication.shared.windows
                .first(where: { $0.isVisible && ($0.isKeyWindow || $0.isMainWindow) })
            else { return }
            window.level = stayOnTop ? .floating : .normal
        }
    #endif
}
