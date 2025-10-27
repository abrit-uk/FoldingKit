import SwiftUI

public struct FoldingKitCore {
    public init() {}

    @MainActor
    public static func settingsView() -> some View {
        SettingsView()
    }

    @MainActor
    public static func mainNavigationView(settingsViewModel: SettingsViewModel) -> some View {
        AppNavigationView(settingsViewModel: settingsViewModel)
    }
}
