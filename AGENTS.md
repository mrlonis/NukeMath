# AGENTS.md: Nuke Math

Instructions for AI coding agents working in this repo. Update this file when commands, targets or structure change.

## Overview

Nuke Math is a small iOS app that converts microwave cooking times between wattages
(the box says 4:00 at 1100 W, my microwave is 950 W → 4:38). It's a personal side project that may ship to the App Store.

- Free, with no ads, in-app purchases, accounts, analytics or network access. It collects no user data.
- **Non-goals (don't build these):** a cooking timer, camera/OCR scanning of food boxes, any backend.
- **Possible future ideas (build only when asked):** multi-step instructions (cook, stir, cook), widgets,
  a Control Center control or Action button shortcut.

## Stack

- SwiftUI, Xcode 27.3, deployment target **iOS 18.0** for every target.
- App target settings: Swift 5 language mode, `SWIFT_DEFAULT_ACTOR_ISOLATION = MainActor`, approachable concurrency.
- Tests use **Swift Testing** (`import Testing`, `@Test`, `#expect`). Never add XCTest test cases.
- No third-party dependencies (no SPM packages, CocoaPods or Carthage). Don't add one without the owner's explicit OK.
- Persistence: only the user's microwave wattage, stored with `@AppStorage`. No SwiftData, Core Data or files.

## Commands

Run these from the repo root. The scheme is `NukeMath` (the only one); it builds the app and runs both test targets.

```bash
# Build
xcodebuild build -project NukeMath.xcodeproj -scheme NukeMath -destination 'platform=iOS Simulator,name=iPhone 18 Pro'

# All tests, unit + UI (required before you call work done; about 30 s)
xcodebuild test -project NukeMath.xcodeproj -scheme NukeMath -destination 'platform=iOS Simulator,name=iPhone 18 Pro'

# All tests on the minimum OS, iOS 18.0 (also required before done; about 20 s)
xcodebuild test -project NukeMath.xcodeproj -scheme NukeMath -destination 'platform=iOS Simulator,name=iPhone 16,OS=18.0'

# Unit tests only (fast loop while working; about 10 s)
xcodebuild test -project NukeMath.xcodeproj -scheme NukeMath -destination 'platform=iOS Simulator,name=iPhone 18 Pro' -only-testing:NukeMathTests
```

- Installed simulator runtimes: iOS 27.3 (latest, iPhone 18 Pro) and iOS 18.0 (minimum, iPhone 16). If a device
  is missing, choose another from `xcrun simctl list devices available`.
- Put any API newer than iOS 18 behind `if #available`. The iOS 18.0 test run is what catches a missing check.
- These lines are expected noise, not failures: `IDERunDestination: Supported platforms ... is empty`, and
  `appintentsmetadataprocessor ... warning: Metadata extraction skipped`.

## Project structure

```
NukeMath.xcodeproj/project.xcproj  Xcode 27 text project file (there is no project.pbxproj)
NukeMath/                          App target: NukeMathApp.swift (@main), ContentView.swift, Assets.xcassets
NukeMathTests/                     Unit tests (Swift Testing), hosted in the app
NukeMathUITests/                   UI tests (Swift Testing + XCUIAutomation)
```

The folders are synchronized groups: a `.swift` file created in a folder joins that folder's target automatically.
Don't edit `project.xcproj` to add files.

Where new code goes:

- Conversion logic: `NukeMath/WattageConverter.swift` (create it if absent). Its tests: `NukeMathTests/WattageConverterTests.swift`.
- Time-string parsing and formatting (`"4:00"` ↔ 240 s): a plain type in `NukeMath/`, with tests in `NukeMathTests/`.
- Views: `NukeMath/<Name>View.swift`, one view per file.
- Keep `NukeMath/` flat while the app is small. Ask before adding subfolders or targets. A widget or control
  extension is a new target, so add one only when asked.

## Code conventions

- **Keep logic out of views.** Views display state and forward input. Parsing, math and validation live in plain
  types that tests can call without SwiftUI.
- **WattageConverter stays pure:** no SwiftUI, no `@AppStorage` or UserDefaults, no side effects, same output for the same input.
  Declare it `nonisolated` (the app target defaults to MainActor) so tests and future extensions can call it from any context.
- **Formula:** `newSeconds = boxSeconds × (boxWatts ÷ myWatts)`, rounded to the nearest second.
  Compute in `Double` (integer `1100 / 950` is `1`) and round with `.rounded()`. Check: 240 s at 1100 W → 950 W = 278 s (4:38).
- Edge cases (zero or negative watts or times, empty or malformed input) are handled in the logic types, not in views,
  and each one has a test.
- **Every change to conversion logic gets a Swift Testing test in the same change.** Prefer parameterized
  `@Test(arguments:)` tables of known conversions.
- SwiftUI style: small views, a `#Preview` for each view, `@State` for local UI state, `@Observable` (not
  `ObservableObject`) when a screen needs a model, and `NavigationStack` (not `NavigationView`).
- Define the `@AppStorage` key for the wattage once, as a constant, and use it everywhere.
- Never add networking, analytics, crash reporting, tracking or any other data collection. The App Store privacy label is "Data Not Collected".
- Match the existing style: 4-space indentation and Xcode's default formatting. No linter or formatter is configured.

## Definition of done

1. `xcodebuild build` succeeds with no compiler warnings or errors (the noise lines above don't count).
2. `xcodebuild test` passes every test, unit and UI, on both iPhone 18 Pro (iOS 27.3) and iPhone 16 (iOS 18.0).
3. Any change to conversion logic includes new or updated Swift Testing tests.
4. No new dependencies, network access or data collection, and the non-goals are respected.
5. This file is updated if commands, targets or structure changed.
