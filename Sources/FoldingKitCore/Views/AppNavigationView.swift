import SwiftUI

public struct AppNavigationView: View {
    @ObservedObject var settingsViewModel: SettingsViewModel
    @State private var isDrawerOpen = false
    @State private var selectedDestination: DrawerDestination = .home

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
                        selectedDestination = destination
                        withAnimation {
                            isDrawerOpen = false
                        }
                    } label: {
                        HStack {
                            Image(systemName: destination.iconName)
                                .frame(width: 24)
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
                Text("Starter Kit")
                    .font(.caption2)
                    .foregroundColor(.secondary)
                Text("Version \(AppVersion.version)")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .padding(.bottom, 20)
        }
    }

    #if os(macOS)
        private var macOSView: some View {
            NavigationSplitView {
                VStack(spacing: 0) {
                    VStack(spacing: 12) {
                        AdaptiveLogoView(height: 60)
                            .padding(.top, 20)

                        Text("FoldingKit")
                            .font(.title2)
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)

                    Spacer()

                    List(selection: $selectedDestination) {
                        ForEach(DrawerDestination.allCases, id: \.self) { destination in
                            NavigationLink(value: destination) {
                                Label(destination.title, systemImage: destination.iconName)
                            }
                        }
                    }
                    .listStyle(.sidebar)
                }
            } detail: {
                detailView
                    .frame(minWidth: 600, minHeight: 400)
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
                            AdaptiveLogoView(height: 100)
                                .padding(.top, 40)
                            Text("FoldingKit")
                                .font(.system(size: 44, weight: .bold, design: .rounded))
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
                                icon: "icloud.fill",
                                title: "iCloud Sync",
                                description: "Documents, settings, keychain"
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
                            Link("GitHub", destination: URL(string: "https://github.com/foldingsky/FoldingKit")!)
                            Text("Built with ❤️ by Folding Sky")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .padding(.bottom, 40)
                    }
                }
            case .settings:
                NavigationStack {
                    SettingsContentShared(viewModel: settingsViewModel)
                        .navigationTitle("Settings")
                }
            }
        }
    #endif
}
