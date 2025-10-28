import XCTest

class iOSUITestCase: XCTestCase {
    var app: XCUIApplication!
    let defaultTimeout: TimeInterval = 2.0

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    override func tearDownWithError() throws {
        app = nil
    }

    func navigateToSettings() {
        let menuButton = app.buttons["hamburger_menu_button"]
        if menuButton.waitForExistence(timeout: defaultTimeout) {
            menuButton.tap()
        }

        let settingsButton = app.buttons["Settings"]
        XCTAssertTrue(settingsButton.waitForExistence(timeout: defaultTimeout))
        settingsButton.tap()
    }

    func assertElementExists(
        _ element: XCUIElement,
        timeout: TimeInterval? = nil,
        file: StaticString = #file,
        line: UInt = #line
    ) {
        XCTAssertTrue(
            element.waitForExistence(timeout: timeout ?? defaultTimeout),
            "Element not found",
            file: file,
            line: line
        )
    }
}
