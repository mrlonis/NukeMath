//
//  WattageConverterTests.swift
//  NukeMathTests
//
//  Created by Matthew Lonis on 12/15/26.
//

import Testing
@testable import NukeMath

struct WattageConverterTests {
    @Test func fourMinutesAt1100WattsIs438At950Watts() {
        let seconds = WattageConverter.convert(boxSeconds: 240, boxWatts: 1100, myWatts: 950)
        #expect(seconds == 278)
        #expect(CookTimeFormatter.format(seconds) == "4:38")
    }

    @Test("Known conversions from 1100 W to 950 W", arguments: [
        (5, 6), (30, 35), (60, 69), (150, 174), (300, 347), (600, 695),
    ])
    func knownConversions1100To950(boxSeconds: Int, expected: Int) {
        #expect(WattageConverter.convert(boxSeconds: boxSeconds, boxWatts: 1100, myWatts: 950) == expected)
    }

    @Test(arguments: [5, 60, 240, 695], [700, 950, 1200])
    func sameWattageReturnsBoxTime(boxSeconds: Int, watts: Int) {
        #expect(WattageConverter.convert(boxSeconds: boxSeconds, boxWatts: watts, myWatts: watts) == boxSeconds)
    }

    @Test func strongerMicrowaveCooksFaster() {
        #expect(WattageConverter.convert(boxSeconds: 240, boxWatts: 900, myWatts: 1200) == 180)
    }

    @Test("Exact half seconds round up", arguments: [
        (5, 700, 1000, 4),     // 3.5 s
        (15, 1000, 1200, 13),  // 12.5 s
    ])
    func exactHalvesRoundUp(boxSeconds: Int, boxWatts: Int, myWatts: Int, expected: Int) {
        #expect(WattageConverter.convert(boxSeconds: boxSeconds, boxWatts: boxWatts, myWatts: myWatts) == expected)
    }

    @Test(arguments: [(1100, 950), (900, 1200), (0, 950), (1100, -950)])
    func zeroTimeReturnsZero(boxWatts: Int, myWatts: Int) {
        #expect(WattageConverter.convert(boxSeconds: 0, boxWatts: boxWatts, myWatts: myWatts) == 0)
    }

    @Test(arguments: [-1, -240])
    func negativeTimeReturnsZero(boxSeconds: Int) {
        #expect(WattageConverter.convert(boxSeconds: boxSeconds, boxWatts: 1100, myWatts: 950) == 0)
    }

    @Test(arguments: [(0, 950), (-1100, 950), (1100, 0), (1100, -950), (0, 0), (-1, -1)])
    func badWattageReturnsBoxTime(boxWatts: Int, myWatts: Int) {
        #expect(WattageConverter.convert(boxSeconds: 240, boxWatts: boxWatts, myWatts: myWatts) == 240)
    }
}
