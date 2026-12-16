//
//  NukeMathUITests.swift
//  NukeMathUITests
//
//  Created by Matthew Lonis on 12/15/26.
//

import Testing
import XCUIAutomation

@MainActor
struct NukeMathUITests {
    @Test func firstLaunchSetupThenConvert() throws {
        let app = XCUIApplication()
        // Start like a fresh install, with no saved wattage. NukeMathApp handles this argument.
        app.launchArguments = ["--reset-settings"]
        app.launch()

        // First launch asks for the microwave's wattage. The stepper starts at 1000 W.
        let save = app.buttons["saveButton"]
        try #require(save.waitForExistence(timeout: 10), "Settings sheet should open on first launch")
        app.buttons["wattageStepper-Decrement"].tap()
        save.tap()
        try #require(save.waitForNonExistence(timeout: 5), "Save should dismiss the settings sheet")
        #expect(app.buttons["wattageButton"].label == "Microwave wattage, 950 watts")

        // The box says 4:00 at 1100 W.
        app.buttons["boxWatts-1100"].tap()
        app.pickers["boxMinutes"].pickerWheels.firstMatch.adjust(toPickerWheelValue: "4 minutes")
        app.pickers["boxSeconds"].pickerWheels.firstMatch.adjust(toPickerWheelValue: "0 seconds")

        // The card shows 4:38. XCUITest only sees accessibility text, which reads it in words.
        let result = app.descendants(matching: .any)["result"]
        #expect(result.wait(for: \.label, toEqual: "Cook for 4 minutes 38 seconds", timeout: 5))
    }
}
