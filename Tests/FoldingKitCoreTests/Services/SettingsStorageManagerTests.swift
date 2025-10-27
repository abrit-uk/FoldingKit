@testable import FoldingKitCore
import XCTest

@MainActor
final class SettingsStorageManagerTests: XCTestCase {
    var storage: SettingsStorageManager!
    let testKey = "test_key"

    override func setUp() {
        super.setUp()
        storage = SettingsStorageManager.shared
        UserDefaults.standard.removeObject(forKey: testKey)
    }

    override func tearDown() {
        UserDefaults.standard.removeObject(forKey: testKey)
        super.tearDown()
    }

    func testSetAndGetString() {
        storage.setString("value", forKey: testKey)
        XCTAssertEqual(storage.getString(forKey: testKey), "value")
    }

    func testSetAndGetBool() {
        storage.setBool(true, forKey: testKey)
        XCTAssertTrue(storage.getBool(forKey: testKey, defaultValue: false))
    }

    func testRemoveObject() {
        storage.setString("value", forKey: testKey)
        storage.removeObject(forKey: testKey)
        XCTAssertNil(storage.getString(forKey: testKey))
    }

    func testSampleFeatureStorage() {
        storage.setBool(true, forKey: "sample_feature_enabled")
        XCTAssertTrue(storage.getBool(forKey: "sample_feature_enabled", defaultValue: false))
    }
}
