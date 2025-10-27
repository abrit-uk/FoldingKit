import XCTest

final class MacOSBasicAppUITests: MacOSUITestCase {
    func testAppLaunches() {
        XCTAssertTrue(app.staticTexts["FoldingKit"].exists)
    }

    func testSidebarNavigationExists() {
        assertElementExists(app.buttons["Home"])
        XCTAssertTrue(app.buttons["Settings"].exists)
    }

    func testCanNavigateToSettings() {
        navigateToSettings()
        assertElementExists(app.staticTexts["Appearance (saving locally)"])
    }
}
