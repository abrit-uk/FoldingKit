import Foundation

public enum AIProvider: Identifiable, Codable, Sendable, Hashable {
    case genericData(String)

    public var id: String {
        "generic_\(rawValue)"
    }

    public var rawValue: String {
        switch self {
        case let .genericData(key): key
        }
    }

    public var displayName: String { rawValue }

    public init?(rawValue: String) {
        self = .genericData(rawValue)
    }

    public var keychainIdentifier: String {
        "storage_key_\(rawValue)"
    }
}
