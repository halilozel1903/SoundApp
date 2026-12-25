import XCTest

final class PlayerTests: AppTestCase {
    func testPlaysPausesAndResets() throws {
        let play = app.buttons["Play"]
        waitFor(play)
        waitFor(app.staticTexts["0:19"]) // the length of the sound
        play.tap()
        waitFor(app.staticTexts["0:03"])
        try screenshot("playing")

        app.buttons["Pause"].tap()
        waitFor(play)
        app.buttons["Reset"].tap()
        waitFor(app.staticTexts["0:00"])
        try screenshot("stopped")
    }
}
