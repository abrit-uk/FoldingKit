import SwiftUI

public struct DrawerView: View {
    @Binding var isOpen: Bool
    let content: () -> AnyView
    let drawer: () -> AnyView

    private let drawerWidth: CGFloat = 280

    public init(
        isOpen: Binding<Bool>,
        @ViewBuilder content: @escaping () -> some View,
        @ViewBuilder drawer: @escaping () -> some View
    ) {
        _isOpen = isOpen
        self.content = { AnyView(content()) }
        self.drawer = { AnyView(drawer()) }
    }

    public var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                drawer()
                    .frame(width: drawerWidth, height: geometry.size.height)
                    .background(.background)

                ZStack(alignment: .leading) {
                    content()
                        .frame(width: geometry.size.width, height: geometry.size.height)

                    if isOpen {
                        Color.black.opacity(0.3)
                            .ignoresSafeArea()
                            .contentShape(Rectangle())
                            .onTapGesture {
                                withAnimation {
                                    isOpen = false
                                }
                            }
                    }
                }
                .offset(x: isOpen ? drawerWidth : 0)
            }
            .gesture(
                DragGesture(minimumDistance: 20)
                    .onEnded { value in
                        if abs(value.translation.height) < 100 {
                            if value.translation.width > 50, !isOpen, value.startLocation.x < 50 {
                                withAnimation { isOpen = true }
                            } else if value.translation.width < -50, isOpen {
                                withAnimation { isOpen = false }
                            }
                        }
                    }
            )
        }
        .animation(.easeInOut(duration: 0.3), value: isOpen)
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

#Preview("Drawer - Closed") {
    DrawerView(isOpen: .constant(false)) {
        ZStack {
            Color.blue.opacity(0.2)
            Text("Main Content")
                .font(.largeTitle)
        }
    } drawer: {
        VStack(alignment: .leading, spacing: 20) {
            Text("Drawer Menu")
                .font(.title2)
                .padding()
            ForEach(DrawerDestination.allCases, id: \.self) { dest in
                HStack {
                    Image(systemName: dest.iconName)
                    Text(dest.title)
                    Spacer()
                }
                .padding()
            }
            Spacer()
        }
    }
}

#Preview("Drawer - Open") {
    DrawerView(isOpen: .constant(true)) {
        ZStack {
            Color.blue.opacity(0.2)
            Text("Main Content")
                .font(.largeTitle)
        }
    } drawer: {
        VStack(alignment: .leading, spacing: 20) {
            Text("Drawer Menu")
                .font(.title2)
                .padding()
            ForEach(DrawerDestination.allCases, id: \.self) { dest in
                HStack {
                    Image(systemName: dest.iconName)
                    Text(dest.title)
                    Spacer()
                }
                .padding()
            }
            Spacer()
        }
    }
}
