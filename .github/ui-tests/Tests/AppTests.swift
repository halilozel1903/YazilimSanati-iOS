import XCTest

@MainActor
final class AppTests: XCTestCase {
    override func setUp() async throws {
        continueAfterFailure = false
    }

    func testCocoaPods() throws {
        try checkLoadingIndicator(of: "CocoaPodsKullanimi", screenshot: "cocoapods")
    }

    func testCarthage() throws {
        try checkLoadingIndicator(of: "CarthageKullanimi", screenshot: "carthage")
    }

    func testBrowserOpensAndCloses() throws {
        let app = launch("SFSafariViewController")
        let button = app.buttons["Open apple.com"]
        XCTAssertTrue(button.waitForExistence(timeout: 15))
        try saveScreenshot("start")
        button.tap()
        XCTAssertTrue(app.webViews.firstMatch.waitForExistence(timeout: 30))
        // The page is loaded when its text is there.
        XCTAssertTrue(app.webViews.firstMatch.staticTexts.firstMatch.waitForExistence(timeout: 60))
        sleep(10)
        try saveScreenshot("safari")
    }

    private func launch(_ name: String) -> XCUIApplication {
        let app = XCUIApplication(bundleIdentifier: "com.halil.ozel.\(name)")
        app.launch()
        return app
    }

    private func checkLoadingIndicator(of name: String, screenshot: String) throws {
        // The first start on a new simulator can take longer than the indicator is there.
        launch(name).terminate()
        let app = launch(name)
        let label = app.staticTexts["Loading"]
        XCTAssertTrue(label.waitForExistence(timeout: 15))
        try saveScreenshot(screenshot)
        XCTAssertTrue(label.waitForNonExistence(timeout: 15))
    }

    private func saveScreenshot(_ name: String) throws {
        guard let folder = ProcessInfo.processInfo.environment["SCREENSHOTS"] else { return }
        let url = URL(fileURLWithPath: folder).appendingPathComponent("\(name).png")
        try XCUIScreen.main.screenshot().pngRepresentation.write(to: url)
    }
}
