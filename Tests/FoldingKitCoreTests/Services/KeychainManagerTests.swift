@testable import FoldingKitCore
import XCTest

@MainActor
final class KeychainManagerTests: XCTestCase {
    private var mockKeychain: MockKeychainManager!
    private let testProvider = AIProvider.genericData("test_key")
    private let testData = "test-secret-12345"

    override func setUp() {
        super.setUp()
        mockKeychain = MockKeychainManager()
    }

    override func tearDown() {
        mockKeychain.clear()
        mockKeychain = nil
        super.tearDown()
    }

    func testStoreAndRetrieveData() throws {
        try mockKeychain.store(apiKey: testData, for: testProvider)
        let retrieved = try mockKeychain.retrieve(for: testProvider)

        XCTAssertEqual(retrieved, testData)
        XCTAssertTrue(mockKeychain.hasKey(for: testProvider))
    }

    func testRetrieveNonexistentData() throws {
        let retrieved = try mockKeychain.retrieve(for: testProvider)

        XCTAssertNil(retrieved)
        XCTAssertFalse(mockKeychain.hasKey(for: testProvider))
    }

    func testUpdateData() throws {
        try mockKeychain.store(apiKey: "original", for: testProvider)
        try mockKeychain.store(apiKey: "updated", for: testProvider)

        let retrieved = try mockKeychain.retrieve(for: testProvider)
        XCTAssertEqual(retrieved, "updated")
    }

    func testDeleteData() throws {
        try mockKeychain.store(apiKey: testData, for: testProvider)
        try mockKeychain.delete(for: testProvider)

        XCTAssertFalse(mockKeychain.hasKey(for: testProvider))
        XCTAssertNil(try mockKeychain.retrieve(for: testProvider))
    }

    func testMultipleKeys() throws {
        let provider1 = AIProvider.genericData("key1")
        let provider2 = AIProvider.genericData("key2")

        try mockKeychain.store(apiKey: "data1", for: provider1)
        try mockKeychain.store(apiKey: "data2", for: provider2)

        XCTAssertEqual(try mockKeychain.retrieve(for: provider1), "data1")
        XCTAssertEqual(try mockKeychain.retrieve(for: provider2), "data2")
    }
}
