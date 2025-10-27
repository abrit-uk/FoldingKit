import Foundation
import Observation

@Observable
public class SettingsManager {
    @MainActor public static let shared = SettingsManager()

    public var sampleFeatureEnabled: Bool

    private let storage = SettingsStorageManager.shared

    private init() {
        sampleFeatureEnabled = storage.getBool(forKey: "sample_feature_enabled", defaultValue: false)
        loadFromStorage()
    }

    public func updateSampleFeature(_ enabled: Bool) {
        sampleFeatureEnabled = enabled
        storage.setBool(enabled, forKey: "sample_feature_enabled")
    }

    public func loadFromStorage() {
        sampleFeatureEnabled = storage.getBool(forKey: "sample_feature_enabled", defaultValue: false)
    }
}
