import XCTest

class MacOSUITestCase: XCTestCase {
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
        let settingsButton = app.buttons["Settings"]
        XCTAssertTrue(settingsButton.waitForExistence(timeout: defaultTimeout))
        settingsButton.click()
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
