@testable import FoldingKitCore
import XCTest

@MainActor
final class FoldingKitCoreTests: XCTestCase {
    func testFoldingKitCoreInitialization() {
        let core = FoldingKitCore()
        XCTAssertNotNil(core)
    }

    func testAIProviderCodableCompliance() {
        let provider = AIProvider.genericData("test_key")

        if let data = try? JSONEncoder().encode(provider),
           let decoded = try? JSONDecoder().decode(AIProvider.self, from: data) {
            XCTAssertEqual(provider, decoded)
        } else {
            XCTFail("AIProvider should be Codable")
        }
    }

    func testAIProviderKeychainIdentifier() {
        let provider = AIProvider.genericData("my_secret")
        XCTAssertEqual(provider.keychainIdentifier, "storage_key_my_secret")
    }
}
