@testable import FoldingKitCore
import XCTest

@MainActor
final class SettingsManagerTests: XCTestCase {
    var settingsManager: SettingsManager!
    var settingsStorage: SettingsStorageManager!

    override func setUp() {
        super.setUp()
        settingsStorage = SettingsStorageManager.shared
        settingsManager = SettingsManager.shared
        TestHelpers.cleanupSettings()
    }

    override func tearDown() {
        TestHelpers.cleanupSettings()
        super.tearDown()
    }

    func testInitialDefaultValues() {
        XCTAssertFalse(settingsManager.sampleFeatureEnabled)
    }

    func testUpdateSampleFeature() {
        settingsManager.updateSampleFeature(true)

        XCTAssertTrue(settingsManager.sampleFeatureEnabled)
        XCTAssertTrue(settingsStorage.getBool(forKey: "sample_feature_enabled", defaultValue: false))
    }

    func testSampleFeaturePersistsAcrossReload() {
        settingsManager.updateSampleFeature(true)
        settingsManager.loadFromStorage()

        XCTAssertTrue(settingsManager.sampleFeatureEnabled)
    }
}
