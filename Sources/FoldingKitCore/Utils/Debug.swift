import Foundation

public enum Debug {
    public static var isEnabled: Bool {
        #if DEBUG
            return true
        #else
            return false
        #endif
    }

    public static func log(_ message: String) {
        guard isEnabled else { return }
        print("🐛 \(message)")
    }

    public static func log(_ emoji: String, _ message: String) {
        guard isEnabled else { return }
        print("\(emoji) \(message)")
    }
}
