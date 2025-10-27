import XCTest

final class BasicAppUITests: iOSUITestCase {
    func testAppLaunches() {
        XCTAssertTrue(app.staticTexts["FoldingKit"].exists)
    }

    func testCanNavigateToSettings() {
        navigateToSettings()
        assertElementExists(app.navigationBars["Settings"])
    }
}
