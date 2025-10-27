import Foundation
import SwiftUI

public enum DarkModePreference: String, CaseIterable {
    case system, light, dark

    public var displayName: String {
        switch self {
        case .system: "System"
        case .light: "Light"
        case .dark: "Dark"
        }
    }

    public var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .light: .light
        case .dark: .dark
        }
    }
}

@MainActor
public class SettingsViewModel: ObservableObject {
    @Published public var darkModePreference: DarkModePreference = .system
    @Published public var sampleFeatureEnabled: Bool = false
    @Published public var hasPrivateData: Bool = false
    @Published public var privateDataInfo: String?

    private let keychain: KeychainManagerProtocol
    private let settingsStorage = SettingsStorageManager.shared
    private let userDefaults = UserDefaults.standard

    private let privateDataKey = "sample_private_data"
    private let darkModeKey = "dark_mode_preference_local"
    private let sampleFeatureKey = "sample_feature_enabled"

    public init(keychain: KeychainManagerProtocol = KeychainManager.shared) {
        self.keychain = keychain

        if ProcessInfo.processInfo.arguments.contains("RESET_STATE") {
            resetAllState()
        }

        loadDarkModePreference()
        loadSampleFeatureState()
        loadPrivateDataState()
    }

    private func loadDarkModePreference() {
        if let localValue = userDefaults.string(forKey: darkModeKey) {
            darkModePreference = DarkModePreference(rawValue: localValue) ?? .system
        } else {
            darkModePreference = .system
        }
    }

    public func setDarkModePreference(_ preference: DarkModePreference) {
        darkModePreference = preference
        userDefaults.set(preference.rawValue, forKey: darkModeKey)
    }

    private func loadSampleFeatureState() {
        sampleFeatureEnabled = settingsStorage.getBool(forKey: sampleFeatureKey, defaultValue: false)
    }

    public func setSampleFeatureEnabled(_ enabled: Bool) {
        sampleFeatureEnabled = enabled
        settingsStorage.setBool(enabled, forKey: sampleFeatureKey)
    }

    private func loadPrivateDataState() {
        updatePrivateDataState()
    }

    private func updatePrivateDataState() {
        hasPrivateData = keychain.hasKey(for: .genericData(privateDataKey))
        privateDataInfo = hasPrivateData ? getPrivateDataInfo() : nil
    }

    private func getPrivateDataInfo() -> String? {
        guard let data = try? keychain.retrieve(for: .genericData(privateDataKey)) else {
            return nil
        }
        return "Stored securely: \(maskPrivateData(data))"
    }

    private func maskPrivateData(_ data: String) -> String {
        data.count <= 3 ? "****\(data)" : "****\(data.suffix(3))"
    }

    public func savePrivateData(_ data: String) {
        do {
            try keychain.store(apiKey: data, for: .genericData(privateDataKey))
            updatePrivateDataState()
        } catch {
            print("Failed to save: \(error)")
        }
    }

    public func deletePrivateData() {
        do {
            try keychain.delete(for: .genericData(privateDataKey))
            updatePrivateDataState()
        } catch {
            print("Failed to delete: \(error)")
        }
    }

    private func resetAllState() {
        print("🧹 RESET_STATE")
        try? keychain.delete(for: .genericData(privateDataKey))
        userDefaults.removeObject(forKey: darkModeKey)
        settingsStorage.removeObject(forKey: sampleFeatureKey)

        let iCloudStore = NSUbiquitousKeyValueStore.default
        for key in iCloudStore.dictionaryRepresentation.keys {
            iCloudStore.removeObject(forKey: key)
        }
        iCloudStore.synchronize()
    }
}
