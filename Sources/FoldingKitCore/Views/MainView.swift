import SwiftUI

public struct MainView: View {
    @Binding var isDrawerOpen: Bool
    @ObservedObject var settingsViewModel: SettingsViewModel

    public init(isDrawerOpen: Binding<Bool>, settingsViewModel: SettingsViewModel) {
        _isDrawerOpen = isDrawerOpen
        self.settingsViewModel = settingsViewModel
    }

    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 40) {
                    VStack(spacing: 16) {
                        Text("FoldingKit")
                            .font(.system(size: 44, weight: .bold, design: .rounded))
                            .padding(.top, 40)
                        Text("iOS & macOS Starter Kit")
                            .font(.title2)
                            .foregroundColor(.secondary)
                    }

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
                    .padding(.horizontal)

                    VStack(spacing: 16) {
                        Text("See Storage Patterns in Action")
                            .font(.headline)

                        NavigationLink {
                            SettingsView()
                        } label: {
                            Label("Explore Settings", systemImage: "gear")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.accentColor)
                                .cornerRadius(12)
                        }
                        .padding(.horizontal)

                        Text("4 storage patterns: UserDefaults, iCloud KV, Keychain, SwiftData")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    VStack(spacing: 12) {
                        Link("View on GitHub", destination: URL(string: "https://github.com/foldingsky/FoldingKit")!)
                        Link("Built by Folding Sky", destination: URL(string: "https://folding-sky.com/")!)
                    }
                    .padding(.bottom, 40)
                }
            }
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
