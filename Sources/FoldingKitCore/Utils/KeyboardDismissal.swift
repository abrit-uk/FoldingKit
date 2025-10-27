import SwiftUI

public extension View {
    func dismissKeyboardOnScroll() -> some View {
        #if os(iOS)
            scrollDismissesKeyboard(.interactively)
        #else
            self
        #endif
    }
}
