import SwiftUI

public struct MainView: View {
    @Binding var isDrawerOpen: Bool
    @ObservedObject var settingsViewModel: SettingsViewModel
    var onNavigateToSettings: (() -> Void)?

    public init(
        isDrawerOpen: Binding<Bool>,
        settingsViewModel: SettingsViewModel,
        onNavigateToSettings: (() -> Void)? = nil
    ) {
        _isDrawerOpen = isDrawerOpen
        self.settingsViewModel = settingsViewModel
        self.onNavigateToSettings = onNavigateToSettings
    }

    public var body: some View {
        NavigationStack {
            HomeContentView(onNavigateToSettings: onNavigateToSettings)
            #if os(iOS)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                isDrawerOpen.toggle()
                            }
                        } label: {
                            Image(systemName: "line.3.horizontal")
                        }
                        .accessibilityIdentifier("hamburger_menu_button")
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
            #endif
        }
    }
}

struct HomeContentView: View {
    var onNavigateToSettings: (() -> Void)?

    var body: some View {
        ScrollView {
            VStack(spacing: 40) {
                VStack(spacing: 16) {
                    Text("FoldingKit")
                        .font(.system(size: 44, weight: .bold, design: .rounded))
                        .padding(.top, 40)
                    Text("iOS & macOS Starter Kit")
                        .font(.title2)
                        .foregroundColor(.secondary)

                    Text(
                        "An open source starter kit designed for vibecoders using Cursor or other AI tools to rapidly build iOS and macOS apps, as well as seasoned developers seeking best practices for bootstrapping a fresh project."
                    )
                    .font(.body)
                    .foregroundColor(.secondary)
                    .padding(.top, 8)
                }
                .frame(maxWidth: .infinity, alignment: .center)

                VStack(alignment: .leading, spacing: 24) {
                    FeatureRow(
                        icon: "swift",
                        title: "Swift 6 Concurrency",
                        description: "Strict concurrency patterns"
                    )
                    FeatureRow(
                        icon: "iphone.and.arrow.forward",
                        title: "Cross-Platform",
                        description: "iOS, iPadOS, macOS"
                    )
                    FeatureRow(
                        icon: "externaldrive.fill.badge.icloud",
                        title: "Modern Data Persistence",
                        description: "SwiftData with iCloud sync"
                    )
                    FeatureRow(
                        icon: "icloud.fill",
                        title: "iCloud Storage Patterns",
                        description: "Settings, keychain, documents"
                    )
                    FeatureRow(
                        icon: "app.badge.fill",
                        title: "App Services Ready",
                        description: "Push, background tasks, deep links"
                    )
                    FeatureRow(
                        icon: "shippingbox.fill",
                        title: "Swift Package Manager",
                        description: "Clean architecture"
                    )
                    FeatureRow(icon: "checklist", title: "Testing", description: "Unit and UI tests")
                    FeatureRow(
                        icon: "hammer.fill",
                        title: "Development Tooling",
                        description: "SwiftLint, SwiftFormat"
                    )
                }

                VStack(spacing: 16) {
                    Text("See Storage Patterns in Action")
                        .font(.headline)

                    HStack(spacing: 12) {
                        Button {
                            onNavigateToSettings?()
                        } label: {
                            Label("Explore Settings", systemImage: "gear")
                        }
                        .buttonStyle(.borderedProminent)

                        Link(destination: URL(string: "https://github.com/foldingsky/FoldingKit")!) {
                            Label("View on GitHub", systemImage: "arrow.up.forward.square")
                        }
                        .buttonStyle(.bordered)
                    }

                    Text("4 storage patterns: UserDefaults, iCloud KV, Keychain, SwiftData")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                VStack(spacing: 12) {
                    Link("Built by Folding Sky", destination: URL(string: "https://folding-sky.com/")!)
                }
                .padding(.bottom, 40)
            }
            .frame(maxWidth: 800)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 32)
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(.accentColor)
                .frame(width: 32)

            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.headline)
                Text(description).font(.subheadline).foregroundColor(.secondary)
            }
        }
    }
}

#Preview("Main View") {
    MainView(
        isDrawerOpen: .constant(false),
        settingsViewModel: SettingsViewModel()
    )
}

#Preview("Main View - Drawer Open") {
    MainView(
        isDrawerOpen: .constant(true),
        settingsViewModel: SettingsViewModel()
    )
}
