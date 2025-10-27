@testable import FoldingKitCore
import XCTest

@MainActor
final class SettingsViewModelTests: XCTestCase {
    var viewModel: SettingsViewModel!
    var mockKeychain: MockKeychainManager!

    override func setUp() async throws {
        try await super.setUp()
        TestHelpers.cleanupAllTestData()
        mockKeychain = MockKeychainManager()
        viewModel = SettingsViewModel(keychain: mockKeychain)
    }

    override func tearDown() async throws {
        TestHelpers.cleanupAllTestData()
        mockKeychain.clear()
        viewModel = nil
        mockKeychain = nil
        try await super.tearDown()
    }

    func testDarkModePreferenceDefaultsToSystem() {
        XCTAssertEqual(viewModel.darkModePreference, .system)
    }

    func testSetDarkModePreference() {
        viewModel.setDarkModePreference(.dark)
        XCTAssertEqual(viewModel.darkModePreference, .dark)
    }

    func testDarkModePreferencePersists() {
        viewModel.setDarkModePreference(.dark)
        let newViewModel = SettingsViewModel(keychain: mockKeychain)
        XCTAssertEqual(newViewModel.darkModePreference, .dark)
    }

    func testSampleFeatureDefaultsToFalse() {
        XCTAssertFalse(viewModel.sampleFeatureEnabled)
    }

    func testSetSampleFeatureEnabled() {
        viewModel.setSampleFeatureEnabled(true)
        XCTAssertTrue(viewModel.sampleFeatureEnabled)
    }

    func testSampleFeaturePersists() {
        viewModel.setSampleFeatureEnabled(true)
        let newViewModel = SettingsViewModel(keychain: mockKeychain)
        XCTAssertTrue(newViewModel.sampleFeatureEnabled)
    }

    func testPrivateDataInitiallyEmpty() {
        XCTAssertFalse(viewModel.hasPrivateData)
        XCTAssertNil(viewModel.privateDataInfo)
    }

    func testSavePrivateData() {
        viewModel.savePrivateData("secret-123")

        XCTAssertTrue(viewModel.hasPrivateData)
        XCTAssertTrue(viewModel.privateDataInfo?.contains("****123") ?? false)
    }

    func testDeletePrivateData() {
        viewModel.savePrivateData("test")
        viewModel.deletePrivateData()

        XCTAssertFalse(viewModel.hasPrivateData)
        XCTAssertNil(viewModel.privateDataInfo)
    }

    func testPrivateDataPersists() {
        viewModel.savePrivateData("secret-xyz")
        let newViewModel = SettingsViewModel(keychain: mockKeychain)

        XCTAssertTrue(newViewModel.hasPrivateData)
        XCTAssertTrue(newViewModel.privateDataInfo?.contains("****xyz") ?? false)
    }
}
