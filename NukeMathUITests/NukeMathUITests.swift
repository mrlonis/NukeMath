//
//  NukeMathUITests.swift
//  NukeMathUITests
//
//  Created by Matthew Lonis on 12/15/26.
//

import Testing
import XCUIAutomation

// Serialized, and each test terminates its app before the next one launches: otherwise the
// first test's cleanup can end the app the second test just launched.
@MainActor
@Suite(.serialized)
struct NukeMathUITests {
    @Test func firstLaunchSetupThenConvert() throws {
        let app = try launchFreshAndSave950Watts()
        defer { app.terminate() }

        // The box says 4:00 at 1100 W.
        app.buttons["boxWatts-1100"].tap()
        setBoxTime(in: app, minutes: "4 minutes", seconds: "0 seconds")

        // The card shows 4:38. XCUITest only sees accessibility text, which reads it in words.
        #expect(result(in: app).wait(for: \.label, toEqual: "Cook for 4 minutes 38 seconds", timeout: 5))
    }

    @Test func otherBoxWattage() throws {
        let app = try launchFreshAndSave950Watts()
        defer { app.terminate() }

        // Other starts from the selected chip, 1100 W. Five steps down is 850 W.
        app.buttons["boxWatts-other"].tap()
        let save = app.buttons["otherWattageSaveButton"]
        try #require(save.waitForExistence(timeout: 5), "Other should open the wattage sheet")
        let decrement = app.buttons["otherWattageStepper-Decrement"]
        for _ in 0..<5 { decrement.tap() }
        save.tap()
        try #require(save.waitForNonExistence(timeout: 5), "Save should dismiss the sheet")
        #expect(app.buttons["boxWatts-other"].label == "Other wattage, 850 watts")

        // 4:00 at 850 W on a 950 W microwave is 3:35.
        setBoxTime(in: app, minutes: "4 minutes", seconds: "0 seconds")
        #expect(result(in: app).wait(for: \.label, toEqual: "Cook for 3 minutes 35 seconds", timeout: 5))
    }

    @Test func whyConvertOpensFromInfoButtonAndFootnote() throws {
        let app = try launchFreshAndSave950Watts()
        defer { app.terminate() }
        let done = app.buttons["whyConvertDoneButton"]

        app.buttons["whyConvertButton"].tap()
        try #require(done.waitForExistence(timeout: 5), "The info button should open the Why Convert sheet")
        done.tap()
        try #require(done.waitForNonExistence(timeout: 5), "Done should dismiss the Why Convert sheet")

        // The footnote can be below the fold on smaller phones. The tap scrolls it into view.
        app.buttons["whyConvertFootnote"].tap()
        try #require(done.waitForExistence(timeout: 5), "The footnote should open the Why Convert sheet")
        done.tap()
        #expect(done.waitForNonExistence(timeout: 5))
    }

    /// Launches like a fresh install, then sets the microwave to 950 W in the first-launch sheet.
    private func launchFreshAndSave950Watts() throws -> XCUIApplication {
        let app = XCUIApplication()
        // Start with no saved wattage. NukeMathApp handles this argument.
        app.launchArguments = ["--reset-settings"]
        app.launch()

        // First launch asks for the microwave's wattage. The stepper starts at 1000 W.
        let save = app.buttons["saveButton"]
        try #require(save.waitForExistence(timeout: 10), "Settings sheet should open on first launch")
        app.buttons["wattageStepper-Decrement"].tap()
        save.tap()
        try #require(save.waitForNonExistence(timeout: 5), "Save should dismiss the settings sheet")
        #expect(app.buttons["wattageButton"].label == "Microwave wattage, 950 watts")
        return app
    }

    private func setBoxTime(in app: XCUIApplication, minutes: String, seconds: String) {
        app.pickers["boxMinutes"].pickerWheels.firstMatch.adjust(toPickerWheelValue: minutes)
        app.pickers["boxSeconds"].pickerWheels.firstMatch.adjust(toPickerWheelValue: seconds)
    }

    private func result(in app: XCUIApplication) -> XCUIElement {
        app.descendants(matching: .any)["result"]
    }
}
