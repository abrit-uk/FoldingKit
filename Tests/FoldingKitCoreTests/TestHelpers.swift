@testable import FoldingKitCore
import XCTest

final class MockKeychainManager: @preconcurrency KeychainManagerProtocol, @unchecked Sendable {
    private var storage: [String: String] = [:]

    func store(apiKey: String, for provider: AIProvider) throws(KeychainError) {
        storage[provider.keychainIdentifier] = apiKey
    }

    func retrieve(for provider: AIProvider) throws(KeychainError) -> String? {
        storage[provider.keychainIdentifier]
    }

    func delete(for provider: AIProvider) throws(KeychainError) {
        storage.removeValue(forKey: provider.keychainIdentifier)
    }

    func hasKey(for provider: AIProvider) -> Bool {
        storage[provider.keychainIdentifier] != nil
    }

    func clear() {
        storage.removeAll()
    }
}

enum TestHelpers {
    @MainActor
    static func cleanupAllTestData() {
        cleanupUserDefaults()
        cleanupSettings()
        cleanupKeychain()
    }

    @MainActor
    static func cleanupUserDefaults() {
        UserDefaults.standard.removeObject(forKey: "dark_mode_preference_local")
    }

    @MainActor
    static func cleanupSettings() {
        let storage = SettingsStorageManager.shared
        UserDefaults.standard.removeObject(forKey: "dark_mode_preference_local")
        storage.removeObject(forKey: "sample_feature_enabled")
        SettingsManager.shared.loadFromStorage()
    }

    @MainActor
    static func cleanupKeychain() {
        try? KeychainManager.shared.delete(for: .genericData("sample_private_data"))
    }
}
