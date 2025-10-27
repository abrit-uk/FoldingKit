import SwiftUI

#if os(macOS)
    import AppKit
#else
    import UIKit
#endif

public extension Color {
    #if os(macOS)
        static let adaptiveBackground = Color(NSColor.windowBackgroundColor)
        static let adaptiveSecondaryBackground = Color(NSColor.controlBackgroundColor)
    #else
        static let adaptiveBackground = Color(UIColor.systemBackground)
        static let adaptiveSecondaryBackground = Color(UIColor.secondarySystemBackground)
    #endif
}
