import SwiftUI

public struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()

    public init() {}

    public var body: some View {
        NavigationView {
            SettingsContentShared(viewModel: viewModel)
                .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}
