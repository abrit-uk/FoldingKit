import Foundation
import Security

public protocol KeychainManagerProtocol {
    func store(apiKey: String, for provider: AIProvider) throws(KeychainError)
    func retrieve(for provider: AIProvider) throws(KeychainError) -> String?
    func delete(for provider: AIProvider) throws(KeychainError)
    func hasKey(for provider: AIProvider) -> Bool
}

public class KeychainManager: KeychainManagerProtocol {
    public nonisolated(unsafe) static let shared: KeychainManagerProtocol = KeychainManager()

    private init() {}

    public func store(apiKey: String, for provider: AIProvider) throws(KeychainError) {
        let data = apiKey.data(using: .utf8)!

        let deleteQuery = keychainQuery(for: provider)
        SecItemDelete(deleteQuery as CFDictionary)

        var newQuery = keychainQuery(for: provider)
        newQuery[kSecValueData] = data
        newQuery[kSecAttrSynchronizable] = true

        let status = SecItemAdd(newQuery as CFDictionary, nil)

        guard status == errSecSuccess else {
            throw KeychainError.storeFailed(status)
        }
    }

    public func retrieve(for provider: AIProvider) throws(KeychainError) -> String? {
        var query = keychainQuery(for: provider)
        query[kSecReturnData] = true
        query[kSecAttrSynchronizable] = kSecAttrSynchronizableAny

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        if status == errSecItemNotFound {
            return nil
        }

        guard status == errSecSuccess else {
            throw KeychainError.retrieveFailed(status)
        }

        guard let data = result as? Data,
              let apiKey = String(data: data, encoding: .utf8) else {
            throw KeychainError.invalidData
        }

        return apiKey
    }

    public func delete(for provider: AIProvider) throws(KeychainError) {
        var query = keychainQuery(for: provider)
        query[kSecAttrSynchronizable] = kSecAttrSynchronizableAny

        let status = SecItemDelete(query as CFDictionary)

        if status != errSecSuccess, status != errSecItemNotFound {
            throw KeychainError.deleteFailed(status)
        }
    }

    public func hasKey(for provider: AIProvider) -> Bool {
        var query = keychainQuery(for: provider)
        query[kSecAttrSynchronizable] = kSecAttrSynchronizableAny

        let status = SecItemCopyMatching(query as CFDictionary, nil)
        return status == errSecSuccess
    }

    private func keychainQuery(for provider: AIProvider) -> [CFString: Any] {
        [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: provider.keychainIdentifier,
            kSecAttrService: "com.foldingsky.foldingkit"
        ]
    }
}

public enum KeychainError: Error, Sendable {
    case storeFailed(OSStatus)
    case retrieveFailed(OSStatus)
    case deleteFailed(OSStatus)
    case invalidData

    public var errorDescription: String? {
        switch self {
        case let .storeFailed(status):
            "Failed to store in keychain: \(status)"
        case let .retrieveFailed(status):
            "Failed to retrieve from keychain: \(status)"
        case let .deleteFailed(status):
            "Failed to delete from keychain: \(status)"
        case .invalidData:
            "Invalid data format in keychain"
        }
    }
}
