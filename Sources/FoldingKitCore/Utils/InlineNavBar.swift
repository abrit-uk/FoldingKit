import SwiftUI

#if os(iOS)
    struct InlineNavBar: ViewModifier {
        let title: String
        @Binding var isDrawerOpen: Bool

        func body(content: Content) -> some View {
            content
                .navigationTitle(title)
                .toolbarTitleDisplayMode(.inline)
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
        }
    }
#endif

extension View {
    #if os(iOS)
        func inlineNavBar(title: String, isDrawerOpen: Binding<Bool>) -> some View {
            modifier(InlineNavBar(title: title, isDrawerOpen: isDrawerOpen))
        }
    #endif
}
