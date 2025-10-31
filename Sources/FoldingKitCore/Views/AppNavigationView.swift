import SwiftUI

public struct AppNavigationView: View {
    @ObservedObject private var settingsViewModel: SettingsViewModel

    public init(settingsViewModel: SettingsViewModel) {
        self.settingsViewModel = settingsViewModel
    }

    public var body: some View {
        #if os(iOS)
            IOSNavigationView(settingsViewModel: settingsViewModel)
                .preferredColorScheme(settingsViewModel.darkModePreference.colorScheme)
        #else
            MacOSNavigationView(settingsViewModel: settingsViewModel)
                .preferredColorScheme(settingsViewModel.darkModePreference.colorScheme)
        #endif
    }
}

struct SidebarContentView: View {
    @Binding var selectedDestination: DrawerDestination
    @Binding var animationTokens: [DrawerDestination: UUID]
    let onSelectDestination: (DrawerDestination) -> Void

    var body: some View {
        VStack(spacing: 0) {
            #if os(macOS)
                AdaptiveLogoView(height: 80)
                    .padding(.top, 30)
                    .padding(.bottom, 20)
            #else
                VStack(spacing: 12) {
                    AdaptiveLogoView(height: 60)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 32)
                .background(Color.accentColor.opacity(0.1))
            #endif

            Spacer()

            VStack(spacing: 4) {
                ForEach(DrawerDestination.allCases, id: \.self) { destination in
                    SidebarButton(
                        destination: destination,
                        isSelected: selectedDestination == destination,
                        animationToken: animationTokens[destination]
                    ) {
                        triggerAnimation(for: destination)
                        onSelectDestination(destination)
                    }
                }
            }
            .padding(.horizontal, 12)
            .padding(.bottom, 20)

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

    private func triggerAnimation(for destination: DrawerDestination) {
        animationTokens = [destination: UUID()]
    }
}

@MainActor
struct DetailView: View {
    @Binding var selectedDestination: DrawerDestination
    @ObservedObject var settingsViewModel: SettingsViewModel
    #if os(iOS)
        @Binding var isDrawerOpen: Bool
    #endif

    var body: some View {
        switch selectedDestination {
        case .home:
            #if os(macOS)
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
            #else
                MainView(isDrawerOpen: $isDrawerOpen, settingsViewModel: settingsViewModel)
            #endif
        case .notes:
            NotesListView()
        case .settings:
            SettingsContentShared(viewModel: settingsViewModel)
        }
    }
}

private struct IOSNavigationView: View {
    @ObservedObject var settingsViewModel: SettingsViewModel
    @State private var isDrawerOpen = false
    @State private var selectedDestination: DrawerDestination = .home

    var body: some View {
        ZStack {
            MainContentArea(
                isDrawerOpen: $isDrawerOpen,
                selectedDestination: $selectedDestination,
                settingsViewModel: settingsViewModel
            )

            DrawerOverlay(
                selectedDestination: $selectedDestination,
                onSelectDestination: { destination in handleDestinationChange(destination) },
                isDrawerOpen: $isDrawerOpen
            )
        }
        .gesture(
            DragGesture(minimumDistance: 20)
                .onEnded { value in
                    if abs(value.translation.height) < 100 {
                        if value.translation.width > 50, !isDrawerOpen, value.startLocation.x < 50 {
                            withAnimation(.easeInOut(duration: 0.3)) { isDrawerOpen = true }
                        }
                    }
                }
        )
    }

    private func handleDestinationChange(_ destination: DrawerDestination) {
        selectedDestination = destination
        withAnimation(.easeInOut(duration: 0.3)) {
            isDrawerOpen = false
        }
    }
}

@MainActor
private struct MainContentArea: View {
    @Binding var isDrawerOpen: Bool
    @Binding var selectedDestination: DrawerDestination
    @ObservedObject var settingsViewModel: SettingsViewModel
    private let drawerWidth: CGFloat = 280

    var body: some View {
        Group {
            #if os(iOS)
                switch selectedDestination {
                case .home:
                    DetailView(
                        selectedDestination: $selectedDestination,
                        settingsViewModel: settingsViewModel,
                        isDrawerOpen: $isDrawerOpen
                    )
                    .toolbar { hamburgerButton }
                case .notes:
                    NavigationStack {
                        DetailView(
                            selectedDestination: $selectedDestination,
                            settingsViewModel: settingsViewModel,
                            isDrawerOpen: $isDrawerOpen
                        )
                        .inlineNavBar(title: "Notes", isDrawerOpen: $isDrawerOpen)
                    }
                case .settings:
                    NavigationStack {
                        DetailView(
                            selectedDestination: $selectedDestination,
                            settingsViewModel: settingsViewModel,
                            isDrawerOpen: $isDrawerOpen
                        )
                        .inlineNavBar(title: "Settings", isDrawerOpen: $isDrawerOpen)
                    }
                }
            #else
                DetailView(selectedDestination: $selectedDestination, settingsViewModel: settingsViewModel)
            #endif
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        #if os(iOS)
            .background(Color(.systemBackground))
        #else
            .background(Color(nsColor: .windowBackgroundColor))
        #endif
            .offset(x: isDrawerOpen ? drawerWidth : 0)
            .disabled(isDrawerOpen)
    }

    #if os(iOS)
        private var hamburgerButton: some ToolbarContent {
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
    #endif
}

private struct DrawerOverlay: View {
    @Binding var selectedDestination: DrawerDestination
    let onSelectDestination: (DrawerDestination) -> Void
    @Binding var isDrawerOpen: Bool
    @State private var animationTokens: [DrawerDestination: UUID] = [:]

    private let drawerWidth: CGFloat = 280

    var body: some View {
        ZStack(alignment: .leading) {
            Color.black
                .opacity(isDrawerOpen ? 0.3 : 0)
                .ignoresSafeArea()
                .onTapGesture {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        isDrawerOpen = false
                    }
                }
                .allowsHitTesting(isDrawerOpen)

            SidebarContentView(
                selectedDestination: $selectedDestination,
                animationTokens: $animationTokens,
                onSelectDestination: onSelectDestination
            )
            .frame(width: drawerWidth)
            .background(.background)
            .offset(x: isDrawerOpen ? 0 : -drawerWidth)
            .shadow(color: .black.opacity(0.2), radius: 8, x: 2, y: 0)
            .gesture(
                DragGesture(minimumDistance: 20)
                    .onEnded { value in
                        if abs(value.translation.height) < 100 {
                            if value.translation.width < -50, isDrawerOpen {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    isDrawerOpen = false
                                }
                            }
                        }
                    }
            )
        }
        .animation(.easeInOut(duration: 0.3), value: isDrawerOpen)
    }
}

private struct MacOSNavigationView: View {
    @ObservedObject var settingsViewModel: SettingsViewModel
    @State private var selectedDestination: DrawerDestination = .home
    @State private var animationTokens: [DrawerDestination: UUID] = [:]

    var body: some View {
        NavigationSplitView {
            SidebarContentView(
                selectedDestination: $selectedDestination,
                animationTokens: $animationTokens,
                onSelectDestination: { destination in
                    withAnimation(.smooth) {
                        selectedDestination = destination
                    }
                }
            )
            .frame(width: 220)
        } detail: {
            #if os(iOS)
                DetailView(
                    selectedDestination: $selectedDestination,
                    settingsViewModel: settingsViewModel,
                    isDrawerOpen: .constant(false)
                )
            #else
                DetailView(selectedDestination: $selectedDestination, settingsViewModel: settingsViewModel)
            #endif
        }
    }

    private func triggerAnimation(for destination: DrawerDestination) {
        animationTokens = [destination: UUID()]
    }
}

private struct SidebarButton: View {
    let destination: DrawerDestination
    let isSelected: Bool
    let animationToken: UUID?
    let action: () -> Void
    @State private var isHovering = false

    private var iconWidth: CGFloat {
        #if os(macOS)
            20
        #else
            24
        #endif
    }

    private var horizontalPadding: CGFloat {
        #if os(macOS)
            16
        #else
            20
        #endif
    }

    private var verticalPadding: CGFloat {
        #if os(macOS)
            10
        #else
            16
        #endif
    }

    private var selectedOpacity: Double {
        #if os(macOS)
            0.15
        #else
            0.1
        #endif
    }

    private var backgroundColor: Color {
        if isSelected {
            Color.accentColor.opacity(selectedOpacity)
        } else if isHovering {
            Color.accentColor.opacity(0.08)
        } else {
            Color.clear
        }
    }

    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: destination.iconName)
                    .frame(width: iconWidth)
                    .symbolEffect(.bounce, value: animationToken)
                Text(destination.title)
                #if os(macOS)
                    .font(.body)
                #endif
                Spacer()
            }
            .padding(.horizontal, horizontalPadding)
            .padding(.vertical, verticalPadding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(backgroundColor)
            .cornerRadius(8)
        }
        .buttonStyle(.plain)
        .foregroundColor(isSelected ? .accentColor : .primary)
        #if os(macOS)
            .onHover { isHovering = $0 }
        #endif
    }
}

public enum DrawerDestination: String, CaseIterable {
    case home, notes, settings

    public var title: String {
        switch self {
        case .home: String(localized: "Home", bundle: .module)
        case .notes: String(localized: "Notes", bundle: .module)
        case .settings: String(localized: "Settings", bundle: .module)
        }
    }

    public var iconName: String {
        switch self {
        case .home: "house.fill"
        case .notes: "note.text"
        case .settings: "gear"
        }
    }
}

#Preview("App Navigation") {
    let settingsViewModel = SettingsViewModel()
    return AppNavigationView(settingsViewModel: settingsViewModel)
        .preferredColorScheme(settingsViewModel.darkModePreference.colorScheme)
}
