import SwiftUI

public struct AppNavigationView: View {
    @ObservedObject var settingsViewModel: SettingsViewModel
    @State private var isDrawerOpen = false
    @State private var selectedDestination: DrawerDestination = .home
    @State private var animationTokens: [DrawerDestination: UUID] = [:]

    public init(settingsViewModel: SettingsViewModel) {
        self.settingsViewModel = settingsViewModel
    }

    public var body: some View {
        #if os(iOS)
            DrawerView(isOpen: $isDrawerOpen) {
                mainContent
            } drawer: {
                drawerContent
            }
            .preferredColorScheme(settingsViewModel.darkModePreference.colorScheme)
        #else
            macOSView
        #endif
    }

    private var mainContent: some View {
        Group {
            switch selectedDestination {
            case .home:
                MainView(isDrawerOpen: $isDrawerOpen, settingsViewModel: settingsViewModel)
            case .notes:
                NavigationStack {
                    NotesListView()
                    #if os(iOS)
                        .toolbar {
                            ToolbarItem(placement: .navigationBarLeading) {
                                Button {
                                    withAnimation {
                                        isDrawerOpen.toggle()
                                    }
                                } label: {
                                    Image(systemName: "line.3.horizontal")
                                }
                                .accessibilityIdentifier("hamburger_menu_button")
                            }
                        }
                    #endif
                }
            case .settings:
                NavigationStack {
                    SettingsContentShared(viewModel: settingsViewModel)
                        .navigationTitle("Settings")
                    #if os(iOS)
                        .toolbar {
                            ToolbarItem(placement: .navigationBarLeading) {
                                Button {
                                    withAnimation {
                                        isDrawerOpen.toggle()
                                    }
                                } label: {
                                    Image(systemName: "line.3.horizontal")
                                }
                                .accessibilityIdentifier("hamburger_menu_button")
                            }
                        }
                    #endif
                }
            }
        }
    }

    private var drawerContent: some View {
        VStack(spacing: 0) {
            VStack(spacing: 12) {
                AdaptiveLogoView(height: 60)
                Text("FoldingKit")
                    .font(.headline)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 32)
            .background(Color.accentColor.opacity(0.1))

            VStack(spacing: 0) {
                ForEach(DrawerDestination.allCases, id: \.self) { destination in
                    Button {
                        triggerAnimation(for: destination)
                        selectedDestination = destination
                        withAnimation {
                            isDrawerOpen = false
                        }
                    } label: {
                        HStack {
                            Image(systemName: destination.iconName)
                                .frame(width: 24)
                                .symbolEffect(.bounce, value: animationTokens[destination])
                            Text(destination.title)
                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 16)
                        .background(selectedDestination == destination ? Color.accentColor.opacity(0.1) : Color.clear)
                    }
                    .foregroundColor(selectedDestination == destination ? .accentColor : .primary)
                }
            }
            .padding(.top, 8)

            Spacer()

            VStack(spacing: 8) {
                Text("Version \(AppVersion.version)")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Link("Built by Folding Sky", destination: URL(string: "https://folding-sky.com/")!)
                    .font(.caption)
            }
            .padding(.bottom, 20)
        }
    }

    #if os(macOS)
        private var macOSView: some View {
            NavigationSplitView {
                VStack(spacing: 0) {
                    AdaptiveLogoView(height: 80)
                        .padding(.top, 30)
                        .padding(.bottom, 20)

                    Spacer()

                    VStack(spacing: 4) {
                        ForEach(DrawerDestination.allCases, id: \.self) { destination in
                            NavigationButton(
                                destination: destination,
                                isSelected: selectedDestination == destination,
                                animationToken: animationTokens[destination]
                            ) {
                                triggerAnimation(for: destination)
                                withAnimation(.smooth) {
                                    selectedDestination = destination
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.bottom, 20)
                }
                .frame(width: 220)
            } detail: {
                detailView
                    .frame(minWidth: 700, minHeight: 500)
            }
            .preferredColorScheme(settingsViewModel.darkModePreference.colorScheme)
        }

        @ViewBuilder
        private var detailView: some View {
            switch selectedDestination {
            case .home:
                ScrollView {
                    VStack(spacing: 40) {
                        VStack(spacing: 16) {
                            Text("FoldingKit")
                                .font(.system(size: 48, weight: .bold, design: .rounded))
                                .padding(.top, 60)
                            Text("iOS & macOS Starter Kit")
                                .font(.title)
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

                        VStack(spacing: 12) {
                            Link(
                                "View on GitHub",
                                destination: URL(string: "https://github.com/foldingsky/FoldingKit")!
                            )
                            .font(.body)
                            Link("Built by Folding Sky", destination: URL(string: "https://folding-sky.com/")!)
                                .font(.body)
                                .foregroundColor(.secondary)
                        }
                        .padding(.bottom, 60)
                    }
                }
            case .notes:
                NotesListView()
            case .settings:
                NavigationStack {
                    SettingsContentShared(viewModel: settingsViewModel)
                        .navigationTitle("Settings")
                }
            }
        }
    #endif
}

struct NavigationButton: View {
    let destination: DrawerDestination
    let isSelected: Bool
    let animationToken: UUID?
    let action: () -> Void
    @State private var isHovered = false

    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: destination.iconName)
                    .frame(width: 20)
                    .symbolEffect(.bounce, value: animationToken)
                Text(destination.title)
                    .font(.body)
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                Group {
                    if isSelected {
                        Color.accentColor.opacity(0.15)
                    } else if isHovered {
                        Color.accentColor.opacity(0.08)
                    } else {
                        Color.clear
                    }
                }
            )
            .cornerRadius(8)
        }
        .buttonStyle(.plain)
        .foregroundColor(isSelected ? .accentColor : .primary)
        .onHover { hovering in
            isHovered = hovering
        }
    }
}

extension AppNavigationView {
    private func triggerAnimation(for destination: DrawerDestination) {
        for item in DrawerDestination.allCases {
            if item == destination {
                animationTokens[item] = UUID()
            } else {
                animationTokens[item] = nil
            }
        }
    }
}

#Preview("App Navigation") {
    AppNavigationView(settingsViewModel: SettingsViewModel())
}
